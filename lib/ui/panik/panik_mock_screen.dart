import 'dart:async';

import 'package:flutter/material.dart';

import '../../models/flashcard.dart';
import '../../models/panik_content.dart';
import '../../models/panik_state.dart';
import '../../services/answer_signals.dart';
import '../../services/mock_exam_service.dart';
import '../../services/panik_import.dart';
import '../../theme/app_colors.dart';
import '../daily/card_review_mixin.dart';
import '../widgets/math_text.dart';
import 'panik_paper_view.dart';

/// Probeklausur des Panik-Modus: erst alle Aufgaben unter Zeitdruck auf
/// Papier rechnen (keine Lösungen, keine Hilfen), dann jede Aufgabe
/// Schritt für Schritt abgleichen, am Ende Note und schwache Typen.
/// Aufgaben aus der Reserve (vorher nie gestellt), Pflichtkern nach Gewicht.
class PanikMockScreen extends StatefulWidget {
  const PanikMockScreen({super.key, required this.state, required this.cards, required this.typeTitles});

  final PanikState state;

  /// Alle Karten des Panik-Fachs.
  final List<Flashcard> cards;
  final Map<String, String> typeTitles;

  /// Aufgaben für eine Probeklausur: je Typ eine
  /// Reserveaufgabe, Pflichtkern und hohes Gewicht zuerst, nie zweimal
  /// dieselbe (erst ungesehene), höchstens [size].
  static List<Flashcard> pick(List<Flashcard> cards, {int size = 8}) {
    int w(PanikCardInfo i) => (i.core ? 10 : 0) + switch (i.weight) { 'H' => 3, 'M' => 2, _ => 1 };
    final reserve = [
      for (final c in cards)
        if (PanikCardInfo.of(c)?.kind == PanikItemKind.reserve) c,
    ]..sort((a, b) {
        final seen = (a.reps > 0 ? 1 : 0).compareTo(b.reps > 0 ? 1 : 0);
        if (seen != 0) return seen;
        return w(PanikCardInfo.of(b)!).compareTo(w(PanikCardInfo.of(a)!));
      });
    final byType = <String, Flashcard>{};
    for (final c in reserve) {
      byType.putIfAbsent(PanikCardInfo.of(c)!.typeId, () => c);
    }
    final picked = byType.values.take(size).toList();
    // Zu wenige Typen mit Reserve: mit weiteren Reserveaufgaben auffüllen.
    for (final c in reserve) {
      if (picked.length >= size) break;
      if (!picked.contains(c)) picked.add(c);
    }
    return picked;
  }

  @override
  State<PanikMockScreen> createState() => _PanikMockScreenState();
}

enum _MockPhase { intro, writing, checking, result }

class _PanikMockScreenState extends State<PanikMockScreen> with CardReviewMixin<PanikMockScreen> {
  late final List<Flashcard> _tasks = PanikMockScreen.pick(widget.cards);
  _MockPhase _phase = _MockPhase.intro;
  late final int _minutes = (_tasks.length * 12).clamp(30, 120);
  final _watch = Stopwatch();
  Timer? _timer;
  int _index = 0;
  final _results = <bool>[];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startWriting() {
    _watch.start();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
    setState(() => _phase = _MockPhase.writing);
  }

  Future<void> _checked(Flashcard card, {required bool isCorrect, required AnswerSignals signals}) async {
    await recordReview(card, isCorrect: isCorrect, signals: signals, showLevelFeedback: false);
    _results.add(isCorrect);
    if (_index + 1 < _tasks.length) {
      if (mounted) setState(() => _index++);
      return;
    }
    final correct = _results.where((r) => r).length;
    await widget.state.copyWith(mocks: [...widget.state.mocks, PanikMock(date: DateTime.now(), correct: correct, total: _tasks.length)]).save();
    if (mounted) setState(() => _phase = _MockPhase.result);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      appBar: AppBar(title: Text('Probeklausur ${widget.state.mocks.length + 1}')),
      body: switch (_phase) {
        _MockPhase.intro => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('${_tasks.length} Aufgaben, Zeitlimit $_minutes Minuten.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: c.ink)),
              const SizedBox(height: 10),
              Text(
                'Wie in der Klausur: alles auf Papier, nur mit den erlaubten Hilfsmitteln'
                '${widget.state.tableAllowed ? ' (Laplace-Tabelle erlaubt)' : ''}. Keine Lösungen während der Zeit. '
                'Danach gleichst du jede Aufgabe Schritt für Schritt ab.',
                style: TextStyle(color: c.inkMuted, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton(
                key: const ValueKey('panik-mock-start'),
                onPressed: _tasks.isEmpty ? null : _startWriting,
                child: const Text('Start – Zeit läuft'),
              ),
              if (_tasks.isEmpty) Text('Keine Reserveaufgaben in diesem Fach.', style: TextStyle(color: c.danger)),
            ],
          ),
        _MockPhase.writing => _writing(c),
        _MockPhase.checking => PanikPaperView(
            key: ValueKey('mock-check-$_index'),
            card: _tasks[_index],
            info: PanikCardInfo.of(_tasks[_index])!,
            onComplete: ({required bool isCorrect, required AnswerSignals signals}) =>
                _checked(_tasks[_index], isCorrect: isCorrect, signals: signals),
          ),
        _MockPhase.result => _result(c),
      },
    );
  }

  Widget _writing(AppColors c) {
    final left = Duration(minutes: _minutes) - _watch.elapsed;
    final over = left.isNegative;
    final mm = left.abs().inMinutes, ss = left.abs().inSeconds % 60;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Text(
          over ? 'Zeit um (+$mm:${ss.toString().padLeft(2, '0')})' : 'Noch $mm:${ss.toString().padLeft(2, '0')}',
          key: const ValueKey('panik-mock-clock'),
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: over ? c.danger : c.ink),
        ),
        const SizedBox(height: 12),
        for (final (i, t) in _tasks.indexed)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: c.surface, border: Border.all(color: c.border), borderRadius: BorderRadius.circular(14)),
            child: MathText('Aufgabe ${i + 1}: ${t.front}', style: TextStyle(color: c.ink, height: 1.4)),
          ),
        const SizedBox(height: 8),
        FilledButton(
          key: const ValueKey('panik-mock-hand-in'),
          onPressed: () {
            _watch.stop();
            _timer?.cancel();
            setState(() => _phase = _MockPhase.checking);
          },
          child: const Text('Abgeben – jetzt abgleichen'),
        ),
      ],
    );
  }

  Widget _result(AppColors c) {
    final correct = _results.where((r) => r).length;
    final ratio = _tasks.isEmpty ? 0.0 : correct / _tasks.length;
    final wrongTypes = {
      for (final (i, ok) in _results.indexed)
        if (!ok) widget.typeTitles[PanikCardInfo.of(_tasks[i])!.typeId] ?? '',
    }..remove('');
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('$correct von ${_tasks.length} richtig – Note ${MockExamService.formatGrade(MockExamService.germanGrade(ratio))}',
            key: const ValueKey('panik-mock-result'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: c.ink)),
        const SizedBox(height: 6),
        Text('Zeit: ${_watch.elapsed.inMinutes} von $_minutes Minuten', style: TextStyle(color: c.inkMuted)),
        if (wrongTypes.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Diese Typen kommen in den nächsten Tagen verstärkt:', style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
          for (final t in wrongTypes) Text('• $t', style: TextStyle(color: c.ink)),
        ],
        const SizedBox(height: 20),
        FilledButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Fertig')),
      ],
    );
  }
}
