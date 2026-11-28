import 'package:sembast/sembast.dart';

import '../services/calendar_days.dart';
import '../services/database_service.dart';

/// Eine geschriebene Probeklausur des Panik-Modus.
class PanikMock {
  const PanikMock({required this.date, required this.correct, required this.total});
  final DateTime date;
  final int correct;
  final int total;

  Map<String, dynamic> toMap() => {'date': date.toIso8601String(), 'correct': correct, 'total': total};
  static PanikMock? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final date = DateTime.tryParse('${raw['date']}');
    if (date == null) return null;
    return PanikMock(date: date, correct: (raw['correct'] as num?)?.toInt() ?? 0, total: (raw['total'] as num?)?.toInt() ?? 0);
  }
}

/// Einstellungen und Tagesstand des Panik-Modus für EIN Fach (Klausurdatum
/// steht am Fach selbst). Liegt nur auf diesem Gerät (Store `settings`,
/// Schlüssel `panik_<Fach-ID>`); „Panik-Modus beenden“ löscht ihn – die
/// Karten bleiben.
class PanikState {
  const PanikState({
    required this.moduleId,
    required this.start,
    this.hoursPerDay = 4,
    this.tableAllowed = true,
    this.placementDone = false,
    this.placedOut = const {},
    this.mocks = const [],
    this.doneDate,
    this.mixedDone = 0,
    this.formulasDone = false,
  });

  final String moduleId;

  /// Erster Tag des Plans (für „erste Hälfte = neuer Stoff“).
  final DateTime start;
  final double hoursPerDay;

  /// Laplace-Korrespondenztabelle in der Klausur erlaubt (dann auch beim Üben benutzen).
  final bool tableAllowed;
  final bool placementDone;

  /// Typen, die im Eingangstest schon saßen (keine Beispielphase).
  final Set<String> placedOut;
  final List<PanikMock> mocks;

  /// Heute erledigt: gemischte Blöcke, Formelabruf (gilt nur für [doneDate]).
  final DateTime? doneDate;
  final int mixedDone;
  final bool formulasDone;

  bool _isToday(DateTime now) => doneDate != null && calendarDaysBetween(doneDate!, now) == 0;
  int mixedDoneOn(DateTime now) => _isToday(now) ? mixedDone : 0;
  bool formulasDoneOn(DateTime now) => _isToday(now) && formulasDone;

  PanikState copyWith({
    double? hoursPerDay,
    bool? tableAllowed,
    bool? placementDone,
    Set<String>? placedOut,
    List<PanikMock>? mocks,
    DateTime? doneDate,
    int? mixedDone,
    bool? formulasDone,
  }) =>
      PanikState(
        moduleId: moduleId,
        start: start,
        hoursPerDay: hoursPerDay ?? this.hoursPerDay,
        tableAllowed: tableAllowed ?? this.tableAllowed,
        placementDone: placementDone ?? this.placementDone,
        placedOut: placedOut ?? this.placedOut,
        mocks: mocks ?? this.mocks,
        doneDate: doneDate ?? this.doneDate,
        mixedDone: mixedDone ?? this.mixedDone,
        formulasDone: formulasDone ?? this.formulasDone,
      );

  /// Heute einen gemischten Block bzw. den Formelabruf erledigt.
  PanikState withMixedDone(DateTime now) => copyWith(doneDate: now, mixedDone: mixedDoneOn(now) + 1, formulasDone: formulasDoneOn(now));
  PanikState withFormulasDone(DateTime now) => copyWith(doneDate: now, mixedDone: mixedDoneOn(now), formulasDone: true);

  Map<String, dynamic> toMap() => {
        'moduleId': moduleId,
        'start': start.toIso8601String(),
        'hoursPerDay': hoursPerDay,
        'tableAllowed': tableAllowed,
        'placementDone': placementDone,
        'placedOut': placedOut.toList(),
        'mocks': [for (final m in mocks) m.toMap()],
        if (doneDate != null) 'doneDate': doneDate!.toIso8601String(),
        'mixedDone': mixedDone,
        'formulasDone': formulasDone,
      };

  static PanikState? fromMap(Object? raw) {
    if (raw is! Map) return null;
    final start = DateTime.tryParse('${raw['start']}');
    if (start == null) return null;
    return PanikState(
      moduleId: '${raw['moduleId'] ?? ''}',
      start: start,
      hoursPerDay: (raw['hoursPerDay'] as num?)?.toDouble() ?? 4,
      tableAllowed: raw['tableAllowed'] != false,
      placementDone: raw['placementDone'] == true,
      placedOut: {for (final t in (raw['placedOut'] as List?) ?? const []) '$t'},
      mocks: [for (final m in (raw['mocks'] as List?) ?? const []) ?PanikMock.fromMap(m)],
      doneDate: DateTime.tryParse('${raw['doneDate'] ?? ''}'),
      mixedDone: (raw['mixedDone'] as num?)?.toInt() ?? 0,
      formulasDone: raw['formulasDone'] == true,
    );
  }

  static String _key(String moduleId) => 'panik_$moduleId';

  static Future<PanikState?> load(String moduleId, {DatabaseClient? client}) async {
    final db = client ?? await DatabaseService.instance.database;
    return fromMap(await DatabaseService.settings.record(_key(moduleId)).get(db));
  }

  Future<void> save({DatabaseClient? client}) async {
    final db = client ?? await DatabaseService.instance.database;
    await DatabaseService.settings.record(_key(moduleId)).put(db, toMap());
  }

  static Future<void> delete(String moduleId, {DatabaseClient? client}) async {
    final db = client ?? await DatabaseService.instance.database;
    await DatabaseService.settings.record(_key(moduleId)).delete(db);
  }
}
