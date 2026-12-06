import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/concept.dart';
import '../../models/flashcard.dart';
import '../../models/module.dart';
import '../../models/panik_content.dart';
import '../../models/panik_state.dart';
import '../../repositories/concept_repository.dart';
import '../../repositories/flashcard_repository.dart';
import '../../repositories/module_repository.dart';
import '../../repositories/review_log_repository.dart';
import '../../services/answer_signals.dart';
import '../../services/calendar_days.dart';
import '../../services/panik_import.dart';
import '../../services/panik_planner.dart';
import '../../theme/app_colors.dart';
import '../practice/practice_screen.dart';
import 'panik_learn_screen.dart';
import 'panik_mock_screen.dart';
import 'panik_paper_view.dart';

/// Panik-Modus eines Fachs mit Panik-Inhalten: Einrichtung, Eingangstest,
/// Tagesplan (jeden Tag neu aus dem Stand berechnet, siehe PanikPlanner),
/// Fortschritt je Typ und Klausurtag. Keine Funktion zum Skript-Lesen –
/// gelernt wird durch Rechnen.
class PanikScreen extends StatefulWidget {
  const PanikScreen({super.key, required this.moduleId});
  final String moduleId;

  /// Hat das Fach Panik-Inhalte?
  static bool hasContent(List<Flashcard> cards) => cards.any((c) => PanikCardInfo.of(c) != null);

  @override
  State<PanikScreen> createState() => _PanikScreenState();
}

class _PanikScreenState extends State<PanikScreen> {
  PanikState? _state;
  bool _loading = true;
  List<ReviewLogEntry> _log = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  Future<void> _reload() async {
    final cards = context.read<FlashcardRepository>();
    final concepts = context.read<ConceptRepository>();
    await cards.loadForModule(widget.moduleId);
    await concepts.loadForModule(widget.moduleId);
    final state = await PanikState.load(widget.moduleId);
    final log = await ReviewLogRepository.load(moduleId: widget.moduleId);
    if (!mounted) return;
    setState(() {
      _state = state;
      _log = log;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final module = context.watch<ModuleRepository>().modules.where((m) => m.id == widget.moduleId).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('Panik-Modus')),
      body: _loading || module == null
          ? const Center(child: CircularProgressIndicator())
          : (_state == null || module.examDate == null)
              ? _setup(c, module)
              : _today(c, module, _state!),
    );
  }

  // ---------------------------------------------------------------- Einrichtung
  Widget _setup(AppColors c, Module module) => _PanikSetup(
        module: module,
        initial: _state,
        onSave: (exam, hours, table) async {
          final moduleRepo = context.read<ModuleRepository>();
          await moduleRepo.save(module.copyWith(examDate: exam));
          final state = (_state ?? PanikState(moduleId: module.id, start: DateTime.now())).copyWith(hoursPerDay: hours, tableAllowed: table);
          await state.save();
          await _reload();
        },
      );

