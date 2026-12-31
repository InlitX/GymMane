import '../models/period.dart';

class PeriodForecastWindow {
  const PeriodForecastWindow({
    required this.startDate,
    required this.endDate,
    required this.cycleLengthDays,
    required this.periodDurationDays,
    required this.usedCycleFallback,
    required this.usedDurationFallback,
  });

  final DateTime startDate;
  final DateTime endDate;
  final int cycleLengthDays;
  final int periodDurationDays;
  final bool usedCycleFallback;
  final bool usedDurationFallback;

  bool includes(DateTime date) {
    final day = _dateOnly(date);
    return !day.isBefore(startDate) && !day.isAfter(endDate);
  }
}

class PeriodDateForecast {
  static const fallbackCycleLengthDays = 28;
  static const fallbackPeriodDurationDays = 5;

  static PeriodForecastWindow? ongoingWindow({required Iterable<PeriodEntry> entries, DateTime? fromDate}) {
    final referenceDate = _dateOnly(fromDate ?? DateTime.now());
    final openEntries =
        entries
            .where((entry) => entry.endDate == null && !_dateOnly(entry.startDate).isAfter(referenceDate))
            .toList()
          ..sort((first, second) => first.startDate.compareTo(second.startDate));
    if (openEntries.isEmpty) return null;

    final completedDurations = <int>[];
    final starts = <DateTime>{};
    for (final entry in entries) {
      final start = _dateOnly(entry.startDate);
      if (!start.isAfter(referenceDate)) starts.add(start);
      final endDate = entry.endDate;
      if (endDate == null) continue;
      final end = _dateOnly(endDate);
      if (start.isAfter(referenceDate) || end.isAfter(referenceDate) || end.isBefore(start)) continue;
      completedDurations.add(_daysBetween(start, end) + 1);
    }

    final usedDurationFallback = completedDurations.isEmpty;
    final periodDurationDays = usedDurationFallback
        ? fallbackPeriodDurationDays
        : (completedDurations.reduce((sum, days) => sum + days) / completedDurations.length)
              .round()
              .clamp(1, 366)
              .toInt();
    final orderedStarts = starts.toList()..sort();
    final intervals = <int>[];
    for (var index = 1; index < orderedStarts.length; index++) {
      final days = _daysBetween(orderedStarts[index - 1], orderedStarts[index]);
      if (days > 0) intervals.add(days);
    }
    final usedCycleFallback = intervals.isEmpty;
    final cycleLengthDays = usedCycleFallback
        ? fallbackCycleLengthDays
        : (intervals.reduce((sum, days) => sum + days) / intervals.length).round().clamp(1, 366).toInt();

    final startDate = _dateOnly(openEntries.last.startDate);
    final endDate = _addDays(startDate, periodDurationDays - 1);
    if (endDate.isBefore(referenceDate)) return null;

    return PeriodForecastWindow(
      startDate: startDate,
      endDate: endDate,
      cycleLengthDays: cycleLengthDays,
      periodDurationDays: periodDurationDays,
      usedCycleFallback: usedCycleFallback,
      usedDurationFallback: usedDurationFallback,
    );
  }

  static PeriodForecastWindow? nextWindow({required Iterable<PeriodEntry> entries, DateTime? fromDate}) {
    final referenceDate = _dateOnly(fromDate ?? DateTime.now());
    final starts = <DateTime>{};
    final durations = <int>[];

    for (final entry in entries) {
      final start = _dateOnly(entry.startDate);
      if (!start.isAfter(referenceDate)) starts.add(start);

      final endDate = entry.endDate;
      if (endDate == null) continue;
      final end = _dateOnly(endDate);
      if (start.isAfter(referenceDate) || end.isAfter(referenceDate) || end.isBefore(start)) continue;
      durations.add(_daysBetween(start, end) + 1);
    }

    if (starts.isEmpty) return null;
    final orderedStarts = starts.toList()..sort();
    final intervals = <int>[];
    for (var index = 1; index < orderedStarts.length; index++) {
      final days = _daysBetween(orderedStarts[index - 1], orderedStarts[index]);
      if (days > 0) intervals.add(days);
    }

    final usedCycleFallback = intervals.isEmpty;
    final cycleLengthDays = usedCycleFallback
        ? fallbackCycleLengthDays
        : (intervals.reduce((sum, days) => sum + days) / intervals.length).round().clamp(1, 366).toInt();
    final usedDurationFallback = durations.isEmpty;
    final periodDurationDays = usedDurationFallback
        ? fallbackPeriodDurationDays
        : (durations.reduce((sum, days) => sum + days) / durations.length).round().clamp(1, 366).toInt();

    var startDate = _addDays(orderedStarts.last, cycleLengthDays);
    var endDate = _addDays(startDate, periodDurationDays - 1);
    if (endDate.isBefore(referenceDate)) {
      final missedDays = _daysBetween(endDate, referenceDate);
      final cyclesToAdvance = (missedDays / cycleLengthDays).ceil();
      startDate = _addDays(startDate, cycleLengthDays * cyclesToAdvance);
      endDate = _addDays(startDate, periodDurationDays - 1);
    }

    return PeriodForecastWindow(
      startDate: startDate,
      endDate: endDate,
      cycleLengthDays: cycleLengthDays,
      periodDurationDays: periodDurationDays,
      usedCycleFallback: usedCycleFallback,
      usedDurationFallback: usedDurationFallback,
    );
  }

  static PeriodForecastWindow? forDate({required Iterable<PeriodEntry> entries, required DateTime date}) {
    final window = nextWindow(entries: entries, fromDate: date);
    return window != null && window.includes(date) ? window : null;
  }
}

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

DateTime _addDays(DateTime date, int days) => DateTime(date.year, date.month, date.day + days);

int _daysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day).difference(DateTime.utc(from.year, from.month, from.day)).inDays;