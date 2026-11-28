import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lernen/models/app_settings.dart';
import 'package:lernen/models/flashcard.dart';
import 'package:lernen/models/lecture_unit.dart';
import 'package:lernen/models/material_item.dart';
import 'package:lernen/models/module.dart';
import 'package:lernen/models/panik_content.dart';
import 'package:lernen/repositories/card_flag_repository.dart';
import 'package:lernen/repositories/concept_repository.dart';
import 'package:lernen/repositories/flashcard_repository.dart';
import 'package:lernen/repositories/lab_experiment_repository.dart';
import 'package:lernen/repositories/lecture_unit_repository.dart';
import 'package:lernen/repositories/material_repository.dart';
import 'package:lernen/repositories/module_repository.dart';
import 'package:lernen/repositories/settings_repository.dart';
import 'package:lernen/repositories/summary_repository.dart';
import 'package:lernen/services/panik_import.dart';
import 'package:lernen/theme/app_theme.dart';
import 'package:lernen/ui/modules/module_detail_screen.dart';
import 'package:lernen/ui/practice/study_sequence_screen.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:provider/provider.dart';

import '../services/panik_import_test.dart' as panik;

class _FakePathProviderPlatform extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _FakePathProviderPlatform(this.path);
  final String path;

  @override
  Future<String?> getApplicationSupportPath() async => path;

  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}

