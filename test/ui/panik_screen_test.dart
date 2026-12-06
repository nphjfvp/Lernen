import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lernen/models/panik_content.dart';
import 'package:lernen/models/panik_state.dart';
import 'package:lernen/repositories/concept_repository.dart';
import 'package:lernen/repositories/flashcard_repository.dart';
import 'package:lernen/repositories/module_repository.dart';
import 'package:lernen/repositories/settings_repository.dart';
import 'package:lernen/services/database_service.dart';
import 'package:lernen/services/module_export_service.dart';
import 'package:lernen/services/panik_import.dart';
import 'package:lernen/theme/app_colors.dart';
import 'package:lernen/ui/panik/panik_mock_screen.dart';
import 'package:lernen/ui/panik/panik_screen.dart';
import 'package:lernen/ui/visual/worked_solution_screen.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:provider/provider.dart';

import '../services/panik_import_test.dart' as content;

class _FakePathProviderPlatform extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _FakePathProviderPlatform(this.path);
  final String path;

  @override
  Future<String?> getApplicationSupportPath() async => path;
}

void main() {
  testWidgets('Panik-Modus: einrichten, Tagesplan, neuer Typ, beenden', (tester) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final dir = Directory.systemTemp.createTempSync('lernen_panik_test_');
    PathProviderPlatform.instance = _FakePathProviderPlatform(dir.path);

    final imported = PanikImport.build(PanikContent.parse(content.sample()));
    final now = DateTime.now();
    final modules = ModuleRepository();
    await tester.runAsync(() async {
      final db = await DatabaseService.instance.database;
      await db.transaction((txn) => ModuleExportService.saveImported(txn, imported));
      await modules.save(imported.module.copyWith(examDate: DateTime(now.year, now.month, now.day + 14)));
    });

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: modules),
        ChangeNotifierProvider(create: (_) => FlashcardRepository()),
        ChangeNotifierProvider(create: (_) => ConceptRepository()),
        ChangeNotifierProvider(create: (_) => SettingsRepository()),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        home: PanikScreen(moduleId: imported.module.id),
      ),
    ));
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> tap(String key) async {
      await tester.ensureVisible(find.byKey(ValueKey(key)));
      await tester.tap(find.byKey(ValueKey(key)));
      await settle();
    }

    await settle();
    // Einrichtung: Klausurdatum vom Fach übernommen.
    expect(find.byKey(const ValueKey('panik-setup-save')), findsOneWidget);
    expect(find.textContaining('Klausur am'), findsOneWidget);
    await tap('panik-setup-save');

    expect(find.text('Noch 14 Tage bis zur Klausur'), findsOneWidget);
    // Erst der Eingangstest als einziger großer Knopf, der Tag nur als Überblick.
    expect(find.byKey(const ValueKey('panik-placement')), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-next')), findsNothing);
    expect(find.text('Neu: Ableiten'), findsOneWidget);
    expect(find.text('Gemischt, ohne Überschrift'), findsWidgets);
    expect(find.text('Formelabruf'), findsOneWidget);
    expect(find.byKey(const ValueKey('panik-progress-summary')), findsOneWidget);
    expect(find.textContaining('Skript'), findsNothing, reason: 'keine Lese-Funktion');

    // Eingangstest überspringen → der nächste Block wird der große Knopf.
    await tap('panik-placement-skip');
    expect(find.byKey(const ValueKey('panik-placement')), findsNothing);
    expect(find.text('Jetzt: Neu: Ableiten'), findsOneWidget);

    // Neuer Typ: erst die Vorlesung, Üben freiwillig.
    await tap('panik-next');
    expect(find.byKey(const ValueKey('panik-lecture-hub')), findsOneWidget);
    expect(find.text('Vorlesung starten'), findsOneWidget);
    await tap('panik-lecture');
    final board = tester.widget<WorkedSolutionScreen>(find.byType(WorkedSolutionScreen));
    expect((board.lecture, board.autoStart), (true, true));
    await tester.pageBack();
    await settle();
    expect(find.text('Vorlesung nochmal (mehr Fragen)'), findsOneWidget);
    // Wer sich sicher fühlt, geht aufs Papier – dann mit dem (gefadeten) Beispiel.
    await tap('panik-to-paper');
    expect(find.text('Beispiel – Rest selbst rechnen'), findsOneWidget);
    await tester.pageBack();
    await settle();

    // Jeder Typ öffnet seine Vorlesung auch außerhalb des Plans.
    final typeRow = find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('panik-type-'));
    final ableiten = find.ancestor(of: find.text('Ableiten'), matching: typeRow);
    expect(ableiten, findsOneWidget);
    await tester.ensureVisible(ableiten);
    await tester.tap(ableiten);
    await settle();
    expect(find.byKey(const ValueKey('panik-lecture-hub')), findsOneWidget);
    await tester.pageBack();
    await settle();

    // Beenden löscht nur den Panik-Stand.
    await tap('panik-end');
    await tester.tap(find.text('Beenden'));
    await settle();
    final state = await tester.runAsync(() => PanikState.load(imported.module.id));
    expect(state, isNull);
  });

  testWidgets('Probeklausur: rechnen, abgeben, abgleichen, Note und gespeichert', (tester) async {
    tester.view.physicalSize = const Size(900, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final dir = Directory.systemTemp.createTempSync('lernen_panik_mock_test_');
    PathProviderPlatform.instance = _FakePathProviderPlatform(dir.path);
    final imported = PanikImport.build(PanikContent.parse(content.sample()));
    final flashcards = FlashcardRepository();
    await tester.runAsync(() => flashcards.saveAll(imported.flashcards));
    final state = PanikState(moduleId: imported.module.id, start: DateTime.now());
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: flashcards),
        ChangeNotifierProvider(create: (_) => SettingsRepository()),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        home: PanikMockScreen(state: state, cards: imported.flashcards, typeTitles: const {'B': 'Integrieren'}),
      ),
    ));
    Future<void> settle() async {
      for (var i = 0; i < 6; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> tap(String key) async {
      await tester.ensureVisible(find.byKey(ValueKey(key)));
      await tester.tap(find.byKey(ValueKey(key)));
      await settle();
    }

    expect(find.textContaining('1 Aufgaben, Zeitlimit 30 Minuten'), findsOneWidget);
    await tap('panik-mock-start');
    expect(find.byKey(const ValueKey('panik-mock-clock')), findsOneWidget);
    expect(find.textContaining('Aufgabe 1:'), findsOneWidget);
    await tap('panik-mock-hand-in');
    await tap('panik-reveal');
    await tap('panik-wrong');
    await tap('panik-cause-calculation');
    await tap('panik-done');
    for (var i = 0; i < 4; i++) {
      await settle();
    }
    expect(find.textContaining('0 von 1 richtig'), findsOneWidget);
    expect(find.text('• Integrieren'), findsOneWidget);
    final saved = await tester.runAsync(() => PanikState.load(imported.module.id));
    expect(saved!.mocks.single.total, 1);
  });
}
