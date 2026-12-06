import 'package:flutter/material.dart';

import '../../models/flashcard.dart';
import '../../models/panik_content.dart';
import '../../services/answer_signals.dart';
import '../../services/panik_import.dart';
import '../../theme/app_colors.dart';
import '../daily/card_review_mixin.dart';
import 'panik_choice_screen.dart';
import 'panik_paper_view.dart';

/// Stufe im Lernablauf eines neuen Typs (adaptives Fading, siehe
/// [PanikLearnFlow]).
enum LearnStage {
  /// Vollständiges Lösungsbeispiel.
  example,

  /// Beispiel, dessen letzte Schritte man selbst rechnet.
  faded,

  /// Aufgabe, nur der erste Schritt ist vorgegeben.
  partial,

  /// Aufgabe ganz ohne Hilfe.
  free,
}

/// Reine Logik des Lernablaufs: welche Karte in welcher Stufe als Nächstes.
/// Erfolg → eine Stufe weiter, Fehler bei einer freien Aufgabe → eine zurück.
/// Fertig, wenn eine freie Aufgabe ohne Hilfe richtig war („Wechselkriterium“),
/// nach höchstens [maxTasks] Aufgaben oder wenn die Aufgaben ausgehen.
class PanikLearnFlow {
  PanikLearnFlow({required List<Flashcard> cards, bool skipExamples = false, this.maxTasks = 5}) {
    for (final c in cards) {
      final info = PanikCardInfo.of(c);
      if (info == null) continue;
      if (info.kind == PanikItemKind.example) {
        (info.fade > 0 ? _faded : _examples).add(c);
      } else if (info.kind == PanikItemKind.task) {
        _tasks.add(c);
      }
    }
    _tasks.sort((a, b) => (a.lastReview ?? DateTime(2000)).compareTo(b.lastReview ?? DateTime(2000)));
    // Ohne vollständiges Beispiel startet man beim gefadeten (und umgekehrt).
    stage = skipExamples
        ? LearnStage.free
        : (_examples.isNotEmpty ? LearnStage.example : (_faded.isNotEmpty ? LearnStage.faded : LearnStage.partial));
  }

  final int maxTasks;
  final _examples = <Flashcard>[];
  final _faded = <Flashcard>[];
  final _tasks = <Flashcard>[];
  late LearnStage stage;
  int tasksDone = 0;
  bool mastered = false;

  /// Karte, an der die Vorlesung den Typ erklärt: das vollständige Beispiel,
  /// sonst das gefadete, sonst die erste Aufgabe.
  Flashcard? get lectureCard => _examples.firstOrNull ?? _faded.firstOrNull ?? _tasks.firstOrNull;

  /// Nach der Vorlesung: das vollständige Beispiel nicht noch einmal zeigen.
  void skipExample() {
    _examples.clear();
    if (stage == LearnStage.example) stage = _faded.isNotEmpty ? LearnStage.faded : LearnStage.partial;
  }

  /// Nächste Karte oder null (fertig).
  Flashcard? get current {
    if (mastered || tasksDone >= maxTasks) return null;
    return switch (stage) {
      LearnStage.example => _examples.firstOrNull ?? _faded.firstOrNull ?? _tasks.firstOrNull,
      LearnStage.faded => _faded.firstOrNull ?? _tasks.firstOrNull,
      LearnStage.partial || LearnStage.free => _tasks.firstOrNull,
    };
  }

  /// Wie viele Schritte die Karte in der aktuellen Stufe sofort zeigt.
  int? givenFor(Flashcard card) {
    final info = PanikCardInfo.of(card)!;
    if (info.kind == PanikItemKind.example) return null; // Karte entscheidet (ganz oder gefadet)
    return stage == LearnStage.partial ? 1 : 0;
  }

  /// Ergebnis der aktuellen Karte verbuchen und weiterschalten.
  void answer(Flashcard card, {required bool correct, bool easy = false}) {
    final info = PanikCardInfo.of(card)!;
    _examples.remove(card);
    _faded.remove(card);
    _tasks.remove(card);
    if (info.kind == PanikItemKind.task) tasksDone++;
    switch (stage) {
      case LearnStage.example:
        stage = _faded.isNotEmpty ? LearnStage.faded : LearnStage.partial;
      case LearnStage.faded:
        stage = LearnStage.partial;
      case LearnStage.partial:
        if (correct) stage = LearnStage.free;
      case LearnStage.free:
        if (correct && easy) {
          mastered = true;
        } else if (!correct) {
          stage = LearnStage.partial;
        }
    }
  }
}

/// Neuer Typ im Panik-Modus: erst die Vorlesung an der Tafel (nichts selbst
/// rechnen), dann freiwillig Auswahl-Aufgaben mit Taschenrechner; erst wenn
/// man sich sicher fühlt Fading → ähnliche Aufgaben, adaptiv. Solange keine
/// Aufgabe gerechnet ist, gilt der Typ als nicht eingeführt und kommt am
/// nächsten Tag wieder – die Vorlesung dann mit mehr Fragen.
/// Aufgaben zählen normal für FSRS/Ampel und das Antwort-Protokoll,
/// Beispiele nicht (sie sind Lernmaterial).
class PanikLearnScreen extends StatefulWidget {
  const PanikLearnScreen({
    super.key,
    required this.title,
    required this.cards,
    this.skipExamples = false,
    this.recognition = '',
  });

