import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/detailed_muscles.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/backup_zip.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/detailed_muscle_breakdown.dart';
import 'package:gymmane/widgets/detailed_targets.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const _legPress = '7zdxRTl';
const _lowerTrap = 'muscle:trapezius-lower';
const _vasti = 'group:vasti';
const _medialis = 'muscle:vastus-medialis';
const _lateralis = 'muscle:vastus-lateralis';
const _unknown = 'muscle:future-fixture';

DetailedMuscleSelection _selection(
  List<String> ids, {
  Map<String, String> labels = const {},
  bool inherit = false,
}) => (targets: ids, labels: labels, inherit: inherit);

LoggedExercise _set(String exerciseId, {List<LoggedSet>? sets}) {
  final exercise = fit.exerciseById(exerciseId);
  return LoggedExercise(
    exerciseId,
    exercise?.name ?? exerciseId,
    exercise?.primary ?? 'quads',
    sets ?? [LoggedSet(8, 60)],
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
  });

  tearDown(fit.persistNow);

  test('reviewed catalogue includes the nine approved scope extensions', () {
    final source = kExercises.map((exercise) => exercise.id).toSet();
    final seeded = kDetailedDefaults.values.expand((targets) => targets).toSet();
    expect(source, hasLength(515));
    expect(kDetailedDefaults, hasLength(419));
    expect(seeded, hasLength(45));
    expect(DetailedTarget.byId, hasLength(154));
    expect(DetailedTarget.values, hasLength(154));
    expect(kDetailedDefaults.keys.every(source.contains), isTrue);
    for (final targets in kDetailedDefaults.values) {
      expect(targets.toSet(), hasLength(targets.length));
      expect(targets, isNotEmpty);
    }
    for (final id in const [
      'hBGWILP',
      'clamshell',
      'hip-airplane',
      'banded-clamshell',
      'PbzNu7c',
      'G7xoEzr',
      'bear-plank',
      'Kpajagk',
    ]) {
      expect(fit.detailedTargetsOf(id), isEmpty, reason: id);
    }
    for (final id in const [
      'QOA0FD0',
      'uWpxD4v',
      'flutter-kick',
      'lying-leg-raise',
      'l-sit-hold',
      'rNGclsi',
      'bench-leg-raise',
    ]) {
      expect(fit.detailedTargetsOf(id), ['group:hip-flexors'], reason: id);
    }
    for (final id in const ['VO2qeJg', 'hip-adduction-machine']) {
      expect(fit.detailedTargetsOf(id), ['group:hip-adductors'], reason: id);
    }
    expect(DetailedTarget.byId[_lowerTrap]?.type, DetailedTargetType.part);
    expect(seeded, isNot(contains(DetailedTarget.byId[_lowerTrap])));
    expect(DetailedTarget.tricepsBrachii.type, DetailedTargetType.wholeMuscle);
    expect(DetailedTarget.tricepsBrachiiLong.type, DetailedTargetType.head);
    expect(DetailedTarget.vasti.type, DetailedTargetType.group);
    expect(DetailedTarget.gastrocnemius.id, 'muscle:gastrocnemius');
    expect(DetailedTarget.gastrocnemius.type, DetailedTargetType.wholeMuscle);
    expect(seeded, isNot(contains(DetailedTarget.gastrocnemius)));
    for (final target in [DetailedTarget.gastrocnemiusMedial, DetailedTarget.gastrocnemiusLateral]) {
      expect(target.type, DetailedTargetType.head);
      expect(seeded, contains(target));
    }
    expect(
      fit.detailedTargetsOf(_legPress),
      unorderedEquals([_lateralis, _medialis, 'muscle:vastus-intermedius', 'muscle:gluteus-maximus']),
    );
    expect(
      fit.detailedTargetsOf('leg-extension'),
      unorderedEquals([_lateralis, _medialis, 'muscle:vastus-intermedius', 'muscle:rectus-femoris']),
    );
  });

  test('spinal column tags retain exact IDs and explicitly tagged coverage', () {
    const ids = ['muscle:iliocostalis', 'muscle:longissimus', 'muscle:spinalis'];
    for (final id in ids) {
      expect(DetailedTarget.byId[id]?.type, DetailedTargetType.column);
    }
    fit.setDetailedTargets(_legPress, _selection(ids));
    fit.sessions.add(LoggedSession(DateTime.now(), 0, [_set(_legPress)]));
    final stats = fit.detailedMuscleStats(week: false);
    expect(stats.explicitlyTagged, 1);
    expect(stats.groupClassifiedOnly, 0);
    expect(stats.exact, {for (final id in ids) id: 1});
  });

  test('label rename preserves references and deletion survives a newer stale sync archive', () {
    const id = 'custom:shared';
    const other = 'custom:keep';
    final stale = _selection([id, other], labels: {id: 'Before', other: 'Keep'});
    fit.setDetailedTargets(_legPress, stale);
    fit.setDetailedTargets('leg-extension', _selection([id]));
    fit.sessions.add(LoggedSession(DateTime.now(), 0, [_set(_legPress), _set('leg-extension')]));
    final workouts = fit.sessions.map((session) => session.toJson()).toList();
    final archive = fit.toJson();
    final before = fit.detailedMuscleStats(week: false);
    fit.renameDetailedLabel(id, '  Shared  intent  ');
    fit.setDetailedTargets(_legPress, stale);
    expect(fit.detailedLabels[id], 'Shared intent');
    expect(fit.detailedMuscleStats(week: false).exact, before.exact);
    fit.deleteDetailedLabel(id);
    fit.setDetailedTargets(_legPress, stale);
    expect(fit.detailedTargetsOf(_legPress), [other]);
    expect(fit.detailedTargetsOf('leg-extension'), isEmpty);
    expect(fit.hasDetailedOverride('leg-extension'), isTrue);
    final after = fit.toJson();
    for (final incomingNewer in [false, true]) {
      final restored = FitState();
      restored.applyBackup(mergeStates(after, archive, incomingNewer: incomingNewer));
      expect(restored.detailedLabels, {other: 'Keep'});
      expect(restored.detailedTargetsOf(_legPress), [other]);
      expect(restored.detailedTargetsOf('leg-extension'), isEmpty);
      expect(restored.hasDetailedOverride('leg-extension'), isTrue);
      expect(restored.detailedTargetsOf('EIeI8Vf'), fit.detailedTargetsOf('EIeI8Vf'));
      expect(restored.sessions.map((session) => session.toJson()).toList(), workouts);
      expect(restored.detailedMuscleStats(week: false).exact, {other: 1});
      expect(restored.isDetailedLabelDeleted(id), isTrue);
      restored.dispose();
    }
  });

  test('counts exact tags, exclusive coverage and legacy totals on reviewed defaults', () {
    final now = DateTime(2026, 12, 10, 18);
    fit.sessions.add(
      LoggedSession(now, 1800, [
        _set(_legPress),
        _set('leg-extension'),
        _set('nordic-curl'),
        _set('banded-nordic-curl-negative'),
        _set('eZyBC3j'),
        _set('bear-plank'),
        _set('goJ6ezq', sets: [LoggedSet(10, 5, kind: SetKind.warmup)]),
      ]),
    );
    final before = fit.sessions.single.toJson();
    final broad = fit.muscleSetsBetween(now, now);
    final stats = fit.detailedMuscleStats(week: true, now: now);
    expect((stats.explicitlyTagged, stats.groupClassifiedOnly, stats.unclassified), (4, 1, 1));
    expect(stats.exact, containsPair(_lateralis, 2));
    expect(stats.exact, containsPair('group:rhomboids', 1));
    expect(stats.exact, containsPair('muscle:biceps-femoris-short', 1));
    expect(stats.exact, isNot(contains(_vasti)));
    expect(stats.exact, isNot(contains('muscle:semimembranosus')));

    fit.setDetailedTargets(_legPress, _selection([]));
    expect(fit.detailedMuscleStats(week: true, now: now).unclassified, 2);
    fit.setDetailedTargets(_legPress, _selection([], inherit: true));
    expect(fit.detailedMuscleStats(week: true, now: now), isNot(same(stats)));
    expect(fit.detailedMuscleStats(week: true, now: now).exact, stats.exact);
    expect(fit.muscleSetsBetween(now, now), broad);
    expect(fit.sessions.single.toJson(), before);
  });

  test('group plus member and unknown labels resolve against current detail', () {
    final custom = fit.addCustomExercise(
      name: 'Custom',
      primary: 'quads',
      equipment: 'Barbell',
      detail: _selection([_vasti, _medialis, _medialis, _unknown]),
    );
    fit.setDetailedTargets(_legPress, _selection([_vasti]));
    fit.setDetailedTargets('leg-extension', _selection([_unknown]));
    final now = DateTime(2026, 12, 10, 18);
    fit.sessions.add(LoggedSession(now, 1000, [_set(custom), _set(_legPress), _set('leg-extension')]));
    final stats = fit.detailedMuscleStats(week: true, now: now);
    expect((stats.explicitlyTagged, stats.groupClassifiedOnly, stats.unclassified), (1, 1, 1));
    expect(stats.exact, {_vasti: 2, _medialis: 1});
    expect(fit.detailedTargetsOf(custom), contains(_unknown));
    fit.deleteCustomExercise(custom);
    expect(fit.detailedMuscleStats(week: true, now: now).exact, stats.exact);
  });

  test('uses session start day and the same upper boundary behavior as broad totals', () {
    final now = DateTime(2026, 12, 10, 18);
    fit.sessions.addAll([
      LoggedSession(DateTime(2026, 12, 7, 0, 10), 1800, [_set('goJ6ezq')]),
      LoggedSession(DateTime(2026, 12, 11, 18), 1800, [_set('goJ6ezq')]),
      LoggedSession(now, 1800, [
        _set('plank-hold', sets: [LoggedSet(0, 0, sec: 30)]),
        _set('outdoor-run'),
      ]),
    ]);
    final week = fit.detailedMuscleStats(week: true, now: now);
    expect((week.explicitlyTagged, week.groupClassifiedOnly, week.unclassified), (1, 0, 0));
    expect(week.exact, {'muscle:rectus-abdominis': 1});
    final month = fit.detailedMuscleStats(week: false, now: now);
    expect((month.explicitlyTagged, month.groupClassifiedOnly, month.unclassified), (3, 0, 0));
  });

  test('detailed periods follow the configured training day and count working sets only', () {
    dayCutoffHour = 4;
    addTearDown(() => dayCutoffHour = 0);
    final beforeCutoff = DateTime(2026, 12, 14, 2, 30);
    final afterCutoff = DateTime(2026, 12, 14, 9);
    fit.sessions.addAll([
      LoggedSession(DateTime(2026, 12, 14, 4, 10), 1200, [_set('goJ6ezq')]),
      LoggedSession(DateTime(2026, 12, 14, 5), 0, [
        _set('plank-hold', sets: [LoggedSet(0, 0, sec: 30)]),
        _set('goJ6ezq', sets: [LoggedSet(10, 5, kind: SetKind.warmup)]),
      ]),
      LoggedSession(DateTime(2026, 11, 15, 3), 0, [_set('goJ6ezq')]),
    ]);
    expect(fit.sessions.first.dayKey, DateTime(2026, 12, 13));
    expect(fit.detailedMuscleStats(week: true, now: beforeCutoff).exact, {'muscle:deltoid-lateral': 1});
    expect(fit.detailedMuscleStats(week: true, now: afterCutoff).exact, {'muscle:rectus-abdominis': 1});
    expect(fit.detailedMuscleStats(week: false, now: beforeCutoff).exact, {
      'muscle:deltoid-lateral': 2,
      'muscle:rectus-abdominis': 1,
    });
    expect(fit.detailedMuscleStats(week: false, now: afterCutoff).exact, {
      'muscle:deltoid-lateral': 1,
      'muscle:rectus-abdominis': 1,
    });
  });

  test('normalizes old exercise IDs before atomic sync and keeps label text literal', () {
    final older = <String, dynamic>{
      'detailedMuscles': {
        'assignments': [
          {
            'id': '3TZduzM',
            'targets': [_lateralis],
          },
          {
            'id': _legPress,
            'targets': [_vasti],
          },
        ],
        'labels': [
          {'id': 'custom:test', 'name': 'Old name'},
        ],
      },
    };
    final newer = <String, dynamic>{
      'detailedMuscles': {
        'assignments': [
          {'id': 'Vh0GsK4', 'inherit': true},
          {
            'id': 'Y1MsI1l',
            'targets': [_lateralis],
          },
        ],
        'labels': [
          {'id': 'custom:test', 'name': 'Y1MsI1l'},
        ],
      },
    };
    final merged = mergeStates(older, newer, incomingNewer: true);
    fit.applyBackup(merged);
    expect(fit.detailedTargetsOf('3TZduzM'), kDetailedDefaults['3TZduzM']!.map((target) => target.id));
    expect(fit.hasDetailedOverride('3TZduzM'), isFalse);
    expect(fit.detailedTargetsOf('leg-extension'), [_lateralis]);
    expect(fit.detailedTargetsOf(_legPress), [_vasti]);
    expect(fit.detailedLabels, {'custom:test': 'Y1MsI1l'});
    expect(
      (fit.toJson()['detailedMuscles']['assignments'] as List),
      contains(equals({'id': '3TZduzM', 'inherit': true})),
    );
    fit.applyBackup({
      'detailedMuscles': {
        'assignments': [
          {
            'id': 'Vh0GsK4',
            'targets': [_lateralis],
          },
          {'id': '3TZduzM', 'targets': []},
          {
            'id': 'goJ6ezq',
            'targets': [42],
          },
        ],
      },
    });
    expect(fit.detailedTargetsOf('3TZduzM'), isEmpty);
    expect(fit.detailedTargetsOf('goJ6ezq'), ['muscle:deltoid-lateral']);
  });

  test('round-trips backup and cold storage with optional state and preserves rollback', () async {
    fit.setDetailedTargets(_legPress, _selection(['custom:test', _unknown], labels: {'custom:test': '試験'}));
    fit.setDetailedTargets('goJ6ezq', _selection([]));
    final date = DateTime(2026, 12, 10, 18);
    fit.sessions.add(LoggedSession(date, 1800, [_set(_legPress), _set('goJ6ezq')]));
    final sessions = fit.sessions.map((s) => s.toJson()).toList();
    final broad = fit.muscleSetsBetween(date, date);
    final first = fit.toJson()['detailedMuscles'];
    final json = fit.exportJson();
    final zip = await buildBackupZip();
    fit.persistNow();
    final reader = FitState();
    reader.loadFromStore();
    expect(reader.toJson()['detailedMuscles'], first);
    reader.dispose();
    fit.resetAllData();
    expect(fit.toJson(), isNot(contains('detailedMuscles')));
    expect(await restoreBackupZip(zip), isTrue);
    expect(fit.toJson()['detailedMuscles'], first);
    expect(
      fit.tryApplyBackup({
        'sessions': ['invalid'],
      }),
      isFalse,
    );
    expect(fit.toJson()['detailedMuscles'], first);
    fit.resetAllData();
    expect(fit.importJson(json), isTrue);
    expect(fit.toJson()['detailedMuscles'], first);
    expect(fit.sessions.map((s) => s.toJson()), sessions);
    expect(fit.muscleSetsBetween(date, date), broad);
    fit.applyBackup({'sessions': sessions});
    expect(fit.sessions.map((s) => s.toJson()), sessions);
    expect(fit.muscleSetsBetween(date, date), broad);
    expect(fit.toJson(), isNot(contains('detailedMuscles')));
    expect(fit.detailedTargetsOf('goJ6ezq'), ['muscle:deltoid-lateral']);
  });

  test('tracked folder ZIP merges keep deleted labels out and retain newer unrelated edits', () async {
    const deleted = 'custom:removed';
    const kept = 'custom:kept';
    fit.setDetailedTargets(_legPress, _selection([deleted], labels: {deleted: 'Remove', kept: 'Keep'}));
    fit.sessions.add(LoggedSession(DateTime(2026, 12, 10, 18), 0, [_set(_legPress)]));
    final shared = localSyncState();
    final phone = SyncLedger()..observe(shared, 1000);
    final tablet = SyncLedger()..observe(shared, 1000);
    fit.deleteDetailedLabel(deleted);
    final local = localSyncState();
    phone.observe(local, 2000);
    tablet.observe(local, 2100);

    fit.applyBackup(shared);
    fit.renameDetailedLabel(deleted, 'Stale rename');
    fit.renameDetailedLabel(kept, 'Newer name');
    fit.setDetailedTargets('leg-extension', _selection([deleted, kept]));
    tablet.observe(localSyncState(), 3000);
    final deletionRecord = syncRecords(local).keys.singleWhere((key) => key.contains('.deletedLabels'));
    expect(tablet.gone[deletionRecord], 3000);
    final zip = await buildBackupZip(ledger: tablet.exportJson());

    fit.applyBackup(local);
    expect(await mergeBackupZip(zip, incomingNewer: true, ledger: phone), isTrue);
    expect(fit.detailedLabels, {kept: 'Newer name'});
    expect(fit.isDetailedLabelDeleted(deleted), isTrue);
    expect(fit.hasDetailedOverride(_legPress), isTrue);
    expect(fit.detailedTargetsOf(_legPress), isEmpty);
    expect(fit.detailedTargetsOf('leg-extension'), [kept]);
    expect(localSyncState()['sessions'], shared['sessions']);
    expect(await mergeBackupZip(zip, incomingNewer: true, ledger: phone), isFalse);
  });

  Widget host(Future<void> Function(BuildContext) open, {ThemeData? theme, List<Widget> extra = const []}) =>
      MaterialApp(
        key: theme == null ? null : ValueKey(theme),
        theme: theme ?? AppTheme.dark,
        home: Scaffold(
          body: Builder(
            builder: (context) => SingleChildScrollView(
              child: Column(children: [
                TextButton(onPressed: () => open(context), child: const Text('Open')),
                ...extra,
              ]),
            ),
          ),
        ),
      );

  Future<void> tapOpen(WidgetTester tester) async {
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  Future<void> search(WidgetTester tester, String query) async {
    await tester.enterText(find.byType(TextField).first, query);
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester) async {
    Navigator.of(tester.element(find.byType(SheetTitle).last)).pop();
    await tester.pumpAndSettle();
  }

  Future<void> tapChip(WidgetTester tester, String id) async {
    final chip = find.byKey(ValueKey(id));
    await Scrollable.ensureVisible(tester.element(chip), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(chip);
    await tester.pumpAndSettle();
  }

  bool picked(WidgetTester tester, String id) =>
      tester.widget<Semantics>(find.byKey(ValueKey(id)).first).properties.selected ?? false;

  Future<void> answer(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).last, text);
    await tester.tap(find.text(titleCase(t.save)).last);
    await tester.pumpAndSettle();
  }

  Future<void> done(WidgetTester tester) async {
    await tester.tap(find.text(titleCase(t.done)));
    await tester.pumpAndSettle();
  }

  testWidgets('picker stages a niche target and custom label with clear, close and reset', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    DetailedMuscleSelection? selection;
    await tester.pumpWidget(host((context) async {
      selection = await showDetailedTargets(context, targets: [_lateralis], defaults: [_lateralis]);
    }));

    await tapOpen(tester);
    await tester.tap(find.text(t.detailClear));
    await tester.pump();
    await close(tester);
    expect(selection, isNull);
    await tapOpen(tester);
    await search(tester, 'lower trapezius');
    await tapChip(tester, _lowerTrap);
    await search(tester, 'My label');
    await tester.tap(find.text(t.detailCreateNamed('My label')));
    await tester.pumpAndSettle();
    await answer(tester, '  My  label ');
    await done(tester);
    expect(selection?.targets, containsAll([_lateralis, _lowerTrap]));
    expect(selection?.labels.values, ['My label']);
    expect(fit.detailedLabels, isEmpty);
    await tapOpen(tester);
    final saved = selection;
    expect(find.text(t.detailReset), findsNothing);
    await tester.tap(find.text(t.detailClear));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.detailReset));
    await tester.pumpAndSettle();
    expect(find.text(t.detailReset), findsNothing);
    expect(selection, saved);
    await close(tester);
    expect(selection, isNull);
    await tapOpen(tester);
    await tester.tap(find.text(t.detailClear));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.detailReset));
    await tester.pumpAndSettle();
    await done(tester);
    expect(selection?.inherit, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('picking inside a region never moves the list under the finger', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(host((context) => showDetailedTargets(context, targets: [_lateralis])));
    await tapOpen(tester);
    await tester.tap(find.text(DetailedRegion.chest.label));
    await tester.pumpAndSettle();
    final chip = find.byKey(ValueKey(DetailedTarget.pectoralisMinor.id));
    await Scrollable.ensureVisible(tester.element(chip), alignment: 0.4);
    await tester.pumpAndSettle();
    final before = tester.getTopLeft(chip);
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(picked(tester, DetailedTarget.pectoralisMinor.id), isTrue);
    expect(tester.getTopLeft(chip), before);
    final summary = find.byKey(const ValueKey(_lateralis)).first;
    await Scrollable.ensureVisible(tester.element(summary), alignment: 0.4);
    await tester.pumpAndSettle();
    final at = tester.getTopLeft(chip);
    await tester.tap(summary);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(chip), at);
    expect(find.byKey(const ValueKey(_lateralis)), findsOneWidget);
    expect(find.text('${t.detailSelected.toUpperCase()} · 1'), findsOneWidget);
  });

  testWidgets('search-only Done keeps inherited and explicit assignments intact across merge', (tester) async {
    const seeded = 'goJ6ezq';
    const unassigned = 'bear-plank';
    final old = {
      'detailedMuscles': {
        'assignments': [
          {
            'id': seeded,
            'targets': [_lowerTrap],
          },
          {
            'id': unassigned,
            'targets': [_medialis],
          },
        ],
      },
    };
    var id = seeded;
    Future<void> openSearchAndDone() async {
      await tapOpen(tester);
      await search(tester, 'lower trapezius');
      await done(tester);
    }

    await tester.pumpWidget(host((context) async {
      final edit = await showDetailedTargets(context, targets: fit.detailedTargetsOf(id));
      if (edit != null) fit.setDetailedTargets(id, edit);
    }));

    await openSearchAndDone();
    id = unassigned;
    await openSearchAndDone();
    expect(fit.toJson(), isNot(contains('detailedMuscles')));
    final merged = mergeStates(old, fit.toJson(), incomingNewer: true);
    expect(merged['detailedMuscles'], old['detailedMuscles']);

    id = seeded;
    for (final existing in [
      _selection([], inherit: true),
      _selection([_lowerTrap]),
    ]) {
      fit.setDetailedTargets(id, existing);
      final before = fit.toJson()['detailedMuscles'];
      await openSearchAndDone();
      expect(fit.toJson()['detailedMuscles'], before);
    }

    fit.applyBackup({});
    await tapOpen(tester);
    await search(tester, 'lateral deltoid');
    const lateral = 'muscle:deltoid-lateral';
    expect(picked(tester, lateral), isTrue);
    await search(tester, '');
    expect(picked(tester, lateral), isTrue);
    await tapChip(tester, lateral);
    await search(tester, 'lateral deltoid');
    expect(picked(tester, lateral), isFalse);
    await tapChip(tester, lateral);
    await done(tester);
    expect(fit.hasDetailedOverride(seeded), isTrue);
    expect(fit.detailedTargetsOf(seeded), [lateral]);
  });

  testWidgets('a custom label named like a muscle picks that muscle instead of a copy', (tester) async {
    DetailedMuscleSelection? result;
    await tester.pumpWidget(host((context) async => result = await showDetailedTargets(context, targets: const [])));
    await tapOpen(tester);
    await tapChip(tester, 'detail:add');
    await answer(tester, 'lateral  deltoid');
    expect(picked(tester, 'muscle:deltoid-lateral'), isTrue);
    await tapChip(tester, 'detail:add');
    await answer(tester, 'New grip');
    await done(tester);
    expect(result!.labels.values, ['New grip']);
    expect(result!.targets, ['muscle:deltoid-lateral', ...result!.labels.keys]);
  });

  testWidgets('same-name labels stay separate in the picker and exact counts', (tester) async {
    const first = 'custom:a-grip';
    const second = 'custom:b-grip';
    final imported = mergeStates(
      {
        'detailedMuscles': {
          'assignments': [
            {
              'id': _legPress,
              'targets': [first],
            },
          ],
          'labels': [
            {'id': first, 'name': 'Grip'},
          ],
        },
      },
      {
        'detailedMuscles': {
          'assignments': [
            {
              'id': 'leg-extension',
              'targets': [second],
            },
          ],
          'labels': [
            {'id': second, 'name': 'Grip'},
            {'id': 'custom:c-grip', 'name': 'Grip (1)'},
          ],
        },
      },
      incomingNewer: true,
    );
    fit.applyBackup(imported);
    fit.sessions.add(
      LoggedSession(DateTime.now(), 0, [
        _set(_legPress),
        _set('leg-extension', sets: [LoggedSet(8, 20), LoggedSet(9, 20)]),
      ]),
    );
    expect(fit.detailedMuscleStats(week: true).exact, {first: 1, second: 2});
    await tester.pumpWidget(host(
      (context) => showDetailedTargets(context, targets: [first]),
      extra: const [DetailedMuscleBreakdown(week: true)],
    ));
    await tapOpen(tester);
    await search(tester, 'Grip');
    for (final (id, caption, value) in [(first, 'Grip (2)', true), (second, 'Grip (3)', false)]) {
      final chip = find.byKey(ValueKey(id));
      expect(find.descendant(of: chip, matching: find.text(caption)), findsOneWidget);
      expect(picked(tester, id), value);
    }
    await close(tester);
    await tester.tap(find.text(t.detailSets));
    await tester.pumpAndSettle();
    for (final (name, count) in [('Grip (2)', '1'), ('Grip (3)', '2')]) {
      final row = find.ancestor(of: find.text(name), matching: find.byType(Row)).first;
      expect(find.descendant(of: row, matching: find.text(count)), findsOneWidget);
    }
    expect(fit.detailedLabels, {first: 'Grip', second: 'Grip', 'custom:c-grip': 'Grip (1)'});
  });

  testWidgets('picker finds common aliases and manages a stock-name collision by ID', (tester) async {
    const custom = 'custom:collision';
    fit.setDetailedTargets(_legPress, _selection([custom], labels: {custom: 'Pectoralis major'}));
    fit.setDetailedTargets('leg-extension', _selection([custom, _medialis]));
    await tester.pumpWidget(host((context) => showDetailedTargets(context, targets: fit.detailedTargetsOf(_legPress))));
    await tapOpen(tester);

    for (final (query, target) in [
      ('pecs', DetailedTarget.pectoralisMajor),
      ('SIDE DELTS', DetailedTarget.deltoidLateral),
      ('upper traps', DetailedTarget.trapeziusUpper),
      ('peroneus', DetailedTarget.fibularisLongus),
      ('gastroc', DetailedTarget.gastrocnemius),
    ]) {
      await search(tester, query);
      expect(find.byKey(ValueKey(target.id)), findsOneWidget, reason: query);
    }
    await search(tester, 'pectoralis major');
    expect(find.text('Pectoralis major'), findsOneWidget);
    expect(find.text('Pectoralis major (yours)'), findsOneWidget);
    final chip = find.byKey(const ValueKey(custom));
    await tester.longPress(chip);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.renameLabel));
    await tester.pumpAndSettle();
    await answer(tester, 'Lateral deltoid');
    expect(fit.detailedLabels[custom], 'Pectoralis major');
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await tester.longPress(chip);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.renameLabel));
    await tester.pumpAndSettle();
    await answer(tester, 'Personal pec focus');
    expect(fit.detailedLabels[custom], 'Personal pec focus');
    expect(fit.detailedTargetsOf('leg-extension'), [custom, _medialis]);
    await search(tester, '');
    await tester.longPress(chip);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.delete));
    await tester.pumpAndSettle();
    expect(find.text(t.detailDeleteLabel), findsOneWidget);
    await tester.tap(find.text(t.delete).last);
    await tester.pumpAndSettle();
    expect(fit.detailedTargetsOf(_legPress), isEmpty);
    expect(fit.detailedTargetsOf('leg-extension'), [_medialis]);
    expect(find.text('Personal pec focus'), findsNothing);
  });

  testWidgets('custom label actions use the app sheet and danger styling in each theme', (tester) async {
    const id = 'custom:theme-check';
    fit.setDetailedTargets(_legPress, _selection([id], labels: {id: 'Theme check'}));
    for (final theme in [AppTheme.light, AppTheme.dark, AppTheme.amoled]) {
      await tester.pumpWidget(host((context) => showDetailedTargets(context, targets: [id]), theme: theme));
      await tapOpen(tester);
      await tester.longPress(find.byKey(const ValueKey(id)));
      await tester.pumpAndSettle();
      final sheet = find.byType(AppSheet);
      final group = find.descendant(of: sheet, matching: find.byType(OptionGroup));
      final colors = theme.extension<GymColors>()!;
      expect(tester.widget<OptionGroup>(group).items.map((item) => item.label), [t.renameLabel, t.delete]);
      expect(tester.widget<Text>(find.text(t.renameLabel)).style!.color, colors.text);
      expect(tester.widget<Text>(find.text(t.delete)).style!.color, colors.danger);
      await tester.tap(find.text(t.delete));
      await tester.pumpAndSettle();
      final dialog = find.byType(AlertDialog);
      expect(tester.widget<AlertDialog>(dialog).backgroundColor, colors.bgRaised);
      expect(
        tester.widget<Text>(find.descendant(of: dialog, matching: find.text(t.delete))).style!.color,
        colors.danger,
      );
      await tester.tap(find.descendant(of: dialog, matching: find.text(t.cancel)));
      await tester.pumpAndSettle();
      expect(fit.detailedTargetsOf(_legPress), [id]);
      await close(tester);
    }
  });

  testWidgets('Progress explains overlap before any anatomical, group or custom rows', (tester) async {
    fit.setDetailedTargets(_legPress, _selection([_vasti, _medialis]));
    fit.sessions.add(LoggedSession(DateTime.now(), 0, [_set(_legPress)]));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: DetailedMuscleBreakdown(week: false)),
      ),
    );
    await tester.tap(find.text(t.detailSets));
    await tester.pumpAndSettle();
    final note = tester.getTopLeft(find.text(t.detailExplain)).dy;
    expect(note, lessThan(tester.getTopLeft(find.text(t.detailAnatomy.toUpperCase())).dy));
    expect(note, lessThan(tester.getTopLeft(find.text(t.detailGroups.toUpperCase())).dy));
  });

  testWidgets('Progress sheet shows the empty state, group counts and untrained targets', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: SingleChildScrollView(child: DetailedMuscleBreakdown(week: true))),
      ),
    );
    Future<void> openSheet() async {
      await tester.tap(find.text(t.detailSets).first);
      await tester.pumpAndSettle();
    }

    expect(find.text(t.detailNoSets), findsOneWidget);
    await openSheet();
    expect(find.text(t.detailNoSets), findsNWidgets(2));
    await close(tester);
    fit.sessions.add(LoggedSession(DateTime.now(), 0, [_set('banded-nordic-curl-negative')]));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: SingleChildScrollView(child: DetailedMuscleBreakdown(week: true))),
      ),
    );
    await openSheet();
    expect(find.text(t.detailGroups.toUpperCase()), findsOneWidget);
    expect(find.text(t.detailTargetKneeFlexingHamstrings), findsOneWidget);
    expect(find.text(t.detailTargetVastusLateralis), findsNothing);
    final toggle = find.text(t.detailShowZero);
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text(t.detailTargetVastusLateralis), findsOneWidget);
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text(t.detailTargetVastusLateralis), findsNothing);
  });
}
