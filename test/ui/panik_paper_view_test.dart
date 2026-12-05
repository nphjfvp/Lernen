import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lernen/models/concept.dart';
import 'package:lernen/models/flashcard.dart';
import 'package:lernen/repositories/concept_repository.dart';
import 'package:provider/provider.dart';
import 'package:lernen/repositories/review_log_repository.dart';
import 'package:lernen/services/answer_signals.dart';
import 'package:lernen/services/fsrs_service.dart';
import 'package:lernen/theme/app_theme.dart';
import 'package:lernen/ui/daily/question_answer_view.dart';
import 'package:lernen/ui/tasks/paper_check_screen.dart';
import 'package:lernen/ui/visual/worked_solution_screen.dart';

/// Rechenweg-Karte wie aus PanikImport (Angaben in taskData['panik']).
Flashcard _card({bool verified = true, String kind = 'task', int fade = 0}) => Flashcard(
      id: 'p1',
      moduleId: 'm1',
      conceptId: 'c-trenn',
      front: r'Lösen Sie $y′=x^2y$.',
      back: 'Lösungsweg',
      createdAt: DateTime(2026, 11, 28),
      due: DateTime(2026, 11, 28),
      taskData: {
        'panik': {
          'item': 'dgl-t-1',
          'type': 'DGL-TRENN',
          'kind': kind,
          if (fade > 0) 'fade': fade,
          'core': true,
          'weight': 'H',
          'verified': verified,
          'answer': r'y=Ce^{x^3/3}',
          'steps': [
            {'title': 'Variablen trennen', 'result': r'\tfrac{dy}y=x^2dx'},
            {'title': 'Beide Seiten integrieren', 'result': r'\ln|y|=\tfrac{x^3}3+\ln|C|'},
            {'title': 'Nach y auflösen', 'result': r'y=Ce^{x^3/3}'},
          ],
        },
      },
    );

