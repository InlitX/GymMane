import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/widgets/rolling_text.dart';

void main() {
  Future<void> show(WidgetTester tester, String text, {bool still = false}) => tester.pumpWidget(MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                RollingText(text, style: const TextStyle(fontSize: 52, height: 1.1)),
                const Text('kg', style: TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ),
      ));

  testWidgets('the digits keep moving while dragging and rest soon after', (tester) async {
    await show(tester, '75.0');
    expect(tester.binding.hasScheduledFrame, isFalse);
    for (var i = 1; i <= 50; i++) {
      await show(tester, (75 + i / 10).toStringAsFixed(1));
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.binding.hasScheduledFrame, isTrue);
    }
    var frames = 0;
    while (tester.binding.hasScheduledFrame) {
      await tester.pump(const Duration(milliseconds: 16));
      frames++;
      expect(frames, lessThan(50));
    }
    expect(find.bySemanticsLabel('80.0'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('it makes room for one more digit and gives it back', (tester) async {
    await show(tester, '99.9');
    final narrow = tester.getSize(find.byType(RollingText)).width;
    await show(tester, '100.0');
    await tester.pumpAndSettle();
    final wide = tester.getSize(find.byType(RollingText)).width;
    expect(wide, greaterThan(narrow + 10));
    await show(tester, '99.9');
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(RollingText)).width, narrow);
  });

  testWidgets('with reduced motion the number just changes', (tester) async {
    await show(tester, '75.0', still: true);
    await show(tester, '120.5', still: true);
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(find.bySemanticsLabel('120.5'), findsOneWidget);
  });
}