/// Fach-Seite in Handybreite (412 px, wie ein Pixel): Die Material-Zeile lief
/// mit „N Aufgaben der Reihe nach“ über und schnitt Dateinamen nach wenigen
/// Zeichen ab.
void main() {
  setUpAll(() {
    PathProviderPlatform.instance = _FakePathProviderPlatform(
      Directory.systemTemp.createTempSync('lernen_module_phone_').path,
    );
  });

  testWidgets('Material-Zeilen am Handy: kein Überlauf, ganzer Name, „der Reihe nach“, Löschen im Menü', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 3600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final modules = ModuleRepository();
    final materials = MaterialRepository();
    final cards = FlashcardRepository();
    final units = LectureUnitRepository();
    final settings = SettingsRepository();
    const longName = 'Übung 2 Achse Transportwagen mit sehr langem Dateinamen Wintersemester.pdf';
    await tester.runAsync(() async {
      await settings.update(const AppSettings(openRouterApiKey: 'sk-test'));
      await modules.save(
        Module(
          id: 'ph',
          name: 'Maschinenelemente',
          colorValue: 0xFF3D5AFE,
          icon: '⚙️',
          examDate: null,
          createdAt: DateTime(2026, 9, 1),
        ),
      );
      await units.saveAll([
        LectureUnit(id: 'pu', moduleId: 'ph', title: 'Einheit 2 – Achsen und Wellen', createdAt: DateTime(2026, 9, 8)),
      ]);
      await materials.save(
        MaterialItem(
          id: 'pm',
          moduleId: 'ph',
          fileName: longName,
          kind: MaterialKind.exercise,
          extractedText: 'x',
          createdAt: DateTime(2026, 9, 9),
          unitId: 'pu',
        ),
      );
      await cards.saveAll([
        for (var i = 0; i < 12; i++)
          Flashcard(
            id: 'pc$i',
            moduleId: 'ph',
            front: 'Frage $i',
            back: 'Antwort',
            createdAt: DateTime(2026, 9, 2, 10, i),
            due: DateTime(2026, 9, 2),
            unitId: 'pu',
            sourceMaterialId: 'pm',
          ),
      ]);
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: modules),
          ChangeNotifierProvider.value(value: materials),
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider.value(value: cards),
          ChangeNotifierProvider.value(value: units),
          ChangeNotifierProvider(create: (_) => SummaryRepository()),
          ChangeNotifierProvider(create: (_) => ConceptRepository()),
          ChangeNotifierProvider(create: (_) => CardFlagRepository()),
          ChangeNotifierProvider(create: (_) => LabExperimentRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const ModuleDetailScreen(moduleId: 'ph', initialTab: ModuleTab.material),
        ),
      ),
    );
    for (var i = 0; i < 40 && find.text(longName).evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull, reason: 'kein RenderFlex-Überlauf in Handybreite');
    expect(find.text(longName), findsOneWidget);
    expect(find.text('12 Aufgaben der Reihe nach'), findsOneWidget);
    // Der Name bekommt die Breite der Zeile (früher blieben ~100 px).
    expect(tester.getSize(find.text(longName)).width, greaterThan(220));

    // Drei Reiter: „Lernen“ zeigt Üben und den Lernstand, „Verstehen“ die
    // Erklär-Wege, „Material“ die Dateien – jeweils nur das, ohne Überlauf.
    Future<void> openTab(String name) async {
      await tester.tap(find.byKey(ValueKey('module-tab-$name')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull, reason: 'Reiter $name in Handybreite');
    }

    await openTab('learn');
    expect(find.byKey(const ValueKey('module-practice')), findsOneWidget);
    expect(find.byKey(const ValueKey('module-progress')), findsOneWidget);
    expect(find.text('Probeklausur'), findsOneWidget);
    expect(find.text(longName), findsNothing);
    // „Der Reihe nach“: Einheit oder PDF wählen.
    await tester.tap(find.byKey(const ValueKey('module-practice-sequence')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('module-sequence-sheet')), findsOneWidget);
    expect(find.byKey(const ValueKey('module-sequence-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('module-sequence-1')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await openTab('understand');
    expect(find.byKey(const ValueKey('module-visual-learn')), findsOneWidget);
    expect(find.text('Vorbereiten'), findsOneWidget);
    expect(find.byKey(const ValueKey('module-practice')), findsNothing);

    await openTab('material');
    expect(find.text(longName), findsOneWidget);

    // Löschen steht im Menü (mit Rückfrage), nicht mehr neben der Checkbox.
    await tester.ensureVisible(find.byTooltip('Weitere Aktionen'));
    await tester.tap(find.byTooltip('Weitere Aktionen'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('material-delete-pm')));
    await tester.pumpAndSettle();
    expect(find.text('Material löschen?'), findsOneWidget);
    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();

    // Der Link führt in „Der Reihe nach“.
    await tester.ensureVisible(find.byKey(const ValueKey('material-tasks-pm')));
    await tester.tap(find.byKey(const ValueKey('material-tasks-pm')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(StudySequenceScreen), findsOneWidget);
  });

  testWidgets('Panik-Fach am Handy: keine Reiter, nur ein großer Knopf', (tester) async {
    tester.view.physicalSize = const Size(412, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final imported = PanikImport.build(PanikContent.parse(panik.sample()));
    final modules = ModuleRepository();
    final cards = FlashcardRepository();
    await tester.runAsync(() async {
      await modules.save(imported.module);
      await cards.saveAll(imported.flashcards);
    });
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: modules),
          ChangeNotifierProvider.value(value: cards),
          ChangeNotifierProvider(create: (_) => MaterialRepository()),
          ChangeNotifierProvider(create: (_) => SettingsRepository()),
          ChangeNotifierProvider(create: (_) => LectureUnitRepository()),
          ChangeNotifierProvider(create: (_) => SummaryRepository()),
          ChangeNotifierProvider(create: (_) => ConceptRepository()),
          ChangeNotifierProvider(create: (_) => CardFlagRepository()),
          ChangeNotifierProvider(create: (_) => LabExperimentRepository()),
        ],
        child: MaterialApp(theme: AppTheme.light, home: ModuleDetailScreen(moduleId: imported.module.id)),
      ),
    );
    for (var i = 0; i < 40 && find.byKey(const ValueKey('module-panik')).evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(tester.takeException(), isNull);
    expect(find.text('Panik-Modus starten'), findsOneWidget);
    expect(find.byKey(const ValueKey('module-tabs')), findsNothing);
    expect(find.byKey(const ValueKey('module-practice')), findsNothing, reason: 'kein „Der Reihe nach“');
    expect(tester.getSize(find.byKey(const ValueKey('module-panik'))).height, greaterThan(80), reason: 'groß zum Draufdrücken');
    await tester.pumpAndSettle();
  });
}