void main() {
  late List<({Grade? grade, bool? correct, AnswerSignals? signals})> results;

  Future<void> pump(WidgetTester tester, {bool verified = true, String kind = 'task', int fade = 0, ConceptRepository? concepts}) async {
    tester.view.physicalSize = const Size(900, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    results = [];
    final card = _card(verified: verified, kind: kind, fade: fade);
    final app = (MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Column(children: [
          Expanded(
            child: QuestionAnswerView(
              key: ValueKey(card.id),
              card: card,
              isNew: false,
              onComplete: ({Grade? selfGrade, bool? isCorrect, AnswerSignals? signals}) =>
                  results.add((grade: selfGrade, correct: isCorrect, signals: signals)),
            ),
          ),
        ]),
      ),
    ));
    await tester.pumpWidget(concepts == null ? app : ChangeNotifierProvider<ConceptRepository>.value(value: concepts, child: app));
    await tester.pump();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(ValueKey(key)));
    await tester.tap(find.byKey(ValueKey(key)));
    await tester.pump();
  }

  testWidgets('Lösung erst nach dem Rechnen, dann Schritt für Schritt', (tester) async {
    await pump(tester);
    expect(find.textContaining('Auf Papier rechnen'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-step-0')), findsNothing);
    await tap(tester, 'panik-reveal');
    expect(find.byKey(const ValueKey('panik-step-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-step-1')), findsNothing);
    expect(find.textContaining('Variablen trennen'), findsOneWidget);
    await tap(tester, 'panik-ok');
    expect(find.byKey(const ValueKey('panik-step-1')), findsOneWidget);
    expect(results, isEmpty);
  });

  testWidgets('alles stimmt + „ging leicht“ → richtig und sicher (Gut)', (tester) async {
    await pump(tester);
    await tap(tester, 'panik-reveal');
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'panik-ok');
    }
    await tap(tester, 'panik-easy');
    expect(results, hasLength(1));
    expect(results.single.correct, isTrue);
    expect(results.single.signals!.confidence, AnswerConfidence.sure);
    expect(AnswerSignals.gradeFor(isCorrect: true, signals: results.single.signals!), Grade.good);
  });

  testWidgets('anders gerechnet: richtiges Endergebnis eingeben zählt wie alles aufgedeckt', (tester) async {
    await pump(tester);
    await tester.enterText(find.byKey(const ValueKey('panik-result')), 'y = C*e^(x^3/3)');
    await tap(tester, 'panik-result-check');
    expect(find.byKey(const ValueKey('panik-photo')), findsNothing);
    await tap(tester, 'panik-easy');
    expect(results.single.correct, isTrue);
    expect(results.single.signals!.confidence, AnswerConfidence.sure);
  });

  testWidgets('anders gerechnet, Ergebnis weicht ab: Foto prüfen lassen, KI-Bewertung zählt', (tester) async {
    await pump(tester);
    await tester.enterText(find.byKey(const ValueKey('panik-result')), 'C*e^x');
    await tap(tester, 'panik-result-check');
    expect(results, isEmpty);
    await tap(tester, 'panik-photo');
    await tester.pumpAndSettle();
    expect(find.byType(PaperCheckScreen), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop(const PaperCheckOutcome(grade: Grade.again));
    await tester.pumpAndSettle();
    expect(results.single.correct, isFalse);
  });

  testWidgets('Foto zeigt Fehler ab Schritt 2: Ursache wählen wie beim Aufdecken', (tester) async {
    await pump(tester);
    await tester.enterText(find.byKey(const ValueKey('panik-result')), 'C*e^x');
    await tap(tester, 'panik-result-check');
    await tap(tester, 'panik-photo');
    await tester.pumpAndSettle();
    tester.state<NavigatorState>(find.byType(Navigator)).pop(const PaperCheckOutcome(continueAtStep: 1));
    await tester.pumpAndSettle();
    await tap(tester, 'panik-cause-${ErrorCause.values.first.name}');
    await tap(tester, 'panik-done');
    expect(results.single.correct, isFalse);
    expect(results.single.signals!.errorStep, 2);
  });

  testWidgets('erster Fehler: Ursache wählen, Rest sichtbar, falsch mit Ursache und Schritt', (tester) async {
    await pump(tester);
    await tap(tester, 'panik-reveal');
    await tap(tester, 'panik-ok');
    await tap(tester, 'panik-wrong');
    expect(find.textContaining('Schritt 2'), findsWidgets);
    await tap(tester, 'panik-cause-sign');
    expect(find.byKey(const ValueKey('panik-step-2')), findsOneWidget);
    await tap(tester, 'panik-done');
    expect(results.single.correct, isFalse);
    expect(results.single.signals!.errorCause, ErrorCause.sign);
    expect(results.single.signals!.errorStep, 2);
  });

  testWidgets('„Ich komme nicht weiter“ zeigt alles und zählt als Weiß ich nicht', (tester) async {
    await pump(tester);
    await tap(tester, 'panik-stuck');
    expect(find.byKey(const ValueKey('panik-step-2')), findsOneWidget);
    await tap(tester, 'panik-done');
    expect(results.single.correct, isFalse);
    expect(results.single.signals!.dontKnow, isTrue);
  });

  testWidgets('ungeprüfte Lösung ist sichtbar markiert', (tester) async {
    await pump(tester, verified: false);
    expect(find.text('Lösung ungeprüft'), findsOneWidget);
  });

  testWidgets('Lösungsbeispiel: alles sichtbar, „Verstanden“ zählt als richtig', (tester) async {
    await pump(tester, kind: 'example');
    expect(find.text('Lösungsbeispiel'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-step-2')), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-reveal')), findsNothing);
    await tap(tester, 'panik-understood');
    expect(results.single.correct, isTrue);
  });

  testWidgets('Lösungsbeispiel nicht verstanden: Vorlesung an der Tafel mit dieser Lösung, startet gleich', (tester) async {
    await pump(tester, kind: 'example');
    await tap(tester, 'panik-board');
    await tester.pumpAndSettle();
    final board = tester.widget<WorkedSolutionScreen>(find.byType(WorkedSolutionScreen));
    expect(board.autoStart, isTrue);
    expect(board.lecture, isTrue);
    expect(board.cardId, 'p1');
    expect(board.reference, contains('1. Variablen trennen'));
    expect(board.reference, contains('Ergebnis:'));
    expect(results, isEmpty, reason: 'zählt erst mit „Verstanden“');
  });

  testWidgets('Fading: sichtbare Schritte mit Prinzip-Frage, letzter Schritt selbst rechnen', (tester) async {
    await pump(tester, kind: 'example', fade: 1);
    expect(find.text('Beispiel – Rest selbst rechnen'), findsOneWidget);
    expect(find.textContaining('Welches Prinzip'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-reveal')), findsNothing, reason: 'erst die Prinzip-Fragen');
    await tap(tester, 'panik-principle-0-right');
    await tap(tester, 'panik-principle-1-Variablen trennen');
    expect(find.text('(du hattest: Variablen trennen)'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-step-2')), findsNothing);
    await tap(tester, 'panik-reveal');
    expect(find.byKey(const ValueKey('panik-step-2')), findsOneWidget);
    await tap(tester, 'panik-ok');
    await tap(tester, 'panik-easy');
    expect(results.single.correct, isTrue);
  });

  testWidgets('Verfahren wählen: falsch erkannt zählt als Fehler „Verfahren falsch gewählt“', (tester) async {
    final repo = _Concepts([
      Concept(id: 'c-trenn', moduleId: 'm1', title: 'Trennung der Variablen', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
      Concept(id: 'c-vdk', moduleId: 'm1', title: 'Variation der Konstanten', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
    ]);
    await pump(tester, concepts: repo);
    expect(find.textContaining('Welches Verfahren'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-reveal')), findsNothing);
    await tap(tester, 'panik-proc-c-vdk');
    expect(find.text('Richtig wäre: Trennung der Variablen'), findsOneWidget);
    await tap(tester, 'panik-reveal');
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'panik-ok');
    }
    await tap(tester, 'panik-done');
    expect(results.single.correct, isFalse);
    expect(results.single.signals!.errorCause, ErrorCause.procedure);
  });

  testWidgets('Verfahren richtig erkannt → normal weiter', (tester) async {
    final repo = _Concepts([
      Concept(id: 'c-trenn', moduleId: 'm1', title: 'Trennung der Variablen', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
      Concept(id: 'c-vdk', moduleId: 'm1', title: 'Variation der Konstanten', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
    ]);
    await pump(tester, concepts: repo);
    await tap(tester, 'panik-proc-c-trenn');
    expect(find.text('Richtig erkannt: Trennung der Variablen'), findsOneWidget);
    await tap(tester, 'panik-reveal');
    for (var i = 0; i < 3; i++) {
      await tap(tester, 'panik-ok');
    }
    await tap(tester, 'panik-easy');
    expect(results.single.correct, isTrue);
  });

  test('Fehlerursache und Schritt landen im Antwort-Protokoll', () {
    final entry = ReviewLogEntry.of(
      _card(),
      grade: Grade.again,
      correct: false,
      signals: const AnswerSignals(errorCause: ErrorCause.formula, errorStep: 3),
    );
    final back = ReviewLogEntry.fromMap(entry.toMap());
    expect((back.errorCause, back.errorStep), (ErrorCause.formula, 3));
    expect(ReviewLogEntry.fromMap(ReviewLogEntry.of(_card(), grade: Grade.good).toMap()).errorCause, isNull);
  });
}

/// Konzepte ohne Datenbank (nur forModule wird gelesen).
class _Concepts extends ConceptRepository {
  _Concepts(this.list);
  final List<Concept> list;
  @override
  List<Concept> forModule(String moduleId) => list;
}
