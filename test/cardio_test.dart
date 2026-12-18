import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/motion.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void _start(List<String> ids) {
  final id = fit.createRoutine('Cardio');
  for (final ex in ids) {
    fit.toggleRoutineExercise(id, ex);
  }
  fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
  fit.endCountdown();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.profile
      ..heightCm = 175
      ..sex = 'male';
    Motion.instance.reset();
    Motion.peer.reset();
  });

  tearDown(() {
    if (fit.session != null) fit.saveAndExit();
    if (!fit.autoFinish) fit.toggleAutoFinish();
    Motion.instance.reset();
    Motion.peer.reset();
  });

  test('exercises map to the Health Services activity kind', () {
    const expected = {
      'walking': 'walk',
      'treadmill-incline-walk': 'walk',
      'outdoor-walk': 'walk',
      'hiking': 'hike',
      'outdoor-hike': 'hike',
      'running': 'run_treadmill',
      'outdoor-run': 'run',
      'cycling': 'bike_stationary',
      'assault-bike': 'bike_stationary',
      'outdoor-cycling': 'bike',
      'elliptical': 'elliptical',
      'rowing': 'rowing',
      'stair-climber': 'stairs',
      'skierg': 'cardio',
      'EIeI8Vf': 'strength',
    };
    expected.forEach((id, kind) => expect(fit.cardioKindFor(id), kind, reason: id));
  });

  test('walking distance comes from steps times stride', () {
    _start(['walking']);
    Motion.instance.feedSteps(100);
    fit.startCardio(0, 0);
    expect(fit.cardioTracking, isTrue);
    expect(fit.isTrackingSet(0, 0), isTrue);
    expect(fit.heartActivity, 'walk');
    expect(fit.cardioLiveSteps, 0);
    Motion.instance.feedSteps(1100);
    expect(fit.cardioLiveSteps, 1000);
    expect(fit.cardioLiveBySensor, isFalse);
    expect(fit.cardioLiveKm, closeTo(0.72625, 1e-9));
  });

  test('running uses the longer stride and the sensor wins when present', () {
    _start(['running']);
    Motion.instance.feedSteps(0);
    fit.startCardio(0, 0);
    Motion.instance.feedSteps(800);
    expect(fit.heartActivity, 'run_treadmill');
    expect(fit.cardioLiveKm, closeTo(0.91, 1e-9));
    Motion.instance.feedMeters(1500);
    expect(fit.cardioLiveBySensor, isTrue);
    expect(fit.cardioLiveKm, closeTo(1.5, 1e-9));
  });

  test('bike has no step distance: the km stay as they were', () {
    _start(['cycling']);
    Motion.instance.feedSteps(0);
    final set = fit.session!.exercises[0].sets[0];
    final before = set.km;
    fit.startCardio(0, 0);
    Motion.instance.feedSteps(500);
    expect(fit.cardioLiveKm, 0);
    fit.stopCardio();
    expect(set.km, before);
    expect(set.sec, isNotNull);
  });

  test('stop writes time and km into the set without ticking it', () {
    _start(['walking']);
    Motion.instance.feedSteps(0);
    fit.startCardio(0, 0);
    Motion.instance.feedSteps(1000);
    fit.stopCardio();
    final set = fit.session!.exercises[0].sets[0];
    expect(fit.cardioTracking, isFalse);
    expect(set.done, isFalse);
    expect(set.km, 0.73);
    expect(set.sec, isNotNull);
    expect(fit.heartActivity, 'strength');
  });

  test('cancel stops without writing', () {
    _start(['walking']);
    Motion.instance.feedSteps(0);
    final set = fit.session!.exercises[0].sets[0];
    final before = (set.sec, set.km);
    fit.startCardio(0, 0);
    Motion.instance.feedSteps(1000);
    fit.cancelCardio();
    expect(fit.cardioTracking, isFalse);
    expect((set.sec, set.km), before);
  });

  test('ticking the tracked set stops the tracking first', () {
    _start(['walking']);
    Motion.instance.feedSteps(0);
    fit.startCardio(0, 0);
    Motion.instance.feedSteps(1000);
    fit.toggleSet(0, 0);
    final set = fit.session!.exercises[0].sets[0];
    expect(fit.cardioTracking, isFalse);
    expect(set.done, isTrue);
    expect(set.km, 0.73);
  });

  test('finishing the workout cancels the tracking', () {
    _start(['walking', 'running']);
    fit.toggleSet(1, 0);
    fit.startCardio(0, 0);
    fit.finishSession();
    expect(fit.cardioTracking, isFalse);
  });

  test('workout steps are the larger of this device and the peer', () {
    expect(fit.workoutSteps, isNull);
    Motion.peer.feedSteps(300);
    expect(fit.workoutSteps, 300);
    Motion.instance.feedSteps(120);
    expect(fit.workoutSteps, 300);
    Motion.instance.feedSteps(450);
    expect(fit.workoutSteps, 450);
  });

  test('the step counter re-bases after a reboot without losing steps', () async {
    final owner = Object();
    await Motion.instance.sync(owner: owner, lid: 'a', live: true, allowed: true);
    Motion.instance.counter(1000);
    expect(Motion.instance.steps.value, 0);
    Motion.instance.counter(1050);
    expect(Motion.instance.steps.value, 50);
    Motion.instance.counter(10);
    expect(Motion.instance.steps.value, 50);
    Motion.instance.counter(30);
    expect(Motion.instance.steps.value, 70);
  });

  test('steps stay after the workout until a new owner starts', () async {
    final first = Object();
    await Motion.instance.sync(owner: first, lid: 'a', live: true, allowed: true);
    Motion.instance.counter(500);
    Motion.instance.counter(540);
    await Motion.instance.sync(owner: first, lid: 'a', live: false, allowed: true);
    expect(Motion.instance.steps.value, 40);
    await Motion.instance.sync(owner: Object(), lid: 'b', live: true, allowed: true);
    expect(Motion.instance.steps.value, isNull);
  });

  test('fileSteps keeps the larger value', () {
    _start(['walking']);
    fit.toggleSet(0, 0);
    fit.finishSession();
    final filed = fit.filedSession!;
    expect(filed.steps, isNull);
    fit.fileSteps(500);
    expect(filed.steps, 500);
    fit.fileSteps(300);
    expect(filed.steps, 500);
    fit.fileSteps(800);
    expect(filed.steps, 800);
  });

  test('steps survive the logged workout JSON', () {
    final s = LoggedSession(DateTime(2026, 1, 1), 600, [], steps: 4321);
    expect(s.toJson()['sp'], 4321);
    expect(LoggedSession.fromJson(s.toJson()).steps, 4321);
    expect(LoggedSession(DateTime(2026, 1, 1), 600, []).toJson().containsKey('sp'), isFalse);
  });

  test('with auto finish off the workout stays open after the last set', () async {
    fit.toggleAutoFinish();
    expect(fit.autoFinish, isFalse);
    _start(['walking']);
    fit.toggleSet(0, 0);
    await Future<void>.delayed(WorkoutState.finishDelay + const Duration(milliseconds: 200));
    expect(fit.isSessionComplete, isFalse);
    expect(fit.session!.complete, isFalse);
  });
}
