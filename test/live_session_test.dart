import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/live_workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.saveAndExit();
    fit.sessions.clear();
  });

  tearDown(() {
    fit.saveAndExit();
    fit.sessions.clear();
  });

  void startAndLog() {
    fit.startWorkout();
    fit.toggleMuscle('chest');
    fit.trainContinue();
    fit.startSession();
    fit.setSessionReps(0, 0, 8);
    fit.setSessionWeight(0, 0, 72.5);
    fit.toggleSet(0, 0);
    fit.nextExercise();
  }

  void killAndReopen() {
    fit.persistNow();
    fit.session = null;
    fit.route = 'home';
    fit.loadFromStore();
  }

  test('a workout in progress survives the app being killed', () {
    startAndLog();
    killAndReopen();

    expect(fit.session, isNotNull, reason: 'el entreno no puede evaporarse');
    expect(fit.route, 'session', reason: 'vuelves justo donde estabas');
    expect(fit.session!.currentIndex, 1, reason: 'y en el ejercicio en el que ibas');

    final firstSet = fit.session!.exercises[0].sets[0];
    expect(firstSet.reps, 8);
    expect(firstSet.weight, 72.5);
    expect(firstSet.done, true, reason: 'la serie marcada sigue marcada');
  });

  test('the clock keeps counting real time while the app is dead', () {
    startAndLog();

    fit.persistNow();
    final raw = Store.instance.load();
    raw['liveStart'] = DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String();
    Store.instance.save(raw);

    fit.session = null;
    fit.loadFromStore();

    expect(fit.sessionElapsed, greaterThanOrEqualTo(600),
        reason: 'los 10 minutos pasaron aunque la app estuviera muerta');
    expect(fit.sessionPaused, false);
  });

  test('a paused workout comes back paused, not silently running', () {
    startAndLog();
    fit.toggleSessionPause();
    final frozen = fit.sessionElapsed;

    killAndReopen();

    expect(fit.sessionPaused, true);
    expect(fit.sessionElapsed, frozen, reason: 'en pausa el reloj no corre ni estando muerta');
  });

  test('a rest still running comes back with the time it really has left', () {
    startAndLog();
    fit.startRest();
    final left = fit.session!.restRemaining!;

    killAndReopen();

    expect(fit.session!.restRemaining, isNotNull,
        reason: 'la alarma sigue programada, así que la cuenta tiene que seguir en pantalla');
    expect(fit.session!.restRemaining, lessThanOrEqualTo(left),
        reason: 'el descanso cuenta por reloj, no se reinicia');
  });

  test('a rest whose time already passed is not resurrected', () {
    startAndLog();
    fit.startRest();
    fit.session!.restEndsAt = DateTime.now().subtract(const Duration(seconds: 1));

    killAndReopen();
    expect(fit.session!.restRemaining, isNull);
  });

  test('finishing clears the rescue copy so it does not reappear', () {
    startAndLog();
    fit.finishSession();
    fit.saveAndExit();

    expect(Store.instance.load().containsKey('live'), false);
    fit.loadFromStore();
    expect(fit.session, isNull);
    expect(fit.route, 'home');
  });

  test('discarding a workout leaves nothing to come back to', () {
    startAndLog();
    fit.discardSession();
    expect(Store.instance.load().containsKey('live'), false);
    fit.loadFromStore();
    expect(fit.session, isNull);
  });

  test('a finished-but-unsaved summary is not treated as live', () {
    startAndLog();
    fit.finishSession();
    fit.persistNow();
    expect(Store.instance.load().containsKey('live'), false,
        reason: 'la sesión completa ya está en el historial');
  });

  int position() {
    final s = fit.session!;
    var p = 0;
    for (var i = 0; i < s.currentIndex; i++) {
      p += s.exercises[i].sets.length;
    }
    return p + s.exercises[s.currentIndex].sets.indexWhere((st) => !st.done);
  }

  test('a set ticked off from the notification while the app was killed counts', () {
    startAndLog();
    killAndReopen();
    final at = position();

    LiveWorkout.replayPending({'index': 1, 'progress': at, 'ids': ['done']});

    expect(fit.session!.exercises[1].sets[0].done, true);
    expect(position(), at + 1);
  });

  test('notification taps from an older point of the workout are dropped', () {
    startAndLog();
    killAndReopen();
    final at = position();

    LiveWorkout.replayPending({'index': 1, 'progress': at - 1, 'ids': ['done']});
    LiveWorkout.replayPending({'index': 0, 'progress': at, 'ids': ['done']});

    expect(fit.session!.exercises[1].sets[0].done, false,
        reason: 'the workout moved on since the tap, so it would tick the wrong set');
  });

  test('skip rest from the notification ends the rest on reopen', () {
    startAndLog();
    fit.session!.restEndsAt = DateTime.now().add(const Duration(seconds: 60));
    killAndReopen();

    LiveWorkout.replayPending({'index': 1, 'progress': position(), 'ids': ['skip']});

    expect(fit.session!.restEndsAt, isNull);
  });

  test('pause and resume from the notification never flip the wrong way', () {
    startAndLog();
    killAndReopen();
    final at = position();

    LiveWorkout.replayPending({'index': 1, 'progress': at, 'ids': ['pause', 'pause']});
    expect(fit.sessionPaused, true, reason: 'a second pause tap is not a resume');

    LiveWorkout.replayPending({'index': 1, 'progress': at, 'ids': ['resume', 'resume']});
    expect(fit.sessionPaused, false, reason: 'a second resume tap is not a pause');

    LiveWorkout.replayPending({'index': 1, 'progress': at, 'ids': ['pause', 'resume']});
    expect(fit.sessionPaused, false, reason: 'a pause and resume queued while killed both count');
  });

  test('a rest skipped from the notification stays skipped if the app dies right after', () {
    startAndLog();
    fit.session!.restEndsAt = DateTime.now().add(const Duration(seconds: 60));
    killAndReopen();

    LiveWorkout.replayPending({'index': 1, 'progress': position(), 'ids': ['skip']});
    fit.session = null;
    fit.loadFromStore();

    expect(fit.session!.restEndsAt, isNull);
  });

  test('skipping the rest in the app is saved on its own', () async {
    startAndLog();
    fit.session!.restEndsAt = DateTime.now().add(const Duration(seconds: 60));
    fit.persistNow();

    fit.skipRest();
    await Future<void>.delayed(const Duration(milliseconds: 600));
    fit.session = null;
    fit.loadFromStore();

    expect(fit.session!.restEndsAt, isNull);
  });
}
