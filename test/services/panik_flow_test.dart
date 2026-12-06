import 'package:flutter_test/flutter_test.dart';
import 'package:lernen/models/concept.dart';
import 'package:lernen/models/flashcard.dart';
import 'package:lernen/models/panik_state.dart';
import 'package:lernen/ui/panik/panik_learn_screen.dart';
import 'package:lernen/ui/panik/panik_mock_screen.dart';
import 'package:lernen/services/panik_planner.dart';

Flashcard card(String id, String type, String kind, {int fade = 0, bool core = true, String weight = 'H', int reps = 0, String? concept}) => Flashcard(
      id: id,
      moduleId: 'm',
      conceptId: concept ?? 'c-$type',
      front: 'f',
      back: 'b',
      createdAt: DateTime(2026, 12, 1),
      due: DateTime(2026, 12, 1),
      reps: reps,
      weight: kind == 'reserve' ? 0 : 1,
      taskData: {
        'panik': {
          'item': id,
          'type': type,
          'kind': kind,
          'core': core,
          'weight': weight,
          'verified': true,
          if (fade > 0) 'fade': fade,
          'steps': [
            {'title': 'a', 'result': 'x'},
            {'title': 'b', 'result': 'y'},
          ],
        },
      },
    );

void main() {
  group('Lernablauf eines neuen Typs (adaptives Fading)', () {
    List<Flashcard> cards() => [
          card('ex1', 'A', 'example'),
          card('ex2', 'A', 'example', fade: 1),
          for (var i = 0; i < 6; i++) card('t$i', 'A', 'task'),
        ];

    test('Beispiel → Fading → erster Schritt vorgegeben → frei → sitzt', () {
      final flow = PanikLearnFlow(cards: cards());
      expect((flow.stage, flow.current!.id), (LearnStage.example, 'ex1'));
      flow.answer(flow.current!, correct: true);
      expect((flow.stage, flow.current!.id), (LearnStage.faded, 'ex2'));
      flow.answer(flow.current!, correct: true);
      expect(flow.stage, LearnStage.partial);
      expect(flow.givenFor(flow.current!), 1);
      flow.answer(flow.current!, correct: true);
      expect(flow.stage, LearnStage.free);
      expect(flow.givenFor(flow.current!), 0);
      flow.answer(flow.current!, correct: true, easy: true);
      expect(flow.mastered, isTrue);
      expect(flow.current, isNull);
    });

    test('Fehler bei freier Aufgabe → zurück zu „erster Schritt vorgegeben“; Ende nach maxTasks', () {
      final flow = PanikLearnFlow(cards: cards(), skipExamples: true, maxTasks: 3);
      expect(flow.stage, LearnStage.free);
      flow.answer(flow.current!, correct: false);
      expect(flow.stage, LearnStage.partial);
      flow.answer(flow.current!, correct: false);
      expect(flow.stage, LearnStage.partial, reason: 'bleibt, bis es klappt');
      flow.answer(flow.current!, correct: true);
      expect(flow.current, isNull, reason: 'höchstens 3 Aufgaben');
      expect(flow.mastered, isFalse);
    });

    test('Vorlesung am vollständigen Beispiel, danach geht es gefadet weiter', () {
      final flow = PanikLearnFlow(cards: cards());
      expect(flow.lectureCard!.id, 'ex1');
      flow.skipExample();
      expect((flow.stage, flow.current!.id), (LearnStage.faded, 'ex2'));
      expect(PanikLearnFlow(cards: [card('t', 'A', 'task')]).lectureCard!.id, 't');
    });

    test('Sitzt schon (Eingangstest): keine Beispiele', () {
      final flow = PanikLearnFlow(cards: cards(), skipExamples: true);
      expect(flow.current!.id, startsWith('t'));
    });
  });

  test('Probeklausur: nur Reserve, je Typ eine, Pflichtkern/Gewicht zuerst, ungesehene vor gesehenen', () {
    final cards = [
      card('r-a1', 'A', 'reserve', reps: 1),
      card('r-a2', 'A', 'reserve'),
      card('r-b', 'B', 'reserve', core: false),
      card('r-c', 'C', 'reserve', weight: 'N'),
      card('t-a', 'A', 'task'),
    ];
    final picked = PanikMockScreen.pick(cards, size: 3);
    expect(picked.map((c) => c.id), ['r-a2', 'r-c', 'r-b']);
    expect(PanikMockScreen.pick(cards, size: 10).map((c) => c.id), containsAll(['r-a1', 'r-a2']));
  });

  test('Typen aus Karten und Konzepten (Titel, Voraussetzungen)', () {
    final concepts = [
      Concept(id: 'c-A', moduleId: 'm', title: 'Ableiten', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
      Concept(id: 'c-B', moduleId: 'm', title: 'Integrieren', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026), prerequisiteIds: const ['c-A']),
      Concept(id: 'c-X', moduleId: 'm', title: 'ohne Karten', explanation: '', sourceMaterialIds: const [], createdAt: DateTime(2026)),
    ];
    final types = PanikPlanner.typesFrom([card('a', 'A', 'task'), card('b', 'B', 'task', core: false)], concepts);
    expect(types.map((t) => (t.id, t.title, t.core)), [('A', 'Ableiten', true), ('B', 'Integrieren', false)]);
    expect(types.last.prerequisites, ['A']);
  });

  test('Panik-Stand: Speichern/Laden, Tagesstand gilt nur heute', () {
    final s = PanikState(moduleId: 'm', start: DateTime(2026, 12, 1), hoursPerDay: 5.5, placedOut: {'A'})
        .withMixedDone(DateTime(2026, 12, 3, 9))
        .withMixedDone(DateTime(2026, 12, 3, 11))
        .withFormulasDone(DateTime(2026, 12, 3, 20))
        .copyWith(mocks: [PanikMock(date: DateTime(2026, 12, 3), correct: 5, total: 8)]);
    final back = PanikState.fromMap(s.toMap())!;
    expect((back.hoursPerDay, back.mocks.single.correct), (5.5, 5));
    expect(back.placedOut, {'A'});
    expect((back.mixedDoneOn(DateTime(2026, 12, 3, 22)), back.formulasDoneOn(DateTime(2026, 12, 3, 22))), (2, true));
    expect((back.mixedDoneOn(DateTime(2026, 12, 4)), back.formulasDoneOn(DateTime(2026, 12, 4))), (0, false));
  });
}
