import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/services/period_product_reminder_plan.dart';
import 'package:gymmane/services/period_product_timer.dart';

void main() {
  final started = DateTime(2025, 2, 1, 8);

  PeriodProductEvent event(
    String id,
    DateTime at,
    PeriodProductAction action, {
    double? fullness,
    String profileId = 'cup-1',
  }) => PeriodProductEvent(
    id: id,
    at: at,
    product: PeriodProduct.cup,
    action: action,
    fullnessPercent: fullness,
    profileId: profileId,
    profileName: profileId,
    profileCapacityMl: 30,
  );

  PeriodDayLog log(List<PeriodProductEvent> events, {PeriodDayLogSource source = PeriodDayLogSource.local}) =>
      PeriodDayLog(
        id: 'day-${events.first.id}',
        date: DateTime(2025, 2, 1),
        product: PeriodProduct.cup,
        productEvents: events,
        source: source,
      );

  PeriodProductTimerResult calculate(
    List<PeriodProductEvent> events, {
    required DateTime now,
    int? fallbackHours,
    int target = 80,
  }) => PeriodProductTimer.calculate(
    logs: [log(events)],
    now: now,
    targetFullnessPercent: target,
    fallbackIntervalHours: fallbackHours,
  );

  test('does not start from inspection alone and reports an explicit stop', () {
    final inspectionOnly = calculate([
      event('check', started, PeriodProductAction.checked, fullness: 20),
    ], now: started.add(const Duration(hours: 1)));
    expect(inspectionOnly.state, PeriodProductTimerState.none);

    final stopped = calculate([
      event('change', started, PeriodProductAction.changed),
      event('stop', started.add(const Duration(hours: 1)), PeriodProductAction.stopped),
    ], now: started.add(const Duration(hours: 2)));
    expect(stopped.state, PeriodProductTimerState.stopped);
    expect(stopped.dueAt, isNull);
  });

  test('uses the user fallback only when measured rates are insufficient', () {
    final result = calculate(
      [event('change', started, PeriodProductAction.changed)],
      now: started.add(const Duration(hours: 2)),
      fallbackHours: 4,
    );

    expect(result.state, PeriodProductTimerState.active);
    expect(result.source, PeriodProductTimerSource.fallback);
    expect(result.dueAt, started.add(const Duration(hours: 4)));
  });

  test('calculates a median-rate estimate without restarting on checks', () {
    final firstCheck = started.add(const Duration(hours: 1));
    final secondCheck = started.add(const Duration(hours: 2));
    final result = calculate([
      event('change', started, PeriodProductAction.changed),
      event('check-1', firstCheck, PeriodProductAction.checked, fullness: 20),
      event('check-2', secondCheck, PeriodProductAction.checked, fullness: 40),
    ], now: secondCheck);

    expect(result.state, PeriodProductTimerState.active);
    expect(result.source, PeriodProductTimerSource.modeled);
    expect(result.startedAt, started);
    expect(result.currentFullnessPercent, 40);
    expect(result.readingsUsed, 2);
    expect(result.dueAt, started.add(const Duration(hours: 4)));
  });

  test('a change starts a fresh interval while retaining compatible history', () {
    final changedAgain = started.add(const Duration(hours: 3));
    final lastCheck = started.add(const Duration(hours: 5));
    final result = calculate([
      event('change-1', started, PeriodProductAction.changed),
      event('check-1', started.add(const Duration(hours: 1)), PeriodProductAction.checked, fullness: 20),
      event('check-2', started.add(const Duration(hours: 2)), PeriodProductAction.checked, fullness: 40),
      event('change-2', changedAgain, PeriodProductAction.changed, fullness: 60),
      event('check-3', started.add(const Duration(hours: 4)), PeriodProductAction.checked, fullness: 10),
      event('check-4', lastCheck, PeriodProductAction.checked, fullness: 20),
    ], now: lastCheck);

    expect(result.startedAt, changedAgain);
    expect(result.currentFullnessPercent, 20);
    expect(result.dueAt, started.add(const Duration(hours: 8)));
  });

  test('stopping remains stopped even if an inspection is logged afterward', () {
    final result = calculate(
      [
        event('change', started, PeriodProductAction.changed),
        event('stop', started.add(const Duration(hours: 1)), PeriodProductAction.stopped),
        event('check', started.add(const Duration(hours: 2)), PeriodProductAction.checked, fullness: 50),
      ],
      now: started.add(const Duration(hours: 3)),
      fallbackHours: 4,
    );

    expect(result.state, PeriodProductTimerState.stopped);
    expect(result.dueAt, isNull);
  });

  test('ignores future, invalid, zero-duration, and different-profile readings', () {
    final result = calculate(
      [
        event('change', started, PeriodProductAction.changed),
        event('zero-time', started, PeriodProductAction.checked, fullness: 30),
        event(
          'invalid',
          started.add(const Duration(minutes: 30)),
          PeriodProductAction.checked,
          fullness: 120,
        ),
        event(
          'different-profile',
          started.add(const Duration(hours: 1)),
          PeriodProductAction.checked,
          fullness: 60,
          profileId: 'other-cup',
        ),
        event('future', started.add(const Duration(hours: 3)), PeriodProductAction.checked, fullness: 90),
      ],
      now: started.add(const Duration(hours: 2)),
      fallbackHours: 6,
    );

    expect(result.source, PeriodProductTimerSource.fallback);
    expect(result.dueAt, started.add(const Duration(hours: 6)));
  });

  test('reports overdue when the measured target time has passed', () {
    final result = calculate([
      event('change', started, PeriodProductAction.changed),
      event('check-1', started.add(const Duration(hours: 1)), PeriodProductAction.checked, fullness: 40),
      event('check-2', started.add(const Duration(hours: 2)), PeriodProductAction.checked, fullness: 80),
    ], now: started.add(const Duration(hours: 3)));

    expect(result.state, PeriodProductTimerState.overdue);
    expect(result.dueAt, started.add(const Duration(hours: 2)));
  });

  test('ignores Health Connect product events', () {
    final result = PeriodProductTimer.calculate(
      logs: [
        log([
          event('change', started, PeriodProductAction.changed),
        ], source: PeriodDayLogSource.healthConnect),
      ],
      now: started.add(const Duration(hours: 1)),
      targetFullnessPercent: 80,
    );

    expect(result.state, PeriodProductTimerState.none);
  });

  test('plans one pre-due reminder and at most one timely overdue follow-up', () {
    final now = started;
    final dueAt = now.add(const Duration(hours: 2));
    final futurePlan = PeriodProductReminderPlan.calculate(dueAt: dueAt, now: now, leadMinutes: 30);
    expect(futurePlan.preDueAt, dueAt.subtract(const Duration(minutes: 30)));
    expect(futurePlan.overdueAt, dueAt.add(const Duration(hours: 1)));

    final nearDuePlan = PeriodProductReminderPlan.calculate(
      dueAt: now.add(const Duration(minutes: 10)),
      now: now,
      leadMinutes: 30,
    );
    expect(nearDuePlan.preDueAt, now.add(const Duration(seconds: 1)));

    final overduePlan = PeriodProductReminderPlan.calculate(
      dueAt: now.subtract(const Duration(minutes: 20)),
      now: now,
      leadMinutes: 30,
    );
    expect(overduePlan.preDueAt, isNull);
    expect(overduePlan.overdueAt, now.add(const Duration(minutes: 40)));

    final oldPlan = PeriodProductReminderPlan.calculate(
      dueAt: now.subtract(const Duration(hours: 2)),
      now: now,
      leadMinutes: 30,
    );
    expect(oldPlan.preDueAt, isNull);
    expect(oldPlan.overdueAt, isNull);
  });
}
