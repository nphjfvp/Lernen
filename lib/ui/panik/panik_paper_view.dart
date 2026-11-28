import 'dart:math';

import 'package:flutter/material.dart';

import '../../models/flashcard.dart';
import '../../models/panik_content.dart';
import '../../services/answer_signals.dart';
import '../../services/panik_import.dart';
import '../../theme/app_colors.dart';
import '../widgets/math_text.dart';

/// Ein wählbares Verfahren (Typ) für „Welches Verfahren?“.
typedef PanikProcedure = ({String id, String title});

/// Rechenaufgabe oder Lösungsbeispiel des Panik-Modus, auf Papier gelöst.
///
/// Die App kann die Handschrift nicht lesen – also deckt man nach dem Rechnen
/// die Lösung Schritt für Schritt auf und markiert jeden Schritt mit
/// „Stimmt“ oder „Hier falsch“. Beim ersten Fehler wählt man die Ursache
/// (Fehlerprotokoll, siehe [ErrorCause]), danach ist der ganze Weg zu sehen.
///
/// Varianten:
/// - [given] Schritte sind von Anfang an sichtbar (Lösungsbeispiel / Fading):
///   alle = vollständiges Beispiel zum Durcharbeiten; weniger = die letzten
///   Schritte rechnet man selbst. Bei sichtbaren Schritten eines gefadeten
///   Beispiels fragt die App kurz „Welches Prinzip?“ (3 Etiketten zur Wahl).
/// - [procedures]: vor dem Rechnen „Welches Verfahren?“ wählen (gemischtes
///   Üben). Falsch gewählt zählt als Fehler „Verfahren falsch gewählt“.
///
/// Ergebnis über [onComplete]: alles gestimmt → richtig („Ging leicht“ =
/// Sicherheit „sicher“ = Wechselkriterium); Fehler → falsch mit Ursache und
/// Schritt; „Ich komme nicht weiter“ → „Weiß ich nicht“.
class PanikPaperView extends StatefulWidget {
  const PanikPaperView({
    super.key,
    required this.card,
    required this.info,
    required this.onComplete,
    this.given,
    this.procedures = const [],
    this.isNew = false,
    this.onSkip,
  });

  final Flashcard card;
  final PanikCardInfo info;
  final void Function({required bool isCorrect, required AnswerSignals signals}) onComplete;

  /// Wie viele Schritte sofort sichtbar sind (null = aus der Karte:
  /// Beispiel → alle bzw. alle außer `fade`, Aufgabe → keiner).
  final int? given;

  /// Zur Wahl stehende Verfahren (leer = keine Abfrage).
  final List<PanikProcedure> procedures;
  final bool isNew;
  final VoidCallback? onSkip;

  /// Sichtbare Schritte, wie sie die Karte selbst vorgibt.
  static int defaultGiven(PanikCardInfo info) {
    if (info.kind != PanikItemKind.example) return 0;
    final n = info.steps.length;
    return info.fade > 0 && info.fade < n ? n - info.fade : n;
  }

  @override
  State<PanikPaperView> createState() => _PanikPaperViewState();
}

enum _Phase { choosing, solving, checking, chooseCause, finished }

class _PanikPaperViewState extends State<PanikPaperView> {
  late final int _given = (widget.given ?? PanikPaperView.defaultGiven(widget.info)).clamp(0, _total);
  late final bool _example = _given == _total;
  late _Phase _phase = _example
      ? _Phase.finished
      : (widget.procedures.length > 1 && widget.info.kind != PanikItemKind.example ? _Phase.choosing : _Phase.solving);

  /// Aufgedeckte Schritte (die [_given] ersten sind immer sichtbar).
  late int _shown = _given;
  int? _wrongAt;
  ErrorCause? _cause;
  bool _stuck = false;
  bool _sent = false;

  /// Verfahrenswahl: gewählte ID (null = noch nicht gewählt).
  String? _chosenProcedure;

  /// Die Wahlmöglichkeiten sind Konzepte des Fachs – richtig ist das der Karte.
  String get _rightProcedure => widget.card.conceptId ?? widget.info.typeId;
  bool get _procedureWrong => _chosenProcedure != null && _chosenProcedure != _rightProcedure;

  /// Prinzip-Frage je sichtbarem Schritt: gewähltes Etikett.
  final Map<int, String> _principleAnswer = {};
  late final bool _principleQuiz = !_example && _given > 0 && widget.info.steps.map((s) => s.label).toSet().length >= 2;

  int get _total => widget.info.steps.length;

  void _chooseProcedure(String id) => setState(() {
        _chosenProcedure = id;
        _phase = _Phase.solving;
      });

  void _reveal() => setState(() {
        _phase = _Phase.checking;
        _shown = _given + 1;
      });

  void _stepOk() => setState(() {
        if (_shown < _total) {
          _shown++;
        } else {
          _phase = _Phase.finished;
        }
      });

