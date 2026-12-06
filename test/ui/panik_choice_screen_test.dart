import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lernen/models/app_settings.dart';
import 'package:lernen/models/panik_choice.dart';
import 'package:lernen/repositories/settings_repository.dart';
import 'package:lernen/services/ai_service.dart';
import 'package:lernen/theme/app_theme.dart';
import 'package:lernen/ui/panik/panik_choice_screen.dart';
import 'package:lernen/ui/visual/calculator_sim.dart';
import 'package:lernen/ui/widgets/math_text.dart';
import 'package:provider/provider.dart';

class _SettingsWithKey extends SettingsRepository {
  @override
  AppSettings get settings => const AppSettings(openRouterApiKey: 'sk-test');
}

const _quiz = {
  'questions': [
    {
      'question': r'Was ist $\frac{\partial}{\partial x}(x^2 y)$?',
      'options': [
        {'text': r'$2xy$', 'correct': true},
        {'text': r'$x^2$', 'mistake': r'Du hast nach $y$ abgeleitet statt nach $x$.'},
        {'text': r'$2x$', 'mistake': r'Das $y$ ist eine Konstante und bleibt als Faktor stehen.'},
        {'text': r'$2x + y$', 'mistake': 'Ein konstanter Faktor wird nicht addiert.'},
      ],
      'explanation': r'$y$ ist konstant, $x^2$ wird zu $2x$.',
    },
    {'question': 'kaputt', 'options': ['nur eine']},
  ],
};

void main() {
  tearDown(() => PanikChoiceScreen.aiFactory = null);

  test('Auswahl-Aufgabe lesen: Denkfehler je Antwort, Mischen behält die richtige', () {
    final q = PanikChoice.fromMap((_quiz['questions']! as List).first)!;
    expect((q.correct, q.options.length), (0, 4));
    expect(q.mistakeOf(1), contains('nach \$y\$'));
    expect(PanikChoice.fromMap((_quiz['questions']! as List).last), isNull);
    for (var seed = 0; seed < 5; seed++) {
      final s = q.shuffled(Random(seed));
      expect(s.options[s.correct], r'$2xy$');
      expect(s.mistakeOf(s.options.indexOf(r'$x^2$')), q.mistakeOf(1));
    }
  });

  testWidgets('Freiwillig üben: falsche Antwort zeigt den Denkfehler, Rechner zuschaltbar', (tester) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final sent = <String>[];
    PanikChoiceScreen.aiFactory = (key, model) => AiService(
          apiKey: key,
          model: model,
          client: MockClient((r) async {
            sent.add('${((jsonDecode(r.body) as Map)['messages'] as List)[1]['content']}');
            return http.Response(
              jsonEncode({
                'choices': [
                  {
                    'message': {'content': jsonEncode(_quiz)},
                  },
                ],
              }),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'},
            );
          }),
        );
    await tester.pumpWidget(ChangeNotifierProvider<SettingsRepository>.value(
      value: _SettingsWithKey(),
      child: MaterialApp(
        theme: AppTheme.light,
        home: const PanikChoiceScreen(topic: 'Partielle Ableitungen', example: 'Leite ab: 1. Konstante: x'),
      ),
    ));
    await tester.pumpAndSettle();
    expect(sent.single, contains('Partielle Ableitungen'));
    expect(find.textContaining('Frage 1 von 1'), findsOneWidget);

    // Eine falsche Antwort wählen (die Reihenfolge ist gemischt).
    final wrong = find.ancestor(
      of: find.byWidgetPredicate((w) => w is MathText && w.text == r'$x^2$'),
      matching: find.byType(OutlinedButton),
    );
    await tester.tap(wrong);
    await tester.pumpAndSettle();
    expect(find.text('Noch nicht – hier steckt ein Denkfehler'), findsOneWidget);
    expect(find.byKey(const ValueKey('choice-feedback')), findsOneWidget);
    expect(find.byWidgetPredicate((w) => w is MathText && w.text.contains('nach \$y\$ abgeleitet')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('choice-calc')));
    await tester.pumpAndSettle();
    expect(find.byType(CalculatorSim), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('choice-next')));
    await tester.pumpAndSettle();
    expect(find.text('0 von 1 richtig'), findsOneWidget);
  });
}
