import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/widgets/snow.dart';

class _Full implements SnowCatcher {
  @override
  Rect? get catchRect => const Rect.fromLTWH(0, 300, 400, 100);
  @override
  double catchTop(Rect r, double x) => r.top;
  @override
  bool catchFlake(Rect r, double x, double amount) {
    SnowLayerState.controller.shed(x, r.top - 1, 20, -18);
    return true;
  }
}

class _Random implements SnowCatcher {
  _Random(this.rand);

  final math.Random rand;
  Rect? rect;

  @override
  Rect? get catchRect => rect;
  @override
  double catchTop(Rect r, double x) => r.top - rand.nextDouble() * 8;
  @override
  bool catchFlake(Rect r, double x, double amount) {
    if (rand.nextDouble() < 0.3) SnowLayerState.controller.shed(x, r.top - 1, 20, -18);
    if (rand.nextDouble() < 0.1) SnowLayerState.controller.burst(x, r.top, 3, 1, true, 40);
    return rand.nextBool();
  }
}

class _Broken implements SnowCatcher {
  @override
  Rect? get catchRect => const Rect.fromLTWH(0, 100, 400, 300);
  @override
  double catchTop(Rect r, double x) => r.top;
  @override
  bool catchFlake(Rect r, double x, double amount) => throw StateError('boom');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() {
    final c = SnowLayerState.controller;
    c.catchers.clear();
    c.flakes.clear();
    c.setBar(null);
    c.falling = true;
  });

  test('full cap shedding during tick does not throw', () {
    final c = SnowLayerState.controller;
    c.width = 400;
    c.height = 800;
    c.catchers.add(_Full());
    for (var i = 0; i < 2000; i++) {
      c.tick(0.016);
    }
    expect(c.flakes.length, greaterThan(0));
  });

  test('snow survives random sizes, catchers, sweeps and bars', () {
    final rand = math.Random(7);
    final c = SnowLayerState.controller;
    final nets = [for (var k = 0; k < 4; k++) _Random(rand)];
    c.catchers.addAll(nets);
    for (var i = 0; i < 20000; i++) {
      if (i % 400 == 0) {
        final sizes = [0.0, 1.0, 320.0, 412.0, 1080.0];
        c.width = sizes[rand.nextInt(sizes.length)];
        c.height = [0.0, 640.0, 915.0, 2400.0][rand.nextInt(4)];
      }
      if (i % 250 == 0) {
        c.setBar(rand.nextBool() ? Rect.fromLTRB(24, 700, math.max(c.width, 80) - 24, 764) : null);
      }
      for (final n in nets) {
        if (rand.nextDouble() < 0.01) {
          n.rect = rand.nextBool() ? null : Rect.fromLTWH(rand.nextDouble() * 300, rand.nextDouble() * 900 - 100, 40 + rand.nextDouble() * 360, 120);
        }
      }
      if (rand.nextDouble() < 0.05) c.sweep(Offset(rand.nextDouble() * 420, 680 + rand.nextDouble() * 60), (rand.nextDouble() - 0.5) * 30);
      if (i % 3000 == 0) c.falling = !c.falling;
      c.tick(math.min(rand.nextDouble() * 0.06, 0.05));
      expect(c.flakes.every((f) => f.x.isFinite && f.y.isFinite), isTrue);
      expect(c.flakes.length, lessThan(600));
      expect(c.pile.every((h) => h.isFinite && h >= -0.01 && h <= 30), isTrue);
    }
  });

  test('shaking the phone knocks the snow off the bar to one side, crumbling like a sweep', () {
    final c = SnowController()
      ..width = 411
      ..height = 914
      ..falling = false;
    c.setBar(const Rect.fromLTWH(24, 800, 363, 64));
    for (var i = 0; i < c.pile.length; i++) {
      c.pile[i] = 5;
    }
    c.shake(1);
    expect(c.shaking, isTrue);
    for (var i = 0; i < 12; i++) {
      c.tick(0.05);
    }
    expect(c.shaking, isFalse);
    expect(c.pile.every((h) => h <= 0.05), isTrue);
    final thrown = c.flakes.where((f) => f.kind == 1).toList();
    expect(thrown, isNotEmpty);
    expect(thrown.where((f) => f.vx > 0).length, greaterThan(thrown.length * 0.6), reason: 'it goes the way you shook');
    c.still = true;
    c.shake(1);
    expect(c.shaking, isFalse, reason: 'reduced motion: nothing moves');
  });

  test('a full sky does not save up flakes to drop them all at once later', () {
    final c = SnowController()
      ..width = 411
      ..height = 914
      ..falling = true;
    for (var i = 0; i < 20 * 120; i++) {
      c.tick(0.05);
    }
    expect(c.flakes.length, greaterThanOrEqualTo(140));
    c.flakes.clear();
    for (var i = 0; i < 10; i++) {
      c.tick(0.05);
    }
    expect(c.flakes.length, lessThanOrEqualTo(10), reason: 'half a second of normal snow, not a wave from the top');
  });

  test('snow keeps falling to the bottom and never piles up at the top', () {
    final c = SnowLayerState.controller;
    c.width = 412;
    c.height = 915;
    for (var i = 0; i < 3000; i++) {
      c.tick(0.016);
    }
    final low = c.flakes.where((f) => f.y > 450).length;
    final top = c.flakes.where((f) => f.y < 0).length;
    expect(low, greaterThan(10));
    expect(top, lessThan(c.flakes.length / 4));
    c.falling = false;
    for (var i = 0; i < 3000; i++) {
      c.tick(0.016);
    }
    expect(c.idle, isTrue);
  });

  testWidgets('a failing frame never freezes the falling snow', (tester) async {
    final c = SnowLayerState.controller;
    c.catchers.add(_Broken());
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: SnowLayer(active: true, bar: null, front: false),
    ));
    for (var i = 0; i < 300; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    c.catchers.clear();
    for (var i = 0; i < 120; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    final before = [for (final f in c.flakes) f.y];
    expect(before, isNotEmpty);
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 16));
    expect(c.flakes.any((f) => f.y > 40), isTrue);
    await tester.pumpWidget(const SizedBox());
  });
}