  void _stepWrong() => setState(() {
        _wrongAt = _shown - 1;
        _phase = _Phase.chooseCause;
      });

  void _chooseCause(ErrorCause cause) => setState(() {
        _cause = cause;
        _shown = _total;
        _phase = _Phase.finished;
      });

  void _giveUp() => setState(() {
        _stuck = true;
        _shown = _total;
        _phase = _Phase.finished;
      });

  void _send({required bool isCorrect, AnswerSignals signals = AnswerSignals.none}) {
    if (_sent) return;
    _sent = true;
    widget.onComplete(isCorrect: isCorrect, signals: signals);
  }

  void _sendResult({AnswerConfidence? confidence}) {
    if (_stuck) return _send(isCorrect: false, signals: const AnswerSignals(dontKnow: true));
    if (_procedureWrong) {
      return _send(isCorrect: false, signals: const AnswerSignals(errorCause: ErrorCause.procedure, errorStep: 0));
    }
    if (_wrongAt != null) return _send(isCorrect: false, signals: AnswerSignals(errorCause: _cause, errorStep: _wrongAt! + 1));
    _send(isCorrect: true, signals: AnswerSignals(confidence: confidence));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final allRight = _phase == _Phase.finished && _wrongAt == null && !_stuck && !_procedureWrong;
    final quizOpen = _principleQuiz && _principleAnswer.length < _given;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            if (widget.isNew) _chip(c, 'NEU', c.warnSoft, c.warn),
            _chip(
              c,
              _example ? 'Lösungsbeispiel' : (_given > 0 ? 'Beispiel – Rest selbst rechnen' : 'Auf Papier rechnen'),
              c.accentSoft,
              c.accentOnSoft,
            ),
            if (!widget.info.verified) _chip(c, 'Lösung ungeprüft', c.dangerSoft, c.danger),
          ],
        ),
        const SizedBox(height: 10),
        _box(c, MathText(widget.card.front, style: TextStyle(fontSize: 16, color: c.ink, height: 1.4))),
        const SizedBox(height: 16),
        if (_phase == _Phase.choosing) ..._procedureChoice(c),
        if (_chosenProcedure != null) _procedureFeedback(c),
        if (_example)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text('Lies jeden Schritt und überlege kurz, warum er so geht – das Etikett nennt das Prinzip.',
                style: TextStyle(color: c.inkMuted, height: 1.4)),
          ),
        for (var i = 0; i < _shown; i++) _stepTile(c, i),
        if (_phase == _Phase.solving && !quizOpen) ...[
          Text(
            _given > 0
                ? 'Rechne die restlichen Schritte auf Papier zu Ende, dann deckst du sie auf.'
                : 'Rechne die Aufgabe vollständig auf Papier. Danach deckst du die Lösung Schritt für Schritt auf.',
            style: TextStyle(color: c.inkMuted, height: 1.4),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const ValueKey('panik-reveal'),
            onPressed: _reveal,
            icon: const Icon(Icons.visibility_outlined),
            label: const Text('Gerechnet – Lösung aufdecken'),
          ),
          TextButton(
            key: const ValueKey('panik-stuck'),
            onPressed: _giveUp,
            child: const Text('Ich komme nicht weiter – ganze Lösung zeigen'),
          ),
          if (widget.onSkip != null) TextButton(onPressed: widget.onSkip, child: const Text('Überspringen')),
        ],
        if (_phase == _Phase.checking) ...[
          const SizedBox(height: 4),
          Text('Stimmt dieser Schritt mit deiner Rechnung überein?', style: TextStyle(color: c.inkMuted)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  key: const ValueKey('panik-ok'),
                  onPressed: _stepOk,
                  icon: const Icon(Icons.check),
                  label: const Text('Stimmt'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  key: const ValueKey('panik-wrong'),
                  onPressed: _stepWrong,
                  icon: const Icon(Icons.close),
                  label: const Text('Hier falsch'),
                ),
              ),
            ],
          ),
        ],
        if (_phase == _Phase.chooseCause) ...[
          const SizedBox(height: 4),
          Text('Was ist in Schritt ${_wrongAt! + 1} schiefgegangen?', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final cause in ErrorCause.values)
                ActionChip(key: ValueKey('panik-cause-${cause.name}'), label: Text(cause.label), onPressed: () => _chooseCause(cause)),
            ],
          ),
        ],
        if (_phase == _Phase.finished) ...[
          _box(c, MathText('Ergebnis: \$${widget.info.answer}\$', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
              color: allRight && !_example ? c.goodSoft : c.surfaceAlt),
          const SizedBox(height: 12),
          if (_example)
            FilledButton(
              key: const ValueKey('panik-understood'),
              onPressed: quizOpen ? null : () => _send(isCorrect: true),
              child: const Text('Verstanden – weiter'),
            )
          else if (allRight) ...[
            Text('Alles richtig! Wie lief es?', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
            const SizedBox(height: 8),
            FilledButton(
              key: const ValueKey('panik-easy'),
              onPressed: () => _sendResult(confidence: AnswerConfidence.sure),
              child: const Text('Ging leicht – ohne Hilfe'),
            ),
            const SizedBox(height: 6),
            OutlinedButton(
              key: const ValueKey('panik-hard'),
              onPressed: () => _sendResult(confidence: AnswerConfidence.unsure),
              child: const Text('Ging, aber mühsam'),
            ),
          ] else ...[
            Text(
              _stuck
                  ? 'Kein Problem: Geh den Lösungsweg durch – die Aufgabe kommt bald in ähnlicher Form wieder.'
                  : _procedureWrong && _wrongAt == null
                      ? 'Die Rechnung passt, aber das Verfahren war falsch erkannt – notiert. Achte auf die Erkennungsmerkmale.'
                      : 'Fehler in Schritt ${(_wrongAt ?? -1) + 1} (${_cause?.label ?? ErrorCause.procedure.label}) – notiert. '
                          'Eine ähnliche Aufgabe kommt in ein paar Tagen wieder.',
              style: TextStyle(color: c.inkMuted, height: 1.4),
            ),
            const SizedBox(height: 10),
            FilledButton(key: const ValueKey('panik-done'), onPressed: _sendResult, child: const Text('Weiter')),
          ],
        ],
      ],
    );
  }

  List<Widget> _procedureChoice(AppColors c) => [
        Text('Welches Verfahren brauchst du? (vor dem Rechnen entscheiden)', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
        const SizedBox(height: 8),
        for (final p in widget.procedures)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: OutlinedButton(
              key: ValueKey('panik-proc-${p.id}'),
              style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft),
              onPressed: () => _chooseProcedure(p.id),
              child: Text(p.title),
            ),
          ),
      ];

  Widget _procedureFeedback(AppColors c) {
    final right = widget.procedures.where((p) => p.id == _rightProcedure).firstOrNull?.title ?? widget.info.typeId;
    return Container(
      key: const ValueKey('panik-proc-feedback'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: _procedureWrong ? c.dangerSoft : c.goodSoft, borderRadius: BorderRadius.circular(12)),
      child: Text(_procedureWrong ? 'Richtig wäre: $right' : 'Richtig erkannt: $right', style: TextStyle(color: c.ink)),
    );
  }

  Widget _stepTile(AppColors c, int i) {
    final step = widget.info.steps[i];
    final wrong = _wrongAt == i;
    final askPrinciple = _principleQuiz && i < _given && !_principleAnswer.containsKey(i);
    // Erst die Frage zum vorigen Schritt beantworten, dann den nächsten zeigen.
    if (_principleQuiz && i < _given && i > 0 && !_principleAnswer.containsKey(i - 1)) return const SizedBox.shrink();
    return Container(
      key: ValueKey('panik-step-$i'),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: wrong ? c.dangerSoft : c.surface,
        border: Border.all(color: wrong ? c.danger : c.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (askPrinciple) ...[
            Text('${i + 1}. Welches Prinzip steckt in diesem Schritt?', style: TextStyle(fontSize: 12.5, color: c.inkMuted)),
            const SizedBox(height: 6),
            MathText('\$${step.result}\$', style: TextStyle(fontSize: 15, color: c.ink)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final label in _principleOptions(i))
                  ActionChip(
                    key: ValueKey('panik-principle-$i-${label == step.label ? 'right' : label}'),
                    label: Text(label),
                    onPressed: () => setState(() => _principleAnswer[i] = label),
                  ),
              ],
            ),
          ] else ...[
            // Prinzip-Etikett: WARUM dieser Schritt (kurz).
            Text('${i + 1}. ${step.label}', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: c.accentOnSoft)),
            if (_principleAnswer[i] != null && _principleAnswer[i] != step.label)
              Text('(du hattest: ${_principleAnswer[i]})', style: TextStyle(fontSize: 12, color: c.danger)),
            const SizedBox(height: 6),
            MathText('\$${step.result}\$', style: TextStyle(fontSize: 15, color: c.ink)),
          ],
        ],
      ),
    );
  }

  /// Richtiges Etikett + bis zu 2 andere Etiketten derselben Aufgabe, gemischt.
  List<String> _principleOptions(int i) {
    final right = widget.info.steps[i].label;
    final others = {for (final s in widget.info.steps) s.label}..remove(right);
    final rnd = Random(widget.card.id.hashCode + i);
    final picked = (others.toList()..shuffle(rnd)).take(2).toList();
    return [right, ...picked]..shuffle(rnd);
  }

  Widget _box(AppColors c, Widget child, {Color? color}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color ?? c.surface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(20),
        ),
        child: child,
      );

  Widget _chip(AppColors c, String text, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg)),
      );
}
