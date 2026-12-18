import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/heart_rate.dart';
import 'package:gymmane/services/motion.dart';
import 'package:gymmane/services/peer_link.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('higher rev applies, lower is ignored', () {
    expect(PeerLink.shouldApply(rev: 5, dev: 'a', lastRev: 4, ownDev: 'b'), isTrue);
    expect(PeerLink.shouldApply(rev: 3, dev: 'a', lastRev: 4, ownDev: 'b'), isFalse);
    expect(PeerLink.shouldApply(rev: 1, dev: 'a', lastRev: -1, ownDev: 'b'), isTrue);
  });

  test('a tie is broken by device id', () {
    expect(PeerLink.shouldApply(rev: 4, dev: 'b', lastRev: 4, ownDev: 'a'), isTrue);
    expect(PeerLink.shouldApply(rev: 4, dev: 'a', lastRev: 4, ownDev: 'b'), isFalse);
    expect(PeerLink.shouldApply(rev: 4, dev: 'a', lastRev: 4, ownDev: 'a'), isFalse);
  });

  test('outbound key ignores elapsed', () {
    final a = {'lid': 'x', 'elapsed': 10, 'paused': false, 'restLeft': null};
    final b = {'lid': 'x', 'elapsed': 11, 'paused': false, 'restLeft': null};
    final c = {'lid': 'x', 'elapsed': 11, 'paused': true, 'restLeft': null};
    expect(PeerLink.outboundKey(a), PeerLink.outboundKey(b));
    expect(PeerLink.outboundKey(b), isNot(PeerLink.outboundKey(c)));
    expect(a['elapsed'], 10);
  });

  test('heart payload feeds the peer heart rate', () {
    final heart = HeartRate.peer;
    heart.reset();
    final owner = Object();
    heart.own(owner);
    final payload = jsonDecode(jsonEncode({
      'kind': 'hr',
      's': [
        [1000, 100],
        [2000, 110],
        [3000, 120],
      ],
      'kcal': 42.5,
    })) as Map<String, dynamic>;
    expect(PeerLink.feedHeart(heart, payload), 3);
    expect(heart.bpm.value, 120);
    final summary = heart.summary!;
    expect(summary.samples.map((s) => s.at).toList(), [1000, 2000, 3000]);
    expect(summary.max, 120);
    expect(summary.watchKcal, 42.5);
    expect(heart.ownedBy(owner), isTrue);
    heart.reset();
  });

  test('changing owner clears the previous samples', () {
    final heart = HeartRate.peer;
    heart.reset();
    heart.own(Object());
    heart.add(100, at: 1);
    heart.setKcal(5);
    heart.own(Object());
    expect(heart.summary, isNull);
    expect(heart.kcal, isNull);
    heart.reset();
  });

  test('a snapshot is re-based by the time it took to arrive', () {
    final snap = {'lid': 'a', 'elapsed': 100, 'paused': false, 'restLeft': 30};
    final late = PeerLink.rebase(snap, 5000);
    expect(late['elapsed'], 105);
    expect(late['restLeft'], 25);
    expect(PeerLink.rebase(snap, 40000)['restLeft'], isNull);
    final paused = PeerLink.rebase({...snap, 'paused': true}, 5000);
    expect(paused['elapsed'], 100);
    expect(paused['restLeft'], 30);
    expect(snap['elapsed'], 100, reason: 'the original is not modified');
  });

  test('the watch steps in an hr message feed the peer motion', () {
    final motion = Motion.peer..reset();
    expect(PeerLink.feedMotion(motion, {'kind': 'hr'}), isFalse);
    expect(motion.steps.value, isNull);
    expect(PeerLink.feedMotion(motion, {'kind': 'hr', 'steps': 321}), isTrue);
    expect(motion.steps.value, 321);
    motion.reset();
  });
}