  final String title;

  /// Karten dieses einen Typs.
  final List<Flashcard> cards;
  final bool skipExamples;

  /// Erkennungsmerkmale für die Zusammenfassung am Ende.
  final String recognition;

  @override
  State<PanikLearnScreen> createState() => _PanikLearnScreenState();
}

class _PanikLearnScreenState extends State<PanikLearnScreen> with CardReviewMixin<PanikLearnScreen> {
  late final _flow = PanikLearnFlow(cards: widget.cards, skipExamples: widget.skipExamples);
  int _round = 0;

  /// Erst die Vorlesung (Startseite des Typs), außer der Typ sitzt schon.
  late bool _lecturePhase = !widget.skipExamples && _flow.lectureCard != null;
  bool _lectureOpened = false;

  Future<void> _openLecture() async {
    final card = _flow.lectureCard!;
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => PanikPaperView.lectureFor(card, PanikCardInfo.of(card)!)));
    if (mounted) setState(() => _lectureOpened = true);
  }

  Future<void> _openChoices() {
    final card = _flow.lectureCard!;
    return Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => PanikChoiceScreen(
        topic: widget.title,
        example: '${card.front}\n\n${PanikPaperView.referenceOf(PanikCardInfo.of(card)!)}',
      ),
    ));
  }

  void _toPaper() => setState(() {
        _lecturePhase = false;
        if (_lectureOpened) _flow.skipExample();
      });

  Future<void> _done(Flashcard card, {required bool isCorrect, required AnswerSignals signals}) async {
    final info = PanikCardInfo.of(card)!;
    if (info.kind != PanikItemKind.example) {
      await recordReview(card, isCorrect: isCorrect, signals: signals);
    }
    if (!mounted) return;
    setState(() {
      _flow.answer(card, correct: isCorrect, easy: signals.confidence == AnswerConfidence.sure);
      _round++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final card = _flow.current;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: _lecturePhase
          ? _lectureHub(c)
          : card == null
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Icon(Icons.check_circle_outline, size: 48, color: c.good),
                const SizedBox(height: 12),
                Text(
                  _flow.mastered
                      ? 'Sitzt! Ab jetzt kommt dieser Typ nur noch gemischt – ohne Beispiele.'
                      : 'Für heute genug von diesem Typ. Er kommt in den nächsten Tagen gemischt wieder.',
                  style: TextStyle(fontSize: 16, color: c.ink, height: 1.4),
                ),
                if (widget.recognition.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text('Woran du ihn erkennst:', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
                  const SizedBox(height: 4),
                  Text(widget.recognition, style: TextStyle(color: c.inkMuted, height: 1.4)),
                ],
                const SizedBox(height: 20),
                FilledButton(key: const ValueKey('panik-learn-finish'), onPressed: () => Navigator.of(context).pop(), child: const Text('Fertig')),
              ],
            )
          : PanikPaperView(
              key: ValueKey('learn-$_round-${card.id}'),
              card: card,
              info: PanikCardInfo.of(card)!,
              given: _flow.givenFor(card),
              onComplete: ({required bool isCorrect, required AnswerSignals signals}) =>
                  _done(card, isCorrect: isCorrect, signals: signals),
            ),
    );
  }

  Widget _lectureHub(AppColors c) => ListView(
        key: const ValueKey('panik-lecture-hub'),
        padding: const EdgeInsets.all(20),
        children: [
          Text('Erst verstehen', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: c.ink)),
          const SizedBox(height: 6),
          Text(
            'Die Vorlesung erklärt dir diesen Typ ganz langsam an der Tafel – rechnen musst du nichts. Ist etwas '
            'unklar, frag bei jedem Schritt nach. Jedes Mal, wenn du sie wiederholst, fragt sie dich mehr selbst ab.',
            style: TextStyle(color: c.inkMuted, height: 1.4),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            key: const ValueKey('panik-lecture'),
            onPressed: _openLecture,
            icon: const Icon(Icons.co_present_outlined),
            label: Text(_lectureOpened ? 'Vorlesung nochmal (mehr Fragen)' : 'Vorlesung starten'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          ),
          const SizedBox(height: 20),
          Text('Freiwillig', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const ValueKey('panik-choices'),
            onPressed: _openChoices,
            icon: const Icon(Icons.checklist),
            label: const Text('Üben mit Auswahl-Antworten und Taschenrechner'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const ValueKey('panik-to-paper'),
            onPressed: _toPaper,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Ich hab’s verstanden – Aufgaben auf Papier'),
          ),
          const SizedBox(height: 8),
          TextButton(
            key: const ValueKey('panik-lecture-later'),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Für heute fertig – morgen kommt die Vorlesung mit mehr Fragen wieder'),
          ),
        ],
      );
}
