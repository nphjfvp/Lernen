import 'dart:math';

/// Freiwillige Übung im Panik-Modus: eine kleine Auswahl-Aufgabe zu einem
/// Aufgabentyp (AiService.panikChoices). Jede falsche Antwort steht für einen
/// typischen Denkfehler und hat ihre eigene Erklärung.
class PanikChoice {
  const PanikChoice({
    required this.question,
    required this.options,
    required this.correct,
    this.explanation = '',
    this.mistakes = const [],
  });

  /// Text mit `$…$`.
  final String question;
  final List<String> options;
  final int correct;

  /// Warum die richtige Antwort stimmt (Rechenweg in kleinen Schritten).
  final String explanation;

  /// Je Antwort: welcher Denkfehler dahintersteckt ('' bei der richtigen).
  final List<String> mistakes;

  /// Antworten gemischt (die KI schreibt die richtige gern zuerst).
  PanikChoice shuffled(Random random) {
    final order = [for (var i = 0; i < options.length; i++) i]..shuffle(random);
    return PanikChoice(
      question: question,
      options: [for (final i in order) options[i]],
      correct: order.indexOf(correct),
      explanation: explanation,
      mistakes: [for (final i in order) mistakeOf(i)],
    );
  }

  String mistakeOf(int option) => option < mistakes.length ? mistakes[option] : '';

  static PanikChoice? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final question = '${raw['question'] ?? raw['frage'] ?? ''}'.trim();
    final rawOptions = raw['options'] ?? raw['antworten'];
    if (question.isEmpty || rawOptions is! List) return null;
    final options = <String>[];
    final mistakes = <String>[];
    var correct = -1;
    for (final o in rawOptions) {
      if (o is Map) {
        options.add('${o['text'] ?? ''}'.trim());
        mistakes.add('${o['mistake'] ?? o['denkfehler'] ?? ''}'.trim());
        if (o['correct'] == true) correct = options.length - 1;
      } else {
        options.add('$o'.trim());
        mistakes.add('');
      }
    }
    final index = raw['correct'];
    if (index is int) correct = index;
    if (options.length < 2 || options.any((o) => o.isEmpty) || correct < 0 || correct >= options.length) return null;
    mistakes[correct] = '';
    return PanikChoice(
      question: question,
      options: options,
      correct: correct,
      explanation: '${raw['explanation'] ?? raw['erklaerung'] ?? ''}'.trim(),
      mistakes: mistakes,
    );
  }
}
