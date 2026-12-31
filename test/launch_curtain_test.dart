import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/launch_curtain.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';

void main() {
  Future<(int, int)> run(WidgetTester tester, {bool quick = false}) async {
    var taps = 0;
    await tester.pumpWidget(LaunchCurtain(
      quick: quick,
      child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => taps++, child: const SizedBox.expand()),
    ));
    await tester.runAsync(() => precacheImage(
        const AssetImage('assets/img/splash-runner.webp'), tester.element(find.byType(LaunchCurtain))));
    await tester.pump();
    await tester.tapAt(const Offset(20, 20));
    final early = taps;
    var ms = 0;
    while (find.byType(Image).evaluate().isNotEmpty) {
      await tester.pump(const Duration(milliseconds: 20));
      ms += 20;
      expect(ms, lessThan(1500));
    }
    await tester.tapAt(const Offset(20, 20));
    expect(taps, early + 1);
    expect(tester.binding.hasScheduledFrame, isFalse);
    return (early, ms);
  }

  testWidgets('the logo leaves on its own and gives the app back', (tester) async {
    final (early, ms) = await run(tester);
    expect(early, 0);
    expect(ms, greaterThan(900));
  });

  testWidgets('with a workout running it goes straight in', (tester) async {
    expect((await run(tester, quick: true)).$2, lessThan(500));
  });

  testWidgets('with calm motion there is no light', (tester) async {
    fit.calmMotion = true;
    addTearDown(() => fit.calmMotion = false);
    expect((await run(tester)).$2, lessThan(500));
  });

  test('the iPhone launch screen hands over to the curtain without a jump', () {
    const assets = 'ios/Runner/Assets.xcassets';
    final board = File('ios/Runner/Base.lproj/LaunchScreen.storyboard').readAsStringSync();
    expect(board, contains('image="LaunchRunner"'));
    expect(board, contains('firstAttribute="height" constant="${LaunchCurtain.runnerHeight.round()}"'));
    for (final axis in ['centerX', 'centerY']) {
      expect(board, contains('firstAttribute="$axis" secondItem="Ze5-6b-2t3" secondAttribute="$axis"'));
    }

    final set = jsonDecode(File('$assets/LaunchBackground.colorset/Contents.json').readAsStringSync()) as Map;
    final shades = [
      for (final c in (set['colors'] as List).cast<Map>())
        if ((c['color'] as Map)['components'] case final Map rgb)
          Color.fromARGB(255, int.parse(rgb['red'] as String), int.parse(rgb['green'] as String), int.parse(rgb['blue'] as String)),
    ];
    expect(shades, [GymColors.light.bg, GymColors.dark.bg]);

    for (final (name, scale) in [('LaunchRunner', 1), ('LaunchRunner@2x', 2), ('LaunchRunner@3x', 3)]) {
      final png = ByteData.sublistView(File('$assets/LaunchRunner.imageset/$name.png').readAsBytesSync());
      expect((png.getUint32(16), png.getUint32(20)), (84 * scale, 132 * scale));
    }
  });
}
