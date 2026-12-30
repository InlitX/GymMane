import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/services/period_date_forecast.dart';

void main() {
  group('PeriodDateForecast', () {
    test('returns no forecast without a logged start', () {
      expect(
        PeriodDateForecast.nextWindow(entries: const [], fromDate: DateTime(2025, 1, 1)),
        isNull,
      );
    });

    test('uses the 28-day fallback and a logged completed duration', () {
      final forecast = PeriodDateForecast.nextWindow(
        entries: [PeriodEntry(id: 'logged', startDate: DateTime(2025, 1, 1), endDate: DateTime(2025, 1, 5))],
        fromDate: DateTime(2025, 1, 29),
      );

      expect(forecast, isNotNull);
      expect(forecast!.startDate, DateTime(2025, 1, 29));
      expect(forecast.endDate, DateTime(2025, 2, 2));
      expect(forecast.cycleLengthDays, 28);
      expect(forecast.periodDurationDays, 5);
      expect(forecast.usedCycleFallback, isTrue);
      expect(forecast.usedDurationFallback, isFalse);
    });

    test('uses logged cycle and duration history when available', () {
      final forecast = PeriodDateForecast.nextWindow(
        entries: [
          PeriodEntry(id: 'first', startDate: DateTime(2025, 1, 1), endDate: DateTime(2025, 1, 3)),
          PeriodEntry(id: 'second', startDate: DateTime(2025, 1, 31), endDate: DateTime(2025, 2, 3)),
        ],
        fromDate: DateTime(2025, 3, 2),
      );

      expect(forecast, isNotNull);
      expect(forecast!.startDate, DateTime(2025, 3, 2));
      expect(forecast.endDate, DateTime(2025, 3, 5));
      expect(forecast.cycleLengthDays, 30);
      expect(forecast.periodDurationDays, 4);
      expect(forecast.usedCycleFallback, isFalse);
      expect(forecast.usedDurationFallback, isFalse);
    });

    test('a new logged start supersedes the stale cycle estimate', () {
      final previousStart = DateTime(2025, 1, 1);
      final staleEstimatedStart = DateTime(2025, 1, 29);
      final actualStart = DateTime(2025, 1, 26);
      final previousEntry = PeriodEntry(
        id: 'previous',
        startDate: previousStart,
        endDate: DateTime(2025, 1, 5),
      );
      final actualEntry = PeriodEntry(id: 'actual', startDate: actualStart);

      final originalEstimate = PeriodDateForecast.nextWindow(
        entries: [previousEntry],
        fromDate: previousStart,
      );
      expect(originalEstimate!.startDate, staleEstimatedStart);

      final recalculated = PeriodDateForecast.nextWindow(
        entries: [previousEntry, actualEntry],
        fromDate: actualStart,
      );
      expect(recalculated!.startDate, DateTime(2025, 2, 20));
      expect(recalculated.startDate, isNot(staleEstimatedStart));
      expect(recalculated.cycleLengthDays, 25);

      final ongoing = PeriodDateForecast.ongoingWindow(
        entries: [previousEntry, actualEntry],
        fromDate: actualStart,
      );
      expect(ongoing!.startDate, actualStart);
      expect(ongoing.endDate, DateTime(2025, 1, 30));
      expect(ongoing.includes(staleEstimatedStart), isTrue);
    });

    test('estimates the remaining days of an open period from completed history', () {
      final start = DateTime(2025, 2, 1);
      final forecast = PeriodDateForecast.ongoingWindow(
        entries: [
          PeriodEntry(id: 'completed', startDate: DateTime(2025, 1, 1), endDate: DateTime(2025, 1, 4)),
          PeriodEntry(id: 'open', startDate: start),
        ],
        fromDate: DateTime(2025, 2, 2),
      );

      expect(forecast, isNotNull);
      expect(forecast!.startDate, start);
      expect(forecast.endDate, DateTime(2025, 2, 4));
      expect(forecast.periodDurationDays, 4);
      expect(forecast.usedDurationFallback, isFalse);
    });

    test('does not extend an open period past its estimated duration', () {
      final forecast = PeriodDateForecast.ongoingWindow(
        entries: [PeriodEntry(id: 'open', startDate: DateTime(2025, 1, 1))],
        fromDate: DateTime(2025, 1, 6),
      );

      expect(forecast, isNull);
    });

    test('advances missed estimates and treats the end date as inclusive', () {
      final forecast = PeriodDateForecast.nextWindow(
        entries: [PeriodEntry(id: 'logged', startDate: DateTime(2025, 1, 1), endDate: DateTime(2025, 1, 5))],
        fromDate: DateTime(2025, 2, 4),
      );

      expect(forecast, isNotNull);
      expect(forecast!.startDate, DateTime(2025, 2, 26));
      expect(forecast.endDate, DateTime(2025, 3, 2));
      expect(forecast.includes(DateTime(2025, 3, 2)), isTrue);
      expect(forecast.includes(DateTime(2025, 3, 3)), isFalse);
    });

    test('ignores future period starts as forecast history', () {
      final forecast = PeriodDateForecast.nextWindow(
        entries: [PeriodEntry(id: 'future', startDate: DateTime(2025, 1, 2))],
        fromDate: DateTime(2025, 1, 1),
      );

      expect(forecast, isNull);
    });
  });
}