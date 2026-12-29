import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/screens/routine_edit_screen.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.setUnits('kg');
  });

  void startChestSession() {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    for (final id in fit.sessionPicks.toList().skip(1)) {
      fit.togglePick(id);
    }
    fit.startSession();
  }

  test('a warm-up set stays out of the volume and the set count', () {
    startChestSession();
    fit.addSet(0);

    fit.setSetKind(0, 0, SetKind.warmup);
    fit.setSessionReps(0, 0, 10);
    fit.setSessionWeight(0, 0, 20);
    fit.toggleSet(0, 0);

    fit.setSessionReps(0, 1, 5);
    fit.setSessionWeight(0, 1, 100);
    fit.toggleSet(0, 1);

    fit.finishSession();

    expect(fit.session!.summarySets, 1, reason: 'solo cuenta la efectiva');
    expect(fit.session!.summaryVolume, 500);

    final logged = fit.sessions.single.exercises.single;
    expect(logged.sets, hasLength(2), reason: 'el calentamiento se guarda igual');
    expect(logged.workingSets, hasLength(1));
    expect(logged.volume, closeTo(500, 0.01));
    expect(logged.topWeight, 100, reason: 'el calentamiento no marca récord');
    expect(fit.sessions.single.setCount, 1);
  });

  test('an exercise that is only warm-up does not blow up the records', () {
    startChestSession();
    fit.setSetKind(0, 0, SetKind.warmup);
    fit.setSessionReps(0, 0, 10);
    fit.setSessionWeight(0, 0, 20);
    fit.toggleSet(0, 0);
    fit.finishSession();

    final logged = fit.sessions.single.exercises.single;
    expect(logged.topWeight, 0);
    expect(logged.bestOneRm, 0);
    expect(logged.volume, 0);
  });

  test('drop and failure sets still count as work', () {
    startChestSession();
    fit.setSetKind(0, 0, SetKind.failure);
    fit.setSessionReps(0, 0, 8);
    fit.setSessionWeight(0, 0, 60);
    fit.toggleSet(0, 0);
    fit.finishSession();

    expect(fit.session!.summarySets, 1);
    expect(fit.sessions.single.exercises.single.volume, closeTo(480, 0.01));
  });

  test('the kind survives a save and a reload of the live session', () {
    startChestSession();
    fit.setSetKind(0, 0, SetKind.drop);
    fit.persistNow();

    fit.session = null;
    fit.loadFromStore();
    expect(fit.session!.exercises.first.sets.first.kind, SetKind.drop);
  });

  test('a new set copies the kind of the one above it', () {
    startChestSession();
    final last = fit.session!.exercises.first.sets.length - 1;
    fit.setSetKind(0, last, SetKind.warmup);
    fit.addSet(0);
    expect(fit.session!.exercises.first.sets.last.kind, SetKind.warmup);
  });

  test('an old backup with no kind reads as a working set', () {
    final set = LoggedSet.fromJson({'r': 8, 'w': 60.0});
    expect(set.kind, SetKind.normal);
    expect(set.counts, true);
  });

  group('automatic warm-up', () {
    test('it lays three ramp sets before the working ones', () {
      startChestSession();
      fit.setSessionWeight(0, 0, 100);
      final before = fit.session!.exercises.first.sets.length;

      fit.addWarmupSets(0);
      final sets = fit.session!.exercises.first.sets;

      expect(sets, hasLength(before + 3));
      expect(sets.take(3).every((s) => s.kind == SetKind.warmup), true);
      expect(sets.take(3).map((s) => s.weight), [40, 60, 80]);
      expect(sets.take(3).map((s) => s.reps), [10, 5, 3]);
      expect(sets[3].kind, SetKind.normal);
    });

    test('it will not stack a second ramp on top', () {
      startChestSession();
      fit.setSessionWeight(0, 0, 100);
      fit.addWarmupSets(0);
      final after = fit.session!.exercises.first.sets.length;
      fit.addWarmupSets(0);
      expect(fit.session!.exercises.first.sets, hasLength(after));
    });

    test('with no weight on the bar the warm-up is one set at half the reps', () {
      startChestSession();
      final sets = fit.session!.exercises.first.sets;
      for (var i = 0; i < sets.length; i++) {
        fit.setSessionWeight(0, i, 0);
      }
      final reps = sets.map((s) => s.reps).reduce((a, b) => a > b ? a : b);
      fit.addWarmupSets(0);
      expect(sets.first.kind, SetKind.warmup);
      expect(sets.first.weight, 0);
      expect(sets.first.reps, (reps / 2).ceil());
      expect(sets.where((s) => s.kind == SetKind.warmup), hasLength(1));
    });

    test('the ramp rounds to the plates you actually have', () {
      startChestSession();
      fit.setUnits('kg');
      fit.setSessionWeight(0, 0, 62.5);
      fit.addWarmupSets(0);
      expect(fit.session!.exercises.first.sets.first.weight, 25);
    });
  });

  group('plates per side', () {
    test('a barbell weight is broken down, in kilos and in pounds', () {
      fit.setUnits('kg');
      expect(fit.plateHint('Barbell', 100), '25 · 15');
      expect(fit.plateHint('Barbell', 20), isNull, reason: 'la barra sola no lleva discos');
      expect(fit.plateHint('Dumbbell', 100), isNull);

      fit.setUnits('lb');
      expect(fit.plateHint('Barbell', 100), isNotNull);
      fit.setUnits('kg');
    });

    test('an odd weight is broken down as far as the plates allow', () {
      fit.setUnits('kg');
      expect(fit.plateHint('Barbell', 62.5), '20 · 1.25');
    });
  });

  group('rest per exercise', () {
    test('falls back to the global rest until you change it', () {
      fit.setRestSeconds(90);
      expect(fit.restFor('anything'), 90);
      expect(fit.hasCustomRest('anything'), false);

      fit.setExerciseRest('anything', 180);
      expect(fit.restFor('anything'), 180);
      expect(fit.hasCustomRest('anything'), true);
      expect(fit.restFor('another'), 90);
    });

    test('it is clamped to something sane and can be handed back', () {
      fit.setExerciseRest('x', 5);
      expect(fit.restFor('x'), 15);
      fit.setExerciseRest('x', 9000);
      expect(fit.restFor('x'), 600);

      fit.setExerciseRest('x', null);
      expect(fit.hasCustomRest('x'), false);
    });

    test('it survives a save and a reload', () {
      fit.setExerciseRest('bench', 150);
      fit.persistNow();

      fit.exerciseRest.clear();
      fit.loadFromStore();
      expect(fit.restFor('bench'), 150);
    });

    test('the session rest timer uses the exercise value', () {
      startChestSession();
      final id = fit.session!.exercises.first.id;
      fit.setRestSeconds(60);
      fit.setExerciseRest(id, 210);

      fit.startRest();
      expect(fit.session!.restRemaining, 210);
      fit.skipRest();
    });
  });

  test('a set note is saved with the workout and comes back next time', () {
    startChestSession();
    final id = fit.session!.exercises.first.id;
    fit.setSessionReps(0, 0, 8);
    fit.setSessionWeight(0, 0, 60);
    fit.setSetNote(0, 0, 'Grip slipped');
    fit.toggleSet(0, 0);
    fit.finishSession();

    final logged = fit.sessions.single.exercises.single;
    expect(logged.sets.first.note, 'Grip slipped');
    expect(fit.lastSetNotes(id), [(1, 'Grip slipped')]);
    expect(fit.lastSetsFor(id).first.note, 'Grip slipped');
  });

  test('a blank note is not kept and a long one is cut', () {
    startChestSession();
    fit.setSetNote(0, 0, '   ');
    fit.toggleSet(0, 0);
    fit.setSetNote(0, 0, 'x' * 400);
    expect(fit.session!.exercises.first.sets.first.note.length, 280);
    fit.setSetNote(0, 0, '  ');
    fit.finishSession();
    expect(fit.sessions.single.exercises.single.sets.first.note, isEmpty);
  });

  test('the note of a set survives saving and loading', () {
    final set = LoggedSet(8, 60, note: 'agarre cerrado');
    expect(LoggedSet.fromJson(set.toJson()).note, 'agarre cerrado');
    expect(LoggedSet.fromJson(LoggedSet(8, 60).toJson()).note, isEmpty);
  });

  group('lo de la última vez', () {
    final id = fit.matchExerciseByName('Barbell Bench Press')!.id;

    LoggedExercise logged(List<LoggedSet> sets) => LoggedExercise(id, 'Bench', 'chest', sets);

    void before(List<LoggedExercise> exercises) =>
        fit.sessions.add(LoggedSession(DateTime.now().subtract(const Duration(days: 2)), 1800, exercises));

    void start(List<List<SessionSet>> blocks) =>
        fit.session = WorkoutSession()..exercises = [for (final b in blocks) SessionExercise(id, 'Bench', 'chest', b)];

    tearDown(() => fit.session = null);

    test('el segundo bloque copia el segundo bloque', () {
      before([
        logged([LoggedSet(5, 100)]),
        logged([LoggedSet(12, 60)]),
      ]);
      start([
        [SessionSet(1, 1, false)],
        [SessionSet(1, 1, false)],
      ]);
      fit.copyPreviousSet(1, 0);
      expect(fit.session!.exercises[1].sets.first.weight, 60);
    });

    test('con otro número de calentamientos la serie de trabajo mira a la de trabajo', () {
      before([
        logged([LoggedSet(10, 40, kind: SetKind.warmup), LoggedSet(5, 100), LoggedSet(4, 102.5)]),
      ]);
      start([
        [SessionSet(5, 100, false), SessionSet(5, 100, false), SessionSet(5, 100, false)],
      ]);
      expect([for (var i = 0; i < 3; i++) fit.previousFor(0, i)?.weight], [100, 102.5, null]);
    });
  });

  testWidgets('las series de la rutina se ordenan manteniendo el número #623', (tester) async {
    setAppLanguage('es');
    fit.onboarded = true;
    final id = fit.createRoutine('Orden');
    const bench = 'EIeI8Vf';
    fit.toggleRoutineExercise(id, bench);
    fit.setPlannedSets(id, bench, const [
      PlannedSet(reps: 12, kind: SetKind.warmup),
      PlannedSet(reps: 8),
      PlannedSet(reps: 5),
    ]);
    fit.openRoutine(id);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    Future<void> settle() async {
      for (var i = 0; i < 16; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: ListenableBuilder(listenable: fit, builder: (_, _) => const Scaffold(body: RoutineEditScreen())),
    ));
    await settle();
    await tester.tap(find.byIcon(PhosphorIconsRegular.slidersHorizontal).first);
    await settle();
    final handles = find.byType(HoldHandle);
    expect(handles, findsNWidgets(3));
    final hold = await tester.startGesture(tester.getCenter(handles.at(0)));
    await tester.pump(const Duration(milliseconds: 700));
    final gap = tester.getCenter(handles.at(1)).dy - tester.getCenter(handles.at(0)).dy;
    for (var i = 0; i < 12; i++) {
      await hold.moveBy(Offset(0, gap * 1.4 / 12));
      await tester.pump(const Duration(milliseconds: 30));
    }
    await hold.up();
    await settle();
    expect(fit.plannedSets(fit.routineById(id)!, bench).map((p) => p.reps), [8, 12, 5]);
    fit.persistNow();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
