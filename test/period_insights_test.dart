import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/period_insights.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final day1 = DateTime(2025, 2, 1);
  final day2 = DateTime(2025, 2, 2);

  PeriodInsightsResult insights({
    List<PeriodDayLog> logs = const [],
    List<LoggedSession> sessions = const [],
    PeriodPhase? Function(DateTime)? phaseForDate,
    int? Function(DateTime)? cycleDayForDate,
  }) => PeriodInsights.calculate(
    dayLogs: logs,
    sessions: sessions,
    phaseOn: phaseForDate ?? (date) => date.day == 1 ? PeriodPhase.menstrual : PeriodPhase.follicular,
    cycleDayOn: cycleDayForDate ?? (date) => date.day,
  );

  test('excludes missing values and counts unique wellbeing days', () {
    final result = insights(
      logs: [
        PeriodDayLog(id: 'day-1', date: day1, energy: 4),
        PeriodDayLog(id: 'day-2-old', date: day2, sleep: 5),
        PeriodDayLog(id: 'day-2', date: day2, energy: 2, sleep: 3),
      ],
    );
    final energy = result.forMetric(PeriodInsightMetric.dailyEnergy);
    final sleep = result.forMetric(PeriodInsightMetric.dailySleep);

    expect(result.loggedWellbeingDays, 2);
    expect(energy.observations, 2);
    expect(energy.byPhase[PeriodPhase.menstrual]?.mean, 4);
    expect(energy.byPhase[PeriodPhase.follicular]?.mean, 2);
    expect(sleep.observations, 1);
    expect(sleep.byPhase[PeriodPhase.follicular]?.mean, 3);
  });

  test('keeps multiple workout sessions separate from daily ratings', () {
    final result = insights(
      logs: [PeriodDayLog(id: 'day-1', date: day1, energy: 5)],
      sessions: [
        LoggedSession(day1, 0, [], energy: 2, sleep: 4, strain: 3, stars: 4.5),
        LoggedSession(day1.add(const Duration(hours: 2)), 0, [], energy: 4),
        LoggedSession(day2, 0, []),
      ],
    );
    final dailyEnergy = result.forMetric(PeriodInsightMetric.dailyEnergy);
    final workoutEnergy = result.forMetric(PeriodInsightMetric.workoutEnergy);
    final workoutFeel = result.forMetric(PeriodInsightMetric.workoutFeel);

    expect(result.loggedWellbeingDays, 1);
    expect(result.ratedWorkoutSessions, 2);
    expect(dailyEnergy.observations, 1);
    expect(dailyEnergy.byPhase[PeriodPhase.menstrual]?.mean, 5);
    expect(workoutEnergy.observations, 2);
    expect(workoutEnergy.byPhase[PeriodPhase.menstrual]?.mean, 3);
    expect(workoutEnergy.byPhase[PeriodPhase.menstrual]?.observations, 2);
    expect(workoutFeel.byPhase[PeriodPhase.menstrual]?.mean, 4.5);
  });

  test('retains cycle-day groupings and exposes unassigned observations', () {
    final result = insights(
      logs: [PeriodDayLog(id: 'day-1', date: day1, energy: 3)],
      sessions: [LoggedSession(day2, 0, [], energy: 4)],
      phaseForDate: (_) => null,
      cycleDayForDate: (date) => date == day1 ? 1 : null,
    );
    final daily = result.forMetric(PeriodInsightMetric.dailyEnergy);
    final workout = result.forMetric(PeriodInsightMetric.workoutEnergy);

    expect(daily.byPhase, isEmpty);
    expect(daily.byCycleDay[1]?.mean, 3);
    expect(daily.unassignedPhaseObservations, 1);
    expect(workout.byCycleDay, isEmpty);
    expect(workout.unassignedCycleDayObservations, 1);
  });

  test('does not use Health Connect records or invent values for empty metrics', () {
    final result = insights(
      logs: [PeriodDayLog(id: 'imported', date: day1, energy: 1, source: PeriodDayLogSource.healthConnect)],
    );

    expect(result.hasObservations, isFalse);
    expect(result.loggedWellbeingDays, 0);
    expect(result.forMetric(PeriodInsightMetric.dailyEnergy).observations, 0);
    expect(result.forMetric(PeriodInsightMetric.workoutStrain).byPhase, isEmpty);
  });

  testWidgets('Progress shows empty cycle insights with explanatory copy', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    fit.resetRoute('progress');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final card = find.byKey(const ValueKey('period-insights-card'));
    expect(card, findsOneWidget);
    await tester.ensureVisible(card);
    expect(find.text(t.periodInsightsNoData), findsOneWidget);
    expect(find.text(t.periodInsightsAssociationNote), findsOneWidget);
  });

  testWidgets('Progress charts label estimated phases and keep session counts distinct', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    final cycleStart = DateTime(2025, 1, 20);
    fit.periodEntries.add(PeriodEntry(id: 'cycle-1', startDate: cycleStart));
    fit.periodDayLogs.addAll([
      PeriodDayLog(id: 'day-1', date: day1, energy: 4, sleep: 3),
      PeriodDayLog(id: 'day-2', date: day2, energy: 2),
    ]);
    fit.sessions.add(LoggedSession(day1, 0, [], energy: 5, sleep: 4));
    fit.resetRoute('progress');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final chart = find.byKey(const ValueKey('period-insight-phase-chart'));
    await tester.ensureVisible(chart);
    expect(chart, findsOneWidget);
    expect(find.text(t.periodInsightsDailyDays(2)), findsOneWidget);
    expect(find.text(t.periodInsightsRatedSessions(1)), findsOneWidget);
    expect(find.text(t.periodInsightsLowSample), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('period-insight-axis-cycleDay')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-insight-cycle-day-chart')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('period-insights-card')));
    await tester.pumpAndSettle();
    final workoutMetric = find.byKey(const ValueKey('period-insight-metric-workoutEnergy'));
    await tester.ensureVisible(workoutMetric);
    await tester.tap(workoutMetric);
    await tester.pumpAndSettle();
    final sessionCount = find.text(t.periodInsightsWorkoutMetricCount(1));
    await tester.ensureVisible(sessionCount);
    expect(sessionCount, findsOneWidget);
  });
}
