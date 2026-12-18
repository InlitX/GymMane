import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/heart_rate.dart';
import 'package:gymmane/services/motion.dart';
import 'package:gymmane/state/fit_state.dart';

void _reset() {
  fit.saveAndExit();
  fit.sessions.clear();
  fit.routines.clear();
  fit.startCountdown = false;
}

void _start() {
  final id = fit.createRoutine('Push');
  fit.toggleRoutineExercise(id, 'EIeI8Vf');
  fit.startRoutine(fit.routineById(id)!);
}

Map<String, dynamic> _snapshot() {
  _start();
  fit.session!.restEndsAt = DateTime.now().add(const Duration(seconds: 60));
  final snap = fit.peerSnapshot()!;
  return {...snap, 'session': Map<String, dynamic>.from(snap['session'] as Map)};
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(_reset);
  tearDown(_reset);

  test('a started session has a live id and a snapshot', () {
    _start();
    final lid = fit.session!.liveId;
    expect(lid, isNotNull);
    expect(lid!.length, 16);
    final snap = fit.peerSnapshot();
    expect(snap, isNotNull);
    expect(snap!['lid'], lid);
    expect(snap['paused'], isFalse);
  });

  test('there is no snapshot without an open session', () {
    expect(fit.peerSnapshot(), isNull);
  });

  test('applying a snapshot on a fresh state adopts the session', () {
    final snap = _snapshot();
    final lid = snap['lid'] as String;
    snap['elapsed'] = 120;
    fit.saveAndExit();
    expect(fit.session, isNull);

    expect(fit.applyPeerSnapshot(snap), isTrue);
    expect(fit.route, 'session');
    expect(fit.session!.liveId, lid);
    expect(fit.sessionElapsed, inInclusiveRange(120, 122));
    final left = fit.session!.restRemaining;
    expect(left, isNotNull);
    expect(left!, inInclusiveRange(55, 61));
    expect(fit.applyPeerSnapshot(snap), isTrue);
    expect(fit.session!.liveId, lid);
  });

  test('a snapshot of another session is ignored while one is open', () {
    final snap = _snapshot();
    final own = fit.session!.liveId;
    final foreign = {
      ...snap,
      'lid': 'ffffffffffffffff',
      'session': {...(snap['session'] as Map<String, dynamic>), 'lid': 'ffffffffffffffff'},
    };
    expect(fit.applyPeerSnapshot(foreign), isFalse);
    expect(fit.session!.liveId, own);
  });

  test('ending a matching peer session clears it without filing', () {
    _start();
    final lid = fit.session!.liveId!;
    fit.endPeerSession('0000000000000000');
    expect(fit.session, isNotNull);
    fit.endPeerSession(lid);
    expect(fit.session, isNull);
    expect(fit.route, 'home');
    expect(fit.sessions, isEmpty);
  });

  test('a peer logged session is added, then replaced by date', () {
    final date = DateTime(2026, 5, 1, 10, 30);
    LoggedSession logged({int? hr}) => LoggedSession(date, 1800, [], name: 'Push', hrAvg: hr);

    fit.upsertPeerLogged(logged().toJson());
    expect(fit.sessions.length, 1);
    expect(fit.sessions.first.hrAvg, isNull);

    fit.upsertPeerLogged(logged(hr: 120).toJson());
    expect(fit.sessions.length, 1);
    expect(fit.sessions.first.hrAvg, 120);

    fit.upsertPeerLogged(LoggedSession(date.add(const Duration(days: 1)), 600, []).toJson());
    expect(fit.sessions.length, 2);
    expect(fit.sessions.first.date, date);
  });

  test('heart rate and steps survive a change applied from the other device', () async {
    _start();
    final heart = HeartRate.instance..reset();
    final motion = Motion.instance..reset();
    final first = fit.session!;
    await heart.sync(owner: first.liveKey, live: true, allowed: true);
    await motion.sync(owner: first.liveKey, lid: first.liveId, live: true, allowed: true);
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final v in [110, 120, 130]) {
      heart.add(v, at: now);
    }
    motion.counter(5000);
    motion.counter(5040);

    final snap = fit.peerSnapshot()!;
    fit.applyPeerSnapshot({...snap, 'session': Map<String, dynamic>.from(snap['session'] as Map)});
    final copy = fit.session!;
    expect(identical(copy, first), isFalse, reason: 'applying makes a new session object');
    expect(copy.liveKey, first.liveKey);

    await heart.sync(owner: copy.liveKey, live: true, allowed: true);
    await motion.sync(owner: copy.liveKey, lid: copy.liveId, live: true, allowed: true);
    expect(heart.stats, (avg: 120, max: 130), reason: 'the samples are kept');
    expect(heart.ownedBy(copy.liveKey), isTrue);
    expect(motion.steps.value, 40, reason: 'the step count is kept');

    heart.reset();
    motion.reset();
  });
}