  // ---------------------------------------------------------------- Tagesplan
  Widget _today(AppColors c, Module module, PanikState state) {
    final now = DateTime.now();
    final cards = context.watch<FlashcardRepository>().forModule(module.id);
    final concepts = context.watch<ConceptRepository>().forModule(module.id);
    final types = PanikPlanner.typesFrom(cards, concepts);
    final titles = {for (final t in types) t.id: t.title};
    final progress = PanikPlanner.progressFrom(cards: cards, log: _log, placedOut: state.placedOut, start: state.start);
    // Plan vom Morgen: heute eingeführte Typen zählen als heutiger Block (erledigt).
    final introducedToday = {
      for (final e in progress.entries)
        if (e.value.introducedOn != null && calendarDaysBetween(e.value.introducedOn!, now) == 0 && !state.placedOut.contains(e.key)) e.key,
    };
    final plan = PanikPlanner.plan(
      today: now,
      start: state.start,
      exam: module.examDate!,
      hoursPerDay: state.hoursPerDay,
      types: types,
      progress: {for (final e in progress.entries) if (!introducedToday.contains(e.key)) e.key: e.value},
      mocksDone: state.mocks.where((m) => calendarDaysBetween(m.date, now) != 0).length,
    );
    final mockToday = state.mocks.any((m) => calendarDaysBetween(m.date, now) == 0);
    final done = [
      for (final (i, b) in plan.blocks.indexed)
        switch (b.kind) {
          PlanBlockKind.newType => introducedToday.contains(b.typeId),
          PlanBlockKind.mixed => plan.blocks.take(i + 1).where((x) => x.kind == PlanBlockKind.mixed).length <= state.mixedDoneOn(now),
          PlanBlockKind.formulas => state.formulasDoneOn(now),
          PlanBlockKind.mock => mockToday,
        },
    ];
    final next = done.indexOf(false);
    final nextText = next >= 0 ? _blockText(plan.blocks[next], progress, titles) : null;
    final placement = !state.placementDone && plan.phase != PlanPhase.examDay && plan.phase != PlanPhase.over;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        _header(c, module, plan),
        if (plan.phase == PlanPhase.examDay || plan.phase == PlanPhase.over) _examDay(c),
        const SizedBox(height: 14),
        // Immer nur EIN nächster Schritt als großer Knopf – nichts auswählen müssen.
        if (placement) ...[
          PanikBigButton(
            key: const ValueKey('panik-placement'),
            icon: Icons.flag_outlined,
            title: 'Jetzt: Eingangstest',
            subtitle: 'Eine Aufgabe je Pflichtkern-Typ. Was schon sicher sitzt, überspringt später die Beispiele.',
            onTap: () async {
              final placed = await Navigator.of(context).push<Set<String>>(
                MaterialPageRoute(builder: (_) => _PanikPlacementScreen(cards: cards, types: types.where((t) => t.core).toList())),
              );
              if (placed == null) return;
              await state.copyWith(placementDone: true, placedOut: {...state.placedOut, ...placed}).save();
              await _reload();
            },
          ),
          Center(
            child: TextButton(
              key: const ValueKey('panik-placement-skip'),
              onPressed: () async {
                await state.copyWith(placementDone: true).save();
                await _reload();
              },
              child: const Text('Eingangstest überspringen'),
            ),
          ),
        ] else if (next >= 0)
          PanikBigButton(
            key: const ValueKey('panik-next'),
            icon: nextText!.$3,
            title: 'Jetzt: ${nextText.$1}',
            subtitle: '${plan.blocks[next].minutes} min · ${nextText.$2}',
            onTap: () => _startBlock(plan.blocks[next], plan, state, cards, progress, concepts),
          )
        else if (plan.blocks.isNotEmpty)
          Container(
            key: const ValueKey('panik-today-done'),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: c.goodSoft, borderRadius: BorderRadius.circular(22)),
            child: Text('Für heute fertig. Jetzt Pause – Schlaf festigt, was du heute gerechnet hast.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: c.ink, height: 1.4)),
          ),
        if (plan.dropped.isNotEmpty) _dropped(c, plan, titles),
        if (plan.blocks.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text('Heute insgesamt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: c.ink)),
          const SizedBox(height: 6),
          for (final (i, b) in plan.blocks.indexed) _blockTile(c, i, b, progress, titles, done: done[i], current: !placement && i == next),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text('Danach ist Schluss – Schlaf in der ganzen Lernphase zählt mehr als eine lange Nacht.',
                style: TextStyle(color: c.inkMuted, fontSize: 12.5)),
          ),
        ],
        const SizedBox(height: 20),
        _progress(c, types, progress, plan, cards, concepts),
        const SizedBox(height: 24),
        OutlinedButton(key: const ValueKey('panik-settings'), onPressed: () => setState(() => _state = null), child: const Text('Datum/Lernstunden ändern')),
        TextButton(key: const ValueKey('panik-end'), onPressed: () => _end(state), child: const Text('Panik-Modus beenden')),
      ],
    );
  }

  Widget _header(AppColors c, Module module, DayPlan plan) {
    final phase = switch (plan.phase) {
      PlanPhase.learn => 'Neuer Stoff + gemischtes Wiederholen',
      PlanPhase.consolidate => 'Kein neuer Stoff mehr – nur noch gemischt',
      PlanPhase.finalDay => 'Letzter Tag: leicht, früh Schluss',
      PlanPhase.examDay => 'Klausurtag',
      PlanPhase.over => 'Klausur vorbei',
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            plan.daysLeft > 0 ? 'Noch ${plan.daysLeft} ${plan.daysLeft == 1 ? 'Tag' : 'Tage'} bis zur Klausur' : phase,
            key: const ValueKey('panik-days-left'),
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: c.accentOnSoft),
          ),
          Text('${DateFormat('d.M.yyyy').format(module.examDate!)} · $phase', style: TextStyle(color: c.accentOnSoft)),
          if (plan.behind > 0)
            Text('${plan.behind} ${plan.behind == 1 ? 'Typ' : 'Typen'} im Rückstand – der Plan verteilt das auf die nächsten Tage.',
                style: TextStyle(color: c.warn, fontSize: 12.5)),
        ],
      ),
    );
  }

  Widget _examDay(AppColors c) => Container(
        key: const ValueKey('panik-exam-day'),
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: c.surface, border: Border.all(color: c.border), borderRadius: BorderRadius.circular(18)),
        child: Text(
          'Heute kein neuer Stoff.\n\n'
          '• 10 Minuten vor der Klausur: Schreib deine Sorgen frei auf ein Blatt – das entlastet den Kopf '
          '(Ramirez & Beilock 2011).\n'
          '• Aufregung ist Energie, die dir hilft – nicht Angst, die bremst (Jamieson 2010).\n'
          '• In der Klausur: erst Verfahren erkennen, dann rechnen. Was du heute nicht kannst, lernst du auch nicht mehr – du kannst genug.',
          style: TextStyle(color: c.ink, height: 1.45),
        ),
      );

  Widget _dropped(AppColors c, DayPlan plan, Map<String, String> titles) => Container(
        key: const ValueKey('panik-dropped'),
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: c.warnSoft, borderRadius: BorderRadius.circular(14)),
        child: Text(
          'Dafür reicht die Zeit nicht (nur angerissen/gestrichen): ${plan.dropped.map((id) => titles[id] ?? id).join(', ')}. '
          'Mehr Lernstunden pro Tag holen sie zurück.',
          style: TextStyle(color: c.ink, fontSize: 13, height: 1.4),
        ),
      );

  (String, String, IconData) _blockText(PlanBlock b, Map<String, TypeProgress> progress, Map<String, String> titles) => switch (b.kind) {
        PlanBlockKind.newType => (
            'Neu: ${titles[b.typeId] ?? b.typeId}',
            (progress[b.typeId]?.mastered ?? false) ? 'Sitzt schon – direkt Aufgaben' : 'Vorlesung → freiwillig üben → selbst rechnen',
            Icons.lightbulb_outline
          ),
        PlanBlockKind.mixed => (
            'Gemischt, ohne Überschrift',
            'Erst Verfahren wählen, dann rechnen. Fühlt sich schwerer an als Blockweise – wirkt aber besser '
                '(eine Woche später 63 % statt 20 %, Rohrer & Taylor 2007).',
            Icons.shuffle
          ),
        PlanBlockKind.mock => ('Probeklausur', 'Unter Zeitdruck, mit den erlaubten Hilfsmitteln, danach abgleichen', Icons.assignment_outlined),
        PlanBlockKind.formulas => ('Formelabruf', 'Formeln aus dem Kopf – erst auf ein leeres Blatt, dann aufdecken', Icons.functions),
      };

  /// Überblick über den Tag – nur zum Ansehen; gestartet wird über den großen Knopf.
  Widget _blockTile(AppColors c, int i, PlanBlock b, Map<String, TypeProgress> progress, Map<String, String> titles,
      {required bool done, required bool current}) {
    final (title, _, icon) = _blockText(b, progress, titles);
    return Padding(
      key: ValueKey('panik-block-$i'),
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(done ? Icons.check_circle : (current ? Icons.play_circle_fill : icon), size: 20, color: done ? c.good : (current ? c.accent : c.inkMuted)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: done ? c.inkMuted : c.ink,
                fontWeight: current ? FontWeight.w700 : FontWeight.w400,
                decoration: done ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          Text('${b.minutes} min${b.pauseAfter > 0 ? ' + ${b.pauseAfter} Pause' : ''}', style: TextStyle(fontSize: 12, color: c.inkMuted)),
        ],
      ),
    );
  }

  Future<void> _startBlock(
    PlanBlock b,
    DayPlan plan,
    PanikState state,
    List<Flashcard> cards,
    Map<String, TypeProgress> progress,
    List<Concept> concepts,
  ) async {
    final nav = Navigator.of(context);
    final now = DateTime.now();
    switch (b.kind) {
      case PlanBlockKind.newType:
        await _openType(b.typeId!, cards, concepts, skipExamples: progress[b.typeId]?.mastered ?? false);
      case PlanBlockKind.mixed:
        final set = PanikPlanner.mixedSet(
          cards: cards,
          progress: {...progress, for (final id in plan.newTypes) id: progress[id] ?? TypeProgress(introducedOn: now)},
          dueTypes: plan.dueTypes,
          today: now,
          start: state.start,
        );
        if (set.isEmpty) return _snack('Noch keine Typen eingeführt – zuerst einen neuen Typ lernen.');
        await nav.push(MaterialPageRoute(builder: (_) => PracticeScreen.cards(title: 'Gemischt', cards: set)));
        await state.withMixedDone(now).save();
      case PlanBlockKind.formulas:
        final introduced = {for (final e in progress.entries) if (e.value.introduced) e.key};
        final formulas = [
          for (final c in cards)
            if (PanikCardInfo.of(c) case final info? when info.kind == PanikItemKind.formula && introduced.contains(info.typeId)) c,
        ];
        if (formulas.isEmpty) return _snack('Noch keine Formeln zu eingeführten Typen.');
        await nav.push(MaterialPageRoute(builder: (_) => PracticeScreen.cards(title: 'Formelabruf', cards: formulas)));
        await state.withFormulasDone(now).save();
      case PlanBlockKind.mock:
        final titles = {for (final c in concepts) for (final card in cards) if (card.conceptId == c.id) PanikCardInfo.of(card)!.typeId: c.title};
        await nav.push(MaterialPageRoute(builder: (_) => PanikMockScreen(state: state, cards: cards, typeTitles: titles)));
    }
    await _reload();
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  // ---------------------------------------------------------------- Fortschritt
  Widget _progress(AppColors c, List<PlanType> types, Map<String, TypeProgress> progress, DayPlan plan,
      List<Flashcard> cards, List<Concept> concepts) {
    double share(bool core) {
      final group = types.where((t) => t.core == core).toList();
      if (group.isEmpty) return 0;
      return group.fold(0.0, (s, t) => s + (progress[t.id]?.confidence ?? 0)) / group.length;
    }

    final status = plan.behind == 0 && plan.dropped.isEmpty ? 'Im Plan' : '${plan.behind + plan.dropped.length} Typen offen oder gestrichen';
    return Column(
      key: const ValueKey('panik-progress'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Wie sicher bist du?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: c.ink)),
        const SizedBox(height: 4),
        Text(
          'Gezählt werden nur Aufgaben mindestens einen Tag nach der Einführung – nicht, wie flüssig es direkt nach dem Beispiel lief.',
          style: TextStyle(color: c.inkMuted, fontSize: 12.5, height: 1.4),
        ),
        const SizedBox(height: 8),
        Text('Pflichtkern ${(share(true) * 100).round()} % sicher · Ausbau ${(share(false) * 100).round()} % · $status',
            key: const ValueKey('panik-progress-summary'), style: TextStyle(fontWeight: FontWeight.w600, color: c.ink)),
        const SizedBox(height: 4),
        Text('Tipp auf einen Typ: Vorlesung und freiwillig üben – jederzeit, auch außerhalb des Plans.',
            style: TextStyle(color: c.inkMuted, fontSize: 12.5)),
        const SizedBox(height: 4),
        for (final t in types)
          InkWell(
            key: ValueKey('panik-type-${t.id}'),
            onTap: () => _openType(t.id, cards, concepts),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.co_present_outlined, size: 18, color: c.accent),
                  const SizedBox(width: 8),
                  Expanded(child: Text('${t.core ? '' : '(Ausbau) '}${t.title}', style: TextStyle(fontSize: 13, color: c.ink))),
                  SizedBox(
                    width: 90,
                    child: (progress[t.id]?.confidence) == null
                        ? Text(progress[t.id]?.introduced ?? false ? 'noch offen' : 'neu', style: TextStyle(fontSize: 12, color: c.inkMuted))
                        : LinearProgressIndicator(value: progress[t.id]!.confidence, minHeight: 6, color: c.good, backgroundColor: c.surfaceAlt),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  /// Lernablauf eines Typs: [skipExamples] = sitzt schon, direkt Aufgaben;
  /// sonst zuerst die Vorlesung.
  Future<void> _openType(String typeId, List<Flashcard> cards, List<Concept> concepts, {bool skipExamples = false}) {
    final typeCards = [for (final c in cards) if (PanikCardInfo.of(c)?.typeId == typeId) c];
    final concept = concepts.where((c) => typeCards.any((t) => t.conceptId == c.id)).firstOrNull;
    return Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PanikLearnScreen(
        title: concept?.title ?? 'Neuer Typ',
        cards: typeCards,
        skipExamples: skipExamples,
        recognition: concept?.explanation.split('\n\n').firstOrNull ?? '',
      ),
    ));
  }

  Future<void> _end(PanikState state) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Panik-Modus beenden?'),
        content: const Text('Plan und Einstellungen werden gelöscht. Die Karten und dein Lernstand bleiben im Fach; '
            'das ganze Fach löschst du wie jedes andere über das Fach-Menü.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Abbrechen')),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Beenden')),
        ],
      ),
    );
    if (ok != true) return;
    await PanikState.delete(state.moduleId);
    if (mounted) Navigator.of(context).pop();
  }
}

