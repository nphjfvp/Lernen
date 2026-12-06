import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/panik_choice.dart';
import '../../repositories/settings_repository.dart';
import '../../services/ai_service.dart';
import '../../theme/app_colors.dart';
import '../visual/calculator_sim.dart';
import '../widgets/math_text.dart';

/// Freiwillig üben nach der Vorlesung: kleine Auswahl-Aufgaben zum Typ, mit
/// Taschenrechner. Eine falsche Antwort zeigt den Denkfehler dahinter. Zählt
/// nicht für den Lernstand – reines Verstehen.
class PanikChoiceScreen extends StatefulWidget {
  const PanikChoiceScreen({super.key, required this.topic, required this.example});

  final String topic;

  /// Lösungsbeispiel als Text (Aufgabe und Schritte).
  final String example;

  /// Test-Hook wie bei WorkedSolutionScreen.
  static AiService Function(String apiKey, String model)? aiFactory;

  @override
  State<PanikChoiceScreen> createState() => _PanikChoiceScreenState();
}

class _PanikChoiceScreenState extends State<PanikChoiceScreen> {
  List<PanikChoice>? _questions;
  String? _error;
  int _index = 0;
  int? _picked;
  int _right = 0;
  bool _calc = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final settings = context.read<SettingsRepository?>()?.settings;
    if (settings == null || !settings.hasApiKey) {
      setState(() => _error = 'Zum Üben braucht die App deinen OpenRouter-Key (Einstellungen).');
      return;
    }
    final key = settings.openRouterApiKey!;
    final ai = PanikChoiceScreen.aiFactory?.call(key, settings.questionModelId) ??
        AiService(apiKey: key, model: settings.questionModelId);
    setState(() {
      _error = null;
      _questions = null;
    });
    try {
      final questions = await ai.panikChoices(topic: widget.topic, example: widget.example);
      if (mounted) setState(() => _questions = questions);
    } on AiServiceException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) setState(() => _error = 'Übungsfragen konnten nicht erstellt werden: $e');
    }
  }

  void _pick(int option) => setState(() {
        _picked = option;
        if (option == _questions![_index].correct) _right++;
      });

  void _next() => setState(() {
        _index++;
        _picked = null;
      });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final questions = _questions;
    return Scaffold(
      backgroundColor: c.bg,
      appBar: AppBar(
        title: const Text('Freiwillig üben'),
        actions: [
          IconButton(
            key: const ValueKey('choice-calc'),
            tooltip: 'Taschenrechner',
            isSelected: _calc,
            onPressed: () => setState(() => _calc = !_calc),
            icon: const Icon(Icons.calculate_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          if (_error != null) ...[
            Text(_error!, style: TextStyle(color: c.danger)),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: _load, child: const Text('Nochmal versuchen')),
          ] else if (questions == null)
            const Padding(padding: EdgeInsets.all(40), child: Center(child: CircularProgressIndicator()))
          else if (_index >= questions.length)
            ..._end(c, questions.length)
          else
            ..._question(c, questions[_index], questions.length),
          if (_calc) ...[const SizedBox(height: 16), const CalculatorSim()],
        ],
      ),
    );
  }

  List<Widget> _question(AppColors c, PanikChoice q, int total) {
    final picked = _picked;
    return [
      Text('Frage ${_index + 1} von $total · rechnen nur mit Taschenrechner, wenn überhaupt',
          style: TextStyle(color: c.inkMuted, fontSize: 13)),
      const SizedBox(height: 8),
      MathText(q.question, style: TextStyle(fontSize: 16, color: c.ink, height: 1.4)),
      const SizedBox(height: 12),
      for (final (i, option) in q.options.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: OutlinedButton(
            key: ValueKey('choice-$i'),
            style: OutlinedButton.styleFrom(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.all(12),
              backgroundColor: picked == null
                  ? null
                  : (i == q.correct ? c.goodSoft : (i == picked ? c.dangerSoft : null)),
            ),
            onPressed: picked == null ? () => _pick(i) : null,
            child: MathText(option, style: TextStyle(color: c.ink, fontSize: 15)),
          ),
        ),
      if (picked != null) ...[
        Container(
          key: const ValueKey('choice-feedback'),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: picked == q.correct ? c.goodSoft : c.warnSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(picked == q.correct ? 'Richtig!' : 'Noch nicht – hier steckt ein Denkfehler',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              if (picked != q.correct && q.mistakeOf(picked).isNotEmpty) ...[
                const SizedBox(height: 4),
                MathText(q.mistakeOf(picked), style: const TextStyle(height: 1.4)),
              ],
              if (q.explanation.isNotEmpty) ...[
                const SizedBox(height: 6),
                MathText(q.explanation, style: const TextStyle(height: 1.4)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        FilledButton(key: const ValueKey('choice-next'), onPressed: _next, child: const Text('Weiter')),
      ],
    ];
  }

  List<Widget> _end(AppColors c, int total) => [
        Text('$_right von $total richtig', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: c.ink)),
        const SizedBox(height: 6),
        Text(
          _right == total
              ? 'Stark! Wenn du dich sicher fühlst, probier eine Aufgabe auf Papier.'
              : 'Kein Problem – wiederhol die Vorlesung, sie fragt dich beim nächsten Mal mehr selbst ab.',
          style: TextStyle(color: c.inkMuted, height: 1.4),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          key: const ValueKey('choice-more'),
          onPressed: () {
            setState(() {
              _index = 0;
              _right = 0;
              _picked = null;
            });
            _load();
          },
          child: const Text('Neue Fragen'),
        ),
        const SizedBox(height: 6),
        FilledButton(
          key: const ValueKey('choice-done'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Fertig'),
        ),
      ];
}
