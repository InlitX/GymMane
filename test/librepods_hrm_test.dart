import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/librepods_hrm.dart';
import 'package:gymmane/state/fit_state.dart';

const _channel = MethodChannel('gymmane/librepods');

void _reset() {
  fit.saveAndExit();
  fit.sessions.clear();
  fit.routines.clear();
  if (fit.librePodsHrm) fit.toggleLibrePodsHrm();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<String> calls;
  late Map<String, Object?> replies;
  var clock = DateTime(2026, 1, 1);

  setUp(() {
    _reset();
    LibrePodsHrm.resetForTest();
    LibrePodsHrm.isSupported = () => true;
    LibrePodsHrm.now = () => clock;
    LiveHeartRate.reader = (_, _, _) async => null;
    calls = [];
    replies = {'request': true, 'release': true, 'installed': true};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(_channel, (
      call,
    ) async {
      calls.add(call.method);
      final r = replies[call.method];
      if (r is Exception) throw r;
      return r;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      _channel,
      null,
    );
    LibrePodsHrm.resetForTest();
    _reset();
  });

  group('LibrePodsHrm.sync', () {
    test('asks once however many times it is told, and releases once', () async {
      await LibrePodsHrm.sync(true);
      await LibrePodsHrm.sync(true);
      await LibrePodsHrm.sync(true);
      expect(calls, ['request']);

      await LibrePodsHrm.sync(false);
      await LibrePodsHrm.sync(false);
      expect(calls, ['request', 'release']);
    });

    test('the first "not wanted" releases once, in case a previous run left a request behind', () async {
      await LibrePodsHrm.sync(false);
      await LibrePodsHrm.sync(false);
      expect(calls, ['release']);
    });

    test('a failing LibrePods never throws and is retried only after the backoff', () async {
      replies['request'] = false;
      await LibrePodsHrm.sync(true);
      await LibrePodsHrm.sync(true);
      expect(calls, ['request']);

      clock = clock.add(LibrePodsHrm.retryAfter + const Duration(seconds: 1));
      replies['request'] = true;
      await LibrePodsHrm.sync(true);
      expect(calls, ['request', 'request']);
    });

    test('a platform error is swallowed', () async {
      replies['request'] = PlatformException(code: 'boom');
      await LibrePodsHrm.sync(true);
      expect(calls, ['request']);
    });

    test('coming back to the front re-asserts the request', () async {
      await LibrePodsHrm.sync(true);
      await LibrePodsHrm.sync(true, force: true);
      expect(calls, ['request', 'request']);
    });

    test('does nothing off Android', () async {
      LibrePodsHrm.isSupported = () => false;
      await LibrePodsHrm.sync(true);
      await LibrePodsHrm.sync(false);
      expect(calls, isEmpty);
    });

    test('installed() reflects the platform answer', () async {
      expect(await LibrePodsHrm.installed(), isTrue);
      clock = clock.add(const Duration(seconds: 10));
      replies['installed'] = false;
      expect(await LibrePodsHrm.installed(), isFalse);
    });
  });

  group('LiveHeartRate', () {
    Future<void> poll(List<List<double>>? rows) async {
      LiveHeartRate.reader = (_, _, _) async => rows;
      await LiveHeartRate.pollOnce();
    }

    double ago(int seconds) => clock.subtract(Duration(seconds: seconds)).millisecondsSinceEpoch.toDouble();

    test('shows the newest sample', () async {
      await poll([
        [ago(20), 90],
        [ago(3), 123.4],
        [ago(10), 100],
      ]);
      expect(LiveHeartRate.bpm.value, 123);
    });

    test('a sample that is too old is not shown', () async {
      await poll([
        [ago(40), 90],
      ]);
      expect(LiveHeartRate.bpm.value, isNull);
    });

    test('no permission or no data means nothing is shown', () async {
      await poll([
        [ago(2), 100],
      ]);
      expect(LiveHeartRate.bpm.value, 100);
      await poll(null);
      expect(LiveHeartRate.bpm.value, isNull);
      await poll([]);
      expect(LiveHeartRate.bpm.value, isNull);
    });

    test('polls only while a workout is running, LibrePods accepted and the app is in front', () async {
      expect(LiveHeartRate.isPolling, isFalse);

      await LibrePodsHrm.sync(true);
      expect(LiveHeartRate.isPolling, isTrue);

      LibrePodsHrm.setForegroundForTest(false);
      expect(LiveHeartRate.isPolling, isFalse, reason: 'no reading in the background');
      LibrePodsHrm.setForegroundForTest(true);
      expect(LiveHeartRate.isPolling, isTrue);

      await LibrePodsHrm.sync(false);
      expect(LiveHeartRate.isPolling, isFalse);
      expect(LiveHeartRate.bpm.value, isNull);
    });

    test('does not poll when LibrePods refused the request', () async {
      replies['request'] = false;
      await LibrePodsHrm.sync(true);
      expect(LiveHeartRate.isPolling, isFalse);
    });

    test('a read that finishes after the stop does not publish', () async {
      final slow = Completer<List<List<double>>?>();
      LiveHeartRate.reader = (_, _, _) => slow.future;
      final pending = LiveHeartRate.pollOnce();
      LiveHeartRate.setActive(false);
      slow.complete([
        [ago(1), 140],
      ]);
      await pending;
      expect(LiveHeartRate.bpm.value, isNull);
    });
  });

  group('workout lifecycle', () {
    void startWorkout() {
      final id = fit.createRoutine('Pull');
      fit.toggleRoutineExercise(id, 'EIeI8Vf');
      fit.startRoutine(fit.routines.first);
    }

    test('the integration is off by default and survives a save/load', () {
      expect(fit.librePodsHrm, isFalse);
      fit.toggleLibrePodsHrm();
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.librePodsHrm, isTrue);
      expect(fit.toJson()['librePodsHrm'], isTrue);
    });

    test('running follows the session state, not the screen', () {
      expect(fit.isWorkoutRunning, isFalse);

      startWorkout();
      expect(fit.isWorkoutRunning, isTrue);

      fit.parkSession();
      expect(fit.route, 'home');
      expect(fit.isWorkoutRunning, isTrue, reason: 'leaving the screen does not end the workout');

      fit.resumeSession();
      fit.toggleSessionPause();
      expect(fit.isWorkoutRunning, isFalse, reason: 'paused');
      fit.toggleSessionPause();
      expect(fit.isWorkoutRunning, isTrue, reason: 'resumed');

      fit.finishSession();
      expect(fit.isWorkoutRunning, isFalse, reason: 'finished');

      fit.saveAndExit();
      expect(fit.isWorkoutRunning, isFalse);
    });

    test('start, pause, resume and finish translate into one request and one release each', () async {
      fit.toggleLibrePodsHrm();
      Future<void> push() => LibrePodsHrm.sync(fit.librePodsHrm && fit.isWorkoutRunning);

      startWorkout();
      await push();
      fit.toggleSessionPause();
      await push();
      fit.toggleSessionPause();
      await push();
      fit.finishSession();
      await push();
      fit.saveAndExit();
      await push();

      expect(calls, ['request', 'release', 'request', 'release']);
    });

    test(
      'with the option off GymMane never asks LibrePods for anything but the one defensive release',
      () async {
        startWorkout();
        await LibrePodsHrm.sync(fit.librePodsHrm && fit.isWorkoutRunning);
        fit.finishSession();
        await LibrePodsHrm.sync(fit.librePodsHrm && fit.isWorkoutRunning);
        expect(calls.where((c) => c == 'request'), isEmpty);
      },
    );
  });
}