/// Einrichtung: Klausurdatum, Lernstunden pro Tag, Laplace-Tabelle erlaubt?
class _PanikSetup extends StatefulWidget {
  const _PanikSetup({required this.module, required this.initial, required this.onSave});
  final Module module;
  final PanikState? initial;
  final Future<void> Function(DateTime exam, double hours, bool table) onSave;

  @override
  State<_PanikSetup> createState() => _PanikSetupState();
}

class _PanikSetupState extends State<_PanikSetup> {
  late DateTime? _exam = widget.module.examDate;
  late double _hours = widget.initial?.hoursPerDay ?? 4;
  late bool _table = widget.initial?.tableAllowed ?? true;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Panik-Modus einrichten', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: c.ink)),
        const SizedBox(height: 6),
        Text('Die App plant jeden Tag neu: neuer Stoff zuerst, dann gemischt wiederholen, zwei Probeklausuren, letzter Tag leicht.',
            style: TextStyle(color: c.inkMuted, height: 1.4)),
        const SizedBox(height: 16),
        ListTile(
          key: const ValueKey('panik-exam-date'),
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event),
          title: Text(_exam == null ? 'Klausurdatum wählen' : 'Klausur am ${DateFormat('d.M.yyyy').format(_exam!)}'),
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: context,
              initialDate: _exam ?? now.add(const Duration(days: 21)),
              firstDate: DateTime(now.year, now.month, now.day + 1),
              lastDate: DateTime(now.year + 1, now.month, now.day),
            );
            if (picked != null) setState(() => _exam = picked);
          },
        ),
        const SizedBox(height: 8),
        Text('Lernstunden pro Tag: ${_hours.toStringAsFixed(_hours % 1 == 0 ? 0 : 1)}', style: TextStyle(color: c.ink)),
        Slider(key: const ValueKey('panik-hours'), value: _hours, min: 1, max: 10, divisions: 18, onChanged: (v) => setState(() => _hours = v)),
        SwitchListTile(
          key: const ValueKey('panik-table'),
          contentPadding: EdgeInsets.zero,
          title: const Text('Laplace-Tabelle in der Klausur erlaubt'),
          subtitle: const Text('Dann beim Üben genauso benutzen'),
          value: _table,
          onChanged: (v) => setState(() => _table = v),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: const ValueKey('panik-setup-save'),
          onPressed: _exam == null ? null : () => widget.onSave(_exam!, _hours, _table),
          child: const Text('Plan starten'),
        ),
      ],
    );
  }
}

