import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/period_workout_insights.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/period_workout_insights_card.dart';

void main() {
  final periodDate = DateTime(2026, 1, 3);

  LoggedSession liftingSession(
    DateTime date, {
    required int reps,
    required double weight,
    int duration = 3600,
  }) => LoggedSession(date.add(const Duration(hours: 10)), duration, [
    LoggedExercise('lift', 'Lift', 'legs', [LoggedSet(reps, weight)]),
  ]);

  test('compares lifting sessions by logged period date with separate session/day counts', () {
    final insights = PeriodWorkoutInsights.calculate(
      sessions: [
        liftingSession(periodDate, reps: 5, weight: 100),
        liftingSession(periodDate, reps: 8, weight: 50, duration: 5400),
        liftingSession(periodDate.add(const Duration(days: 1)), reps: 6, weight: 60),
        LoggedSession(periodDate, 1800, const []),
      ],
      isPeriodDay: (date) => date == periodDate,
    );

    final onPeriod = insights.onLoggedPeriodDates;
    final other = insights.onOtherWorkoutDates;
    expect(onPeriod.sessions, 2);
    expect(onPeriod.workoutDays, 1);
    expect(onPeriod.averageVolume!.average, 450);
    expect(onPeriod.averageVolume!.observations, 2);
    expect(onPeriod.averageWorkingSets!.average, 1);
    expect(onPeriod.averageDurationMinutes!.average, 75);
    expect(other.sessions, 1);
    expect(other.workoutDays, 1);
    expect(other.averageVolume!.average, 360);
  });

  testWidgets('comparison card displays observed counts and the association caveat', (tester) async {
    final insights = PeriodWorkoutInsights.calculate(
      sessions: [liftingSession(periodDate, reps: 5, weight: 100)],
      isPeriodDay: (date) => date == periodDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(body: PeriodWorkoutInsightsCard(insights: insights)),
      ),
    );

    expect(find.byKey(const ValueKey('period-workout-insights-card')), findsOneWidget);
    expect(find.textContaining('sessions'), findsWidgets);
    expect(find.textContaining('not evidence that your period caused'), findsOneWidget);
    expect(find.textContaining('average workout volume'), findsOneWidget);
  });

  testWidgets('keeps other workout observations visible without period-date sessions', (tester) async {
    final insights = PeriodWorkoutInsights.calculate(
      sessions: [liftingSession(periodDate.add(const Duration(days: 1)), reps: 6, weight: 60)],
      isPeriodDay: (date) => date == periodDate,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(body: PeriodWorkoutInsightsCard(insights: insights)),
      ),
    );

    expect(find.text('Other workout dates'), findsOneWidget);
    expect(find.text('—'), findsWidgets);
  });
}
