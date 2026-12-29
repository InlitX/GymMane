import '../models/workout.dart';

class PeriodWorkoutMetricSummary {
  const PeriodWorkoutMetricSummary({required this.average, required this.observations});

  final double average;
  final int observations;
}

class PeriodWorkoutGroup {
  const PeriodWorkoutGroup({
    required this.sessions,
    required this.workoutDays,
    required this.averageVolume,
    required this.averageWorkingSets,
    required this.averageDurationMinutes,
  });

  final int sessions;
  final int workoutDays;
  final PeriodWorkoutMetricSummary? averageVolume;
  final PeriodWorkoutMetricSummary? averageWorkingSets;
  final PeriodWorkoutMetricSummary? averageDurationMinutes;
}

class PeriodWorkoutInsights {
  const PeriodWorkoutInsights({required this.onLoggedPeriodDates, required this.onOtherWorkoutDates});

  final PeriodWorkoutGroup onLoggedPeriodDates;
  final PeriodWorkoutGroup onOtherWorkoutDates;

  static PeriodWorkoutInsights calculate({
    required Iterable<LoggedSession> sessions,
    required bool Function(DateTime date) isPeriodDay,
  }) {
    final period = _PeriodWorkoutGroupAccumulator();
    final other = _PeriodWorkoutGroupAccumulator();
    for (final session in sessions) {
      if (session.setCount == 0) continue;
      final date = DateTime(session.day.year, session.day.month, session.day.day);
      (isPeriodDay(date) ? period : other).add(session);
    }
    return PeriodWorkoutInsights(onLoggedPeriodDates: period.build(), onOtherWorkoutDates: other.build());
  }
}

class _PeriodWorkoutGroupAccumulator {
  final Set<DateTime> _dates = {};
  final _AverageAccumulator _volume = _AverageAccumulator();
  final _AverageAccumulator _sets = _AverageAccumulator();
  final _AverageAccumulator _duration = _AverageAccumulator();
  int _sessions = 0;

  void add(LoggedSession session) {
    _sessions++;
    _dates.add(DateTime(session.day.year, session.day.month, session.day.day));
    if (session.volume > 0) _volume.add(session.volume);
    if (session.setCount > 0) _sets.add(session.setCount.toDouble());
    if (session.durationSec > 0) _duration.add(session.durationSec / 60);
  }

  PeriodWorkoutGroup build() => PeriodWorkoutGroup(
    sessions: _sessions,
    workoutDays: _dates.length,
    averageVolume: _volume.summary,
    averageWorkingSets: _sets.summary,
    averageDurationMinutes: _duration.summary,
  );
}

class _AverageAccumulator {
  double _sum = 0;
  int _count = 0;

  void add(double value) {
    _sum += value;
    _count++;
  }

  PeriodWorkoutMetricSummary? get summary =>
      _count == 0 ? null : PeriodWorkoutMetricSummary(average: _sum / _count, observations: _count);
}