/// Eingangstest: je Pflichtkern-Typ eine Aufgabe; richtig und „ging leicht“ →
/// Typ sitzt (keine Beispielphase). Misst nur – zählt nicht für FSRS.
class _PanikPlacementScreen extends StatefulWidget {
  const _PanikPlacementScreen({required this.cards, required this.types});
  final List<Flashcard> cards;
  final List<PlanType> types;

  @override
  State<_PanikPlacementScreen> createState() => _PanikPlacementScreenState();
}

class _PanikPlacementScreenState extends State<_PanikPlacementScreen> {
  late final List<Flashcard> _tasks = [
    for (final t in widget.types)
      ?widget.cards.where((c) {
        final info = PanikCardInfo.of(c);
        return info != null && info.typeId == t.id && info.kind == PanikItemKind.task;
      }).firstOrNull,
  ];
  int _index = 0;
  final _placed = <String>{};

  @override
  Widget build(BuildContext context) {
    final done = _index >= _tasks.length;
    return Scaffold(
      appBar: AppBar(title: Text(done ? 'Eingangstest' : 'Eingangstest ${_index + 1}/${_tasks.length}')),
      body: done
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${_placed.length} von ${_tasks.length} Typen sitzen schon.', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 16),
                  FilledButton(key: const ValueKey('panik-placement-done'), onPressed: () => Navigator.of(context).pop(_placed), child: const Text('Fertig')),
                ],
              ),
            )
          : PanikPaperView(
              key: ValueKey('placement-$_index'),
              card: _tasks[_index],
              info: PanikCardInfo.of(_tasks[_index])!,
              onSkip: () => setState(() => _index++),
              onComplete: ({required bool isCorrect, required AnswerSignals signals}) => setState(() {
                if (isCorrect && signals.confidence == AnswerConfidence.sure) _placed.add(PanikCardInfo.of(_tasks[_index])!.typeId);
                _index++;
              }),
            ),
    );
  }
}

/// Großer Knopf für den einen nächsten Schritt (Fach-Seite und Tagesplan).
class PanikBigButton extends StatelessWidget {
  const PanikBigButton({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.accentSolid,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
          child: Row(
            children: [
              Icon(icon, size: 40, color: c.accentInk),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: c.accentInk)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: TextStyle(fontSize: 13.5, height: 1.4, color: c.accentInk.withValues(alpha: 0.85))),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 32, color: c.accentInk),
            ],
          ),
        ),
      ),
    );
  }
}
