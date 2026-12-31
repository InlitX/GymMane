import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/widgets/entrance.dart';
import 'package:gymmane/widgets/rolling_text.dart';

void main() {
  Future<void> show(WidgetTester tester, String text, {bool still = false}) => tester.pumpWidget(MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: RollIn(text, style: const TextStyle(fontSize: 28))),
        ),
      ));

  String shown(WidgetTester tester) => tester.widget<RollingText>(find.byType(RollingText)).text;

  testWidgets('figures arrive without a hard edge and keep their width', (tester) async {
    for (final text in ['596', '1.035', '114,8', '0,4', '7', '1:05']) {
      await tester.pumpWidget(const SizedBox());
      await show(tester, text);
      final width = tester.getSize(find.byType(RollingText)).width;
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        expect(shown(tester).length, text.length);
        expect(find.byType(ClipRect), findsNothing);
      }
      await tester.pumpAndSettle();
      expect(shown(tester), text);
      expect(tester.getSize(find.byType(RollingText)).width, width);
      expect(find.bySemanticsLabel(text), findsOneWidget);
    }
  });

  testWidgets('a new value replaces the old one', (tester) async {
    await show(tester, '12');
    await tester.pumpAndSettle();
    await show(tester, '134');
    await tester.pumpAndSettle();
    expect(shown(tester), '134');
  });

  testWidgets('no figure or reduced motion shows the text at once', (tester) async {
    await show(tester, '—');
    expect(shown(tester), '—');
    await tester.pumpWidget(const SizedBox());
    await show(tester, '596', still: true);
    expect(shown(tester), '596');
  });
}
