import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/state/fit_state.dart';

void main() {
  group('period record serialization', () {
    test('keeps the existing compact cycle schema', () {
      final entry = PeriodEntry(
        id: 'cycle-1',
        startDate: DateTime(2025, 2, 1, 15),
        endDate: DateTime(2025, 2, 5, 10),
        cycleLength: 28,
        notes: 'Notes',
        symptoms: const ['cramps'],
      );

      final json = entry.toJson();
      expect(json, {
        'id': 'cycle-1',
        's': '2025-02-01',
        'e': '2025-02-05',
        'c': 28,
        'n': 'Notes',
        'sy': ['cramps'],
      });
      expect(PeriodEntry.fromJson(json).toJson(), json);
    });

    test('round trips detailed daily logs and product events', () {
      final log = PeriodDayLog(
        id: 'day-1',
        date: DateTime(2025, 2, 2, 9),
        flow: PeriodFlow.medium,
        clotLevel: PeriodClotLevel.small,
        painLevel: 3,
        symptoms: const ['cramps', 'fatigue'],
        cervicalMucus: PeriodCervicalMucus.creamy,
        product: PeriodProduct.cup,
        productEvents: [
          PeriodProductEvent(
            id: 'event-1',
            at: DateTime(2025, 2, 2, 12),
            product: PeriodProduct.cup,
            action: PeriodProductAction.changed,
          ),
        ],
        notes: 'Optional note',
      );

      expect(PeriodDayLog.fromJson(log.toJson()).toJson(), log.toJson());
    });
  });

  test('estimates cycle phases using the supplied cycle and period lengths', () {
    expect(phaseForDay(1), PeriodPhase.menstrual);
    expect(phaseForDay(7), PeriodPhase.follicular);
    expect(phaseForDay(14), PeriodPhase.ovulatory);
    expect(phaseForDay(20), PeriodPhase.luteal);
    expect(phaseForDay(6, periodLength: 6), PeriodPhase.menstrual);
  });

  test('keeps records while tracking is off and defaults to opt-in', () {
    final state = FitState();
    final entry = PeriodEntry(
      id: 'cycle-1',
      startDate: DateTime(2025, 2, 1),
      endDate: DateTime(2025, 2, 5),
    );

    expect(state.periodTrackingEnabled, isFalse);
    state.loadPeriod({
      'on': false,
      'log': [entry.toJson()],
    });

    expect(state.periodTrackingEnabled, isFalse);
    expect(state.periodEntries.single.id, entry.id);
    expect(state.periodJson(), {'log': [entry.toJson()]});
  });

  test('imports Health Connect periods idempotently and skips overlaps', () {
    final state = FitState();
    final start = DateTime(2025, 2, 1);
    final end = DateTime(2025, 2, 5);
    final record = HealthPeriodRecord(
      id: 'hc-1',
      start: start.toUtc(),
      end: end.toUtc(),
    );

    expect(state.importHealthConnectPeriods([record]), isTrue);
    expect(state.periodEntries, hasLength(1));
    expect(state.periodEntries.single.id, 'hc-period-hc-1');
    expect(state.periodEntries.single.startDate, start);
    expect(state.periodEntries.single.endDate, end.subtract(const Duration(days: 1)));
    expect(state.importHealthConnectPeriods([record]), isFalse);
    expect(
      state.importHealthConnectPeriods([
        HealthPeriodRecord(
          id: 'hc-overlap',
          start: DateTime(2025, 2, 3).toUtc(),
          end: DateTime(2025, 2, 7).toUtc(),
        ),
      ]),
      isFalse,
    );
    expect(state.periodEntries, hasLength(1));
  });

  test('imports Health Connect daily details idempotently', () {
    final state = FitState();
    final details = [
      HealthPeriodDetailRecord(
        id: 'flow-1',
        date: DateTime.utc(2025, 2, 1),
        kind: 'flow',
        value: 'heavy',
      ),
      HealthPeriodDetailRecord(
        id: 'mucus-1',
        date: DateTime.utc(2025, 2, 1),
        kind: 'cervicalMucus',
        value: 'watery',
      ),
    ];

    expect(state.importHealthConnectPeriodDetails(details), isTrue);
    expect(state.periodDayLogs, hasLength(2));
    expect(state.importHealthConnectPeriodDetails(details), isFalse);
    expect(state.periodDayLogs, hasLength(2));
  });
}