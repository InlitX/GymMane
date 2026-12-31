import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/period_date_screen.dart';
import 'package:gymmane/services/period_date_forecast.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
  });

  setUp(() {
    fit.loadPeriod(null);
    fit.setPeriodTrackingEnabled(true);
  });

  testWidgets('calendar marks logged period dates and shows only date tracking controls', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day - 2);
    final end = DateTime(today.year, today.month, today.day - 1);
    fit.addPeriodEntry(startDate: start, endDate: end);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    String key(DateTime date) =>
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    expect(find.byKey(ValueKey('period-date-marker-${key(start)}')), findsOneWidget);
    expect(find.byKey(ValueKey('period-date-marker-${key(end)}')), findsOneWidget);
    expect(find.byKey(ValueKey('period-date-marker-${key(today)}')), findsNothing);
    expect(find.byKey(const ValueKey('period-product-editor')), findsNothing);
    expect(find.byKey(const ValueKey('period-daily-wellbeing')), findsNothing);
    expect(find.byKey(const ValueKey('period-selected-date')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(t.periodLegendLogged)), findsWidgets);
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('unmarked dates before an open period are not reported as recorded', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final today = DateTime.now();
    final closedStart = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 28));
    final closedEnd = closedStart.add(const Duration(days: 4));
    final unmarkedDate = closedEnd.add(const Duration(days: 1));
    fit.addPeriodEntry(startDate: closedStart, endDate: closedEnd);
    fit.addPeriodEntry(startDate: today);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    String key(DateTime date) =>
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    expect(find.byKey(ValueKey('period-date-marker-${key(closedStart)}')), findsOneWidget);
    expect(find.byKey(ValueKey('period-date-marker-${key(closedEnd)}')), findsOneWidget);
    expect(find.byKey(ValueKey('period-date-marker-${key(unmarkedDate)}')), findsNothing);
    await tester.tap(find.byKey(ValueKey('period-date-${key(unmarkedDate)}')));
    await tester.pumpAndSettle();
    expect(find.text(t.periodAlreadyRecorded), findsNothing);
    expect(find.byKey(const ValueKey('period-start')), findsNothing);

    await tester.tap(find.byKey(ValueKey('period-date-${key(closedStart)}')));
    await tester.pumpAndSettle();
    expect(find.text(t.periodAlreadyRecorded), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('period-date-${key(today)}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-end')), findsOneWidget);
  });

  testWidgets('forecast marks the estimated remaining days after an open period starts', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);
    fit.addPeriodEntry(startDate: start);
    fit.setPeriodForecastEnabled(true);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    String key(DateTime date) =>
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    expect(find.byKey(ValueKey('period-date-marker-${key(start)}')), findsOneWidget);
    for (var offset = 1; offset < PeriodDateForecast.fallbackPeriodDurationDays; offset++) {
      final date = start.add(Duration(days: offset));
      expect(find.byKey(ValueKey('period-date-forecast-${key(date)}')), findsOneWidget);
    }
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('a newly logged start replaces the stale cycle estimate on the calendar', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final now = DateTime.now();
    final actualStart = DateTime(now.year, now.month, now.day);
    final previousStart = actualStart.subtract(const Duration(days: 23));
    final previousEnd = previousStart.add(const Duration(days: 4));
    final staleEstimatedStart = previousStart.add(const Duration(days: 28));
    final recalculatedStart = actualStart.add(const Duration(days: 23));

    fit.addPeriodEntry(startDate: previousStart, endDate: previousEnd);
    fit.addPeriodEntry(startDate: actualStart);
    fit.setPeriodForecastEnabled(true);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    String key(DateTime date) =>
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    expect(find.byKey(ValueKey('period-date-marker-${key(actualStart)}')), findsOneWidget);
    expect(find.byKey(ValueKey('period-date-forecast-${key(staleEstimatedStart)}')), findsNothing);

    if (recalculatedStart.month != actualStart.month || recalculatedStart.year != actualStart.year) {
      await tester.tap(find.byKey(const ValueKey('period-month-next')));
      await tester.pumpAndSettle();
    }
    expect(find.byKey(ValueKey('period-date-forecast-${key(recalculatedStart)}')), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
  });
}
