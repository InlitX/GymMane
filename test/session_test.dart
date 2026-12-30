import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/session_screen.dart';
import 'package:gymmane/services/voice_coach.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/rolling_text.dart';

void _reset() {
  fit.saveAndExit();
  fit.sessions.clear();
  fit.favorites.clear();
}

void main() {
  setUp(_reset);
  tearDown(_reset);

  strengthTests();

  group('voice', () {
    late List<String> heard;
    setUp(() {
      setAppLanguage('en');
      heard = VoiceCoach.heard = [];
      fit.voiceCoach = true;
    });
    tearDown(() {
      VoiceCoach.heard = null;
      fit.voiceCoach = false;
      fit.restSeconds = 90;
      fit.startCountdown = true;
    });

    String bench() => fit.matchExerciseByName('Barbell Bench Press')!.id;

    Routine routine() {
      final id = fit.createRoutine('Voice');
      fit.toggleRoutineExercise(id, bench());
      fit.toggleRoutineExercise(id, fit.matchExerciseByName('Barbell Squat')!.id);
      return fit.routines.firstWhere((r) => r.id == id);
    }

    test('says the first set when the countdown ends', () {
      fit.startRoutine(routine());
      expect(heard, isEmpty, reason: 'nothing over the countdown');
      fit.endCountdown();
      expect(heard.single, startsWith(t.voiceNext(t.catalogName(bench(), 'Barbell Bench Press'), '').split(',').first));
    });

    test('#584 speaks its own language while the app stays in English', () {
      fit.setVoiceLang('es');
      addTearDown(() => fit.setVoiceLang(null));
      fit.startCountdown = false;
      fit.startRoutine(routine());
      expect(heard.single, startsWith('Siguiente: Press de banca'));
      expect(t.trainAgain, 'Train again', reason: 'the app keeps its language');
      fit.setVoiceLang('en');
      expect(fit.voiceLang, isNull, reason: 'the same as the app is not stored apart');
      final saved = fit.toJson();
      fit.setVoiceLang('es');
      expect(fit.toJson()['voiceLang'], 'es');
      expect(saved.containsKey('voiceLang'), isFalse);
    });

    test('says the first set right away without a countdown', () {
      fit.startCountdown = false;
      fit.startRoutine(routine());
      expect(heard, hasLength(1));
    });

    test('without rest it still says the next set', () {
      fit.restSeconds = 0;
      fit.startRoutine(routine());
      fit.endCountdown();
      heard.clear();
      fit.toggleSet(0, 0);
      expect(fit.session!.restEndsAt, isNull);
      expect(heard.single, contains(t.catalogName(bench(), 'Barbell Bench Press')));
    });

    test('with rest it says the rest and the next set once', () {
      fit.startRoutine(routine());
      fit.endCountdown();
      heard.clear();
      fit.toggleSet(0, 0);
      expect(heard, hasLength(1));
      expect(heard.single, startsWith(t.voiceRest(fit.voiceDuration(fit.restSeconds))));
    });

    test('the last set of the workout says nothing', () {
      fit.startCountdown = false;
      final id = fit.createRoutine('One');
      fit.toggleRoutineExercise(id, bench());
      fit.setRoutineSetCount(id, bench(), 1);
      fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
      heard.clear();
      fit.toggleSet(0, 0);
      expect(fit.session!.restEndsAt, isNotNull, reason: 'the rest timer still runs');
      expect(heard, isEmpty);
      expect(fit.voiceNext(), isNull, reason: 'the 3-2-1 and the go check this too');
    });

    Routine chained(Map<String, int> sets, {int links = 1}) {
      final id = fit.createRoutine('Chain');
      for (final e in sets.entries) {
        fit.toggleRoutineExercise(id, e.key);
        fit.setRoutineSetCount(id, e.key, e.value);
      }
      for (final ex in sets.keys.take(links)) {
        fit.toggleChain(id, ex);
      }
      return fit.routines.firstWhere((r) => r.id == id);
    }

    String called(int exIdx) {
      final ex = fit.session!.exercises[exIdx];
      return t.catalogName(ex.id, ex.name);
    }

    String squat() => fit.matchExerciseByName('Barbell Squat')!.id;
    String third() => fit.allExercises.firstWhere((e) => e.id != bench() && e.id != squat()).id;

    for (final rest in [90, 0]) {
      test('#620 closing a round says the first of the chain, rest $rest', () {
        fit.restSeconds = rest;
        fit.startCountdown = false;
        fit.startRoutine(chained({bench(): 2, squat(): 1, third(): 1}));
        fit.toggleSet(0, 0);
        heard.clear();
        fit.toggleSet(1, 0);
        expect(fit.session!.currentIndex, 0);
        expect(heard.single, contains(called(0)));
        expect(heard.single, isNot(contains(called(2))));
      });
    }

    test('#620 a routine that is one chain says where the next round starts', () {
      fit.startCountdown = false;
      fit.startRoutine(chained({bench(): 2, third(): 1, squat(): 2}, links: 2));
      fit.toggleSet(0, 0);
      fit.toggleSet(1, 0);
      heard.clear();
      fit.toggleSet(2, 0);
      expect(fit.session!.currentIndex, 0);
      expect(heard.single, contains(called(0)));
    });

    test('#620 a jump set says the next link, not the same exercise again', () {
      fit.startCountdown = false;
      final r = chained({bench(): 2, squat(): 2});
      fit.toggleJump(r.id, bench());
      fit.startRoutine(r);
      heard.clear();
      fit.toggleSet(0, 0);
      expect(fit.session!.currentIndex, 1);
      expect(heard.single, contains(called(1)));
    });

    test('#620 the rest keeps the length of the exercise just done', () {
      fit.startCountdown = false;
      fit.startRoutine(chained({bench(): 2, squat(): 1, third(): 1}));
      fit.setExerciseRest(squat(), 45);
      addTearDown(() => fit.setExerciseRest(squat(), null));
      fit.toggleSet(0, 0);
      fit.toggleSet(1, 0);
      expect(fit.restTotal, 45);
    });

    test('#620 skipping an exercise says the next one', () {
      fit.startCountdown = false;
      fit.startRoutine(routine());
      heard.clear();
      fit.nextExercise();
      expect(heard.single, contains(called(1)));
    });

    test('#620 skipping stays quiet over the countdown', () {
      fit.startRoutine(routine());
      fit.nextExercise();
      expect(heard, isEmpty);
      fit.endCountdown();
      expect(heard.single, contains(called(1)));
    });

    test('#620 moving onto a finished exercise says nothing', () {
      fit.startCountdown = false;
      fit.startRoutine(chained({bench(): 1, squat(): 1, third(): 1}, links: 0));
      fit.session!.exercises[1].sets.single.done = true;
      heard.clear();
      fit.nextExercise();
      expect(fit.session!.currentIndex, 1);
      expect(heard, isEmpty);
    });

    test('logging a past day stays quiet', () {
      fit.startRoutine(routine(), on: DateTime.now().subtract(const Duration(days: 2)));
      fit.endCountdown();
      fit.toggleSet(0, 0);
      expect(heard, isEmpty);
    });
  });

  group('#621 skipping', () {
    setUp(() => fit.startCountdown = false);
    tearDown(() => fit.startCountdown = true);

    void start(int n, {DateTime? on}) {
      final id = fit.createRoutine('Skip');
      for (final ex in fit.allExercises.take(n)) {
        fit.toggleRoutineExercise(id, ex.id);
        fit.setRoutineSetCount(id, ex.id, 1);
      }
      fit.startRoutine(fit.routines.firstWhere((r) => r.id == id), on: on);
    }

    void tick(int i) => fit.session!.exercises[i].sets.single.done = true;

    test('the second skip of the only one left ends the workout', () {
      start(4);
      tick(0);
      fit.session!.currentIndex = 1;
      fit.nextExercise();
      expect(fit.session!.currentIndex, 2);
      tick(2);
      tick(3);
      fit.session!.currentIndex = 3;
      fit.goNextPending();
      expect(fit.session!.currentIndex, 1, reason: 'it offers the skipped one again');
      expect(fit.session!.complete, isFalse);

      fit.nextExercise();
      expect(fit.session!.complete, isTrue);
      expect(fit.sessions.single.exercises, hasLength(3), reason: 'the skipped one is not logged');
    });

    test('two skipped ones are each offered once more', () {
      start(5);
      tick(0);
      fit.session!.currentIndex = 1;
      fit.nextExercise();
      tick(2);
      fit.session!.currentIndex = 3;
      fit.nextExercise();
      tick(4);
      fit.goNextPending();
      expect(fit.session!.currentIndex, 1);
      fit.nextExercise();
      expect(fit.session!.currentIndex, 3, reason: 'straight to the other one, not through the finished ones');
      expect(fit.session!.complete, isFalse);
      fit.nextExercise();
      expect(fit.session!.complete, isTrue);
    });

    test('a first skip never ends it, even with the rest done', () {
      start(3);
      tick(1);
      tick(2);
      fit.session!.currentIndex = 0;
      fit.nextExercise();
      expect(fit.session!.complete, isFalse);
      expect(fit.session!.currentIndex, 1);
    });

    test('looking around without doing anything never ends it', () {
      start(3);
      for (var i = 0; i < 4; i++) {
        fit.nextExercise();
        fit.nextExercise();
        fit.prevExercise();
        fit.prevExercise();
      }
      expect(fit.session!.complete, isFalse);
    });

    test('it never drops an exercise that is still to do', () {
      start(3);
      tick(1);
      fit.session!.currentIndex = 0;
      fit.nextExercise();
      fit.session!.currentIndex = 0;
      fit.nextExercise();
      expect(fit.session!.complete, isFalse);
      expect(fit.session!.currentIndex, 2);
    });

    test('a past day is never closed by skipping', () {
      start(3, on: DateTime.now().subtract(const Duration(days: 2)));
      tick(1);
      tick(2);
      for (var i = 0; i < 3; i++) {
        fit.session!.currentIndex = 0;
        fit.nextExercise();
      }
      expect(fit.session!.complete, isFalse);
    });
  });

  test('a leg day proposes a session, not the whole catalogue', () {
    fit.startWorkout();
    fit.toggleMuscle('quads');
    fit.toggleMuscle('hamstrings');

    final candidates = fit.getFilteredExercises(fit.selectedMuscles);
    expect(candidates.length, greaterThan(20), reason: 'the library should stay broad');

    fit.trainContinue();
    expect(fit.sessionPicks.length, lessThanOrEqualTo(6));

    final picked = candidates.where((e) => fit.isPicked(e.id));
    expect(picked.map((e) => e.primary).toSet(), containsAll(['quads', 'hamstrings']));

    fit.startSession();
    expect(fit.session!.exercises.length, fit.sessionPicks.length);
  });

  test('logging a past day stamps that date and leaves the clock alone', () {
    final day = DateTime.now().subtract(const Duration(days: 3));
    final id = fit.createRoutine('Past');
    fit.toggleRoutineExercise(id, 'EIeI8Vf');
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id), on: day);

    final s = fit.session!;
    expect(s.manual, isTrue);
    expect(s.loggedAt, DateTime(day.year, day.month, day.day, 12));

    fit.toggleSet(0, 0);
    expect(s.restRemaining, isNull, reason: 'no rest timer while filling in a past day');

    fit.finishSession();
    final logged = fit.sessions.single;
    expect(logged.date, DateTime(day.year, day.month, day.day, 12));
    expect(logged.durationSec, 0, reason: 'a typed-in session has no measured duration');
    expect(fit.daySummary(day)?.sets, 1);

    fit.saveAndExit();
    fit.deleteRoutine(id);
  });

  test('dropping every exercise refuses to start a session', () {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    for (final id in fit.sessionPicks.toList()) {
      fit.togglePick(id);
    }
    fit.startSession();
    expect(fit.session, isNull);
    expect(fit.route, 'train');
  });

  test('pausing freezes the clock and resuming keeps the elapsed time', () async {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();

    fit.toggleSessionPause();
    expect(fit.sessionPaused, true);
    final frozen = fit.sessionElapsed;
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    expect(fit.sessionElapsed, frozen, reason: 'clock must not advance while paused');

    fit.toggleSessionPause();
    expect(fit.sessionPaused, false);
    expect(fit.sessionElapsed, greaterThanOrEqualTo(frozen));

    fit.saveAndExit();
  });

  test('rest timer stays put while the session is paused', () {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();
    fit.toggleSessionPause();
    fit.startRest();
    expect(fit.session!.restRemaining, isNull);
    fit.saveAndExit();
  });

  test('the rest counts by the clock, so leaving the app does not stall it', () {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();
    fit.startRest();

    final left = fit.session!.restRemaining!;
    fit.session!.restEndsAt = fit.session!.restEndsAt!.subtract(const Duration(seconds: 30));
    expect(fit.session!.restRemaining, lessThanOrEqualTo(left - 29),
        reason: 'el tiempo que pasa fuera de la app cuenta igual');

    fit.session!.restEndsAt = DateTime.now().subtract(const Duration(seconds: 1));
    expect(fit.session!.restRemaining, isNull, reason: 'un descanso vencido no se queda clavado');
    fit.syncRest();
    expect(fit.session!.restEndsAt, isNull);

    fit.saveAndExit();
  });

  test('pausing freezes the rest and resuming hands it back', () {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();
    fit.startRest();
    final left = fit.session!.restRemaining!;

    fit.toggleSessionPause();
    expect(fit.session!.restFrozen, left);
    expect(fit.session!.restEndsAt, isNull);
    expect(fit.session!.restRemaining, left, reason: 'en pausa el descanso no corre');

    fit.toggleSessionPause();
    expect(fit.session!.restFrozen, isNull);
    expect(fit.session!.restRemaining, left, reason: 'al reanudar sigue donde estaba');

    fit.saveAndExit();
  });

  test('back walks up the routes instead of leaving the app', () {
    fit.goProgress();
    expect(fit.handleBack(), true);
    expect(fit.route, 'home');

    fit.goExercises();
    fit.openExercise(fit.allExercises.first.id);
    expect(fit.handleBack(), true);
    expect(fit.route, 'exercises');

    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    expect(fit.handleBack(), true);
    expect(fit.trainStep, 'select');
    expect(fit.handleBack(), true);
    expect(fit.route, 'exercises');
  });

  test('back at home reports unhandled so the app can close', () {
    fit.goHome();
    expect(fit.handleBack(), false);
  });

  test('heatmap dates line up with the levels window', () {
    expect(fit.heatmapLevels.length, kHeatmapDays);
    final last = fit.heatmapDate(kHeatmapDays - 1);
    final today = DateTime.now();
    expect(DateTime(last.year, last.month, last.day),
        DateTime(today.year, today.month, today.day),
        reason: 'the last cell is today');
  });

  test('day summary reflects a logged session', () {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();
    for (final e in fit.session!.exercises) {
      for (final st in e.sets) {
        st.done = true;
      }
    }
    fit.finishSession();

    final s = fit.daySummary(DateTime.now());
    expect(s, isNotNull);
    expect(s!.sets, greaterThan(0));
    expect(s.volume, greaterThan(0));
    expect(s.names, isNotEmpty);
    expect(fit.daySummary(DateTime.now().subtract(const Duration(days: 5))), isNull);

    fit.saveAndExit();
  });
}

