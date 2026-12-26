import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/home_widget_views.dart';

void main() {
  Future<void> draw(WidgetTester tester, Widget view) async {
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: view),
    ));
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  testWidgets('the month widget draws every month and its ring lands on the day', (tester) async {
    for (var m = 1; m <= 12; m++) {
      final month = DateTime(2026, m);
      await draw(tester, MonthWidgetView(gc: GymColors.dark, month: month, done: List.filled(20, true)));
      final box = tester.getRect(find.byType(MonthWidgetView));
      final g = MonthWidgetView.geometry(month, box.size);
      for (final d in [1, 15, MonthWidgetView.daysOf(month)]) {
        final slot = g[7].toInt() + d - 1;
        final at = tester.getCenter(find.text('$d'));
        expect(at.dx - box.left, closeTo((g[0] + g[1] * (slot % 7)) * box.width, 0.6));
        expect(at.dy - box.top, closeTo((g[2] + g[3] * (slot ~/ 7)) * box.height, 0.6));
      }
    }
  });
}