void _log(String exId, String name, List<LoggedSet> sets, DateTime when) {
  fit.sessions.add(LoggedSession(when, 600, [LoggedExercise(exId, name, 'chest', sets)]));
}

void strengthTests() {
  test('an exercise needs two sessions before it gets a curve', () {
    _reset();
    _log('a1', 'Bench', [LoggedSet(10, 60)], DateTime.now().subtract(const Duration(days: 7)));
    expect(fit.trackedExercises, isEmpty);
    expect(fit.activeStrengthId, isNull);

    _log('a1', 'Bench', [LoggedSet(10, 65)], DateTime.now());
    expect(fit.trackedExercises.map((e) => e.id), ['a1']);
    expect(fit.activeStrengthId, 'a1');
    _reset();
  });

  test('the curve runs oldest to newest and follows the best set', () {
    _reset();
    _log('a1', 'Bench', [LoggedSet(10, 60)], DateTime.now().subtract(const Duration(days: 14)));
    _log('a1', 'Bench', [LoggedSet(5, 80), LoggedSet(10, 60)], DateTime.now());

    final series = fit.oneRmSeries('a1');
    expect(series.length, 2);
    expect(series.first, lessThan(series.last), reason: 'el más antiguo va primero');

    expect(series.last, closeTo(93.3, 0.1));
    _reset();
  });

  test('the default pick is the most trained exercise', () {
    _reset();
    for (var i = 0; i < 3; i++) {
      _log('a1', 'Bench', [LoggedSet(5, 60)], DateTime.now().subtract(Duration(days: i)));
    }
    _log('b2', 'Row', [LoggedSet(5, 50)], DateTime.now());
    _log('b2', 'Row', [LoggedSet(5, 55)], DateTime.now());

    expect(fit.activeStrengthId, 'a1');
    fit.setStrengthExercise('b2');
    expect(fit.activeStrengthId, 'b2');
    _reset();
  });

  test('a stale selection falls back instead of showing nothing', () {
    _reset();
    fit.setStrengthExercise('deleted-id');
    _log('a1', 'Bench', [LoggedSet(5, 60)], DateTime.now().subtract(const Duration(days: 1)));
    _log('a1', 'Bench', [LoggedSet(5, 62)], DateTime.now());
    expect(fit.activeStrengthId, 'a1');
    _reset();
  });

  test('la voz del entreno dice el ejercicio y la carga de la serie que toca', () {
    setAppLanguage('es');
    final id = fit.createRoutine('Voz');
    fit.toggleRoutineExercise(id, 'EIeI8Vf');
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
    fit.endCountdown();
    final ex = fit.session!.exercises.first;
    ex.sets.first
      ..reps = 8
      ..weight = 60;
    final text = fit.voiceNext()!;
    expect(text, contains(t.catalogName(ex.id, ex.name)));
    expect(text, contains('8 repeticiones'));
    setAppLanguage('en');
  });

  test('picking exercises with no focus lists what you usually do, not an empty step', () {
    fit.sessions.clear();
    fit.favorites.clear();
    fit.startPicking();
    expect(fit.reviewExercises(), isNotEmpty);
    final bench = fit.matchExerciseByName('Bench Press')!;
    fit.sessions.add(LoggedSession(DateTime.now(), 600, [LoggedExercise(bench.id, bench.name, bench.primary, [LoggedSet(8, 60)])]));
    fit.startPicking();
    expect(fit.reviewExercises().map((e) => e.id), [bench.id]);
    fit.sessions.clear();
  });

  test('the last time line leaves warm-up sets out', () {
    final bench = fit.matchExerciseByName('Bench Press')!;
    fit.sessions.add(LoggedSession(DateTime.now(), 600, [
      LoggedExercise(bench.id, bench.name, bench.primary, [
        LoggedSet(10, 20, kind: SetKind.warmup),
        LoggedSet(8, 60),
      ]),
    ]));
    expect(fit.lastSummaryFor(bench.id), fit.setsSummary([LoggedSet(8, 60)]));
    fit.sessions.clear();
  });

  testWidgets('the set done button stays in reach however many sets there are', (tester) async {
    setAppLanguage('en');
    tester.view.physicalSize = const Size(1180, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final layout = fit.sessionLayout;
    final countdown = fit.startCountdown;
    fit.startCountdown = false;
    fit.sessionLayout = 'focus';
    final id = fit.createRoutine('Dock');
    fit.toggleRoutineExercise(id, fit.matchExerciseByName('Barbell Bench Press')!.id);
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
    while (fit.session!.exercises.first.sets.length < 12) {
      fit.addSet(0);
    }
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SessionScreen())));
    await tester.pump(const Duration(seconds: 1));
    final button = find.text(titleCase(t.setDone));
    final at = tester.getCenter(button);
    expect(at.dy, inInclusiveRange(700, 800));
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -500));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getCenter(button), at);
    await tester.tap(button);
    expect(fit.session!.exercises.first.sets.first.done, isTrue);
    fit.saveAndExit();
    fit.sessionLayout = layout;
    fit.startCountdown = countdown;
    fit.deleteRoutine(id);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });

  for (final list in [true, false]) {
    testWidgets('#668 reps and weight stay level with a rep range (${list ? 'list' : 'one by one'})', (tester) async {
      setAppLanguage('en');
      tester.view.physicalSize = const Size(1180, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final layout = fit.sessionLayout;
      final countdown = fit.startCountdown;
      fit.startCountdown = false;
      fit.sessionLayout = list ? 'list' : 'focus';
      final id = fit.createRoutine('Range');
      fit.toggleRoutineExercise(id, fit.matchExerciseByName('Barbell Bench Press')!.id);
      fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
      for (final set in fit.session!.exercises.first.sets) {
        set
          ..reps = 6
          ..weight = 17.5
          ..goal = '6-10';
      }
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SessionScreen())));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      Finder number(String v) => find.byWidgetPredicate((w) => w is RollingText && w.text == v);
      final reps = tester.getCenter(number('6').first).dy;
      expect(find.text('6-10'), findsWidgets);
      expect(tester.getCenter(number('17.5').first).dy, moreOrLessEquals(reps, epsilon: 0.6));
      fit.saveAndExit();
      fit.sessionLayout = layout;
      fit.startCountdown = countdown;
      fit.deleteRoutine(id);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    });
  }

  testWidgets('#665 a rep range sits once between the left and right reps', (tester) async {
    setAppLanguage('en');
    tester.view.physicalSize = const Size(1180, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final countdown = fit.startCountdown;
    fit.startCountdown = false;
    final bench = fit.matchExerciseByName('Barbell Bench Press')!.id;
    fit.eachSide.add(bench);
    final id = fit.createRoutine('Sided');
    fit.toggleRoutineExercise(id, bench);
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
    final sets = fit.session!.exercises.first.sets;
    while (sets.length > 1) {
      sets.removeLast();
    }
    sets.first
      ..reps = 11
      ..repsR = 9
      ..weight = 17.5
      ..goal = '8-12';
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SessionScreen())));
    await tester.pump(const Duration(seconds: 1));
    Offset number(String v) => tester.getCenter(find.byWidgetPredicate((w) => w is RollingText && w.text == v).first);
    expect(find.text('8-12'), findsOneWidget);
    expect(tester.getCenter(find.text('8-12')).dx, moreOrLessEquals((number('11').dx + number('9').dx) / 2, epsilon: 4));
    expect(number('17.5').dy, moreOrLessEquals(number('11').dy, epsilon: 0.6));
    expect(tester.takeException(), isNull);
    fit.saveAndExit();
    fit.eachSide.remove(bench);
    fit.startCountdown = countdown;
    fit.deleteRoutine(id);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });

  for (final layout in ['cards', 'list']) {
    testWidgets('#623 holding a set number moves that set in $layout, a tap still opens its type', (tester) async {
      setAppLanguage('en');
      tester.view.physicalSize = const Size(1180, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final before = fit.sessionLayout;
      fit.sessionLayout = layout;
      final countdown = fit.startCountdown;
      fit.startCountdown = false;
      final id = fit.createRoutine('Move');
      fit.toggleRoutineExercise(id, fit.matchExerciseByName('Barbell Bench Press')!.id);
      fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
      final sets = fit.session!.exercises.first.sets;
      while (sets.length < 3) {
        fit.addSet(0);
      }
      for (final (i, st) in sets.indexed) {
        st.reps = 11 + i;
      }
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(body: ListenableBuilder(listenable: fit, builder: (_, _) => SessionScreen()))));
      await tester.pump(const Duration(seconds: 1));
      final number = find.descendant(of: find.byType(ReorderableListView), matching: find.text('1')).first;
      final hold = await tester.startGesture(tester.getCenter(number));
      await tester.pump(const Duration(milliseconds: 320));
      for (var i = 0; i < 10; i++) {
        await hold.moveBy(const Offset(0, 16));
        await tester.pump(const Duration(milliseconds: 30));
      }
      await hold.up();
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect([for (final st in sets.take(3)) st.reps], [12, 13, 11]);
      expect(find.text(t.setMoveHint), findsNothing);
      await tester.tap(number);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(t.setMoveHint), findsOneWidget);
      expect(tester.takeException(), isNull);
      fit.saveAndExit();
      fit.sessionLayout = before;
      fit.startCountdown = countdown;
      fit.deleteRoutine(id);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    });
  }
}
