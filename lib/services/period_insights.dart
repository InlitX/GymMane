import '../models/period.dart';
import '../models/workout.dart';

enum PeriodInsightMetric { dailyEnergy, dailySleep, workoutEnergy, workoutSleep, workoutStrain, workoutFeel }

class PeriodInsightBucket {
  const PeriodInsightBucket({required this.mean, required this.observations});

  final double mean;
  final int observations;
}

class PeriodInsightSeries {
  const PeriodInsightSeries({
    required this.byPhase,
    required this.byCycleDay,
    required this.observations,
    required this.unassignedPhaseObservations,
    required this.unassignedCycleDayObservations,
  });

  final Map<PeriodPhase, PeriodInsightBucket> byPhase;
  final Map<int, PeriodInsightBucket> byCycleDay;
  final int observations;
  final int unassignedPhaseObservations;
  final int unassignedCycleDayObservations;
}

class PeriodInsightsResult {
  const PeriodInsightsResult({
    required this.series,
    required this.loggedWellbeingDays,
    required this.ratedWorkoutSessions,
  });

  final Map<PeriodInsightMetric, PeriodInsightSeries> series;
  final int loggedWellbeingDays;
  final int ratedWorkoutSessions;

  bool get hasObservations => series.values.any((item) => item.observations > 0);

  PeriodInsightSeries forMetric(PeriodInsightMetric metric) => series[metric]!;
}

class PeriodInsights {
  const PeriodInsights._();

  static PeriodInsightsResult calculate({
    required Iterable<PeriodDayLog> dayLogs,
    required Iterable<LoggedSession> sessions,
    required PeriodPhase? Function(DateTime) phaseOn,
    required int? Function(DateTime) cycleDayOn,
  }) {
    final accumulators = {for (final metric in PeriodInsightMetric.values) metric: _MetricAccumulator()};
    final uniqueLogs = <DateTime, PeriodDayLog>{};
    for (final log in dayLogs) {
      if (log.source != PeriodDayLogSource.local) continue;
      final date = DateTime(log.date.year, log.date.month, log.date.day);
      uniqueLogs[date] = log;
    }

    final loggedDates = <DateTime>{};
    for (final entry in uniqueLogs.entries) {
      final date = entry.key;
      final log = entry.value;
      final phase = phaseOn(date);
      final cycleDay = cycleDayOn(date);
      if (log.energy != null) {
        loggedDates.add(date);
        accumulators[PeriodInsightMetric.dailyEnergy]!.add(log.energy!.toDouble(), phase, cycleDay);
      }
      if (log.sleep != null) {
        loggedDates.add(date);
        accumulators[PeriodInsightMetric.dailySleep]!.add(log.sleep!.toDouble(), phase, cycleDay);
      }
    }

    var ratedWorkoutSessions = 0;
    for (final session in sessions) {
      final date = session.day;
      final phase = phaseOn(date);
      final cycleDay = cycleDayOn(date);
      var hasRating = false;
      void add(PeriodInsightMetric metric, num? value) {
        if (value == null) return;
        hasRating = true;
        accumulators[metric]!.add(value.toDouble(), phase, cycleDay);
      }

      add(PeriodInsightMetric.workoutEnergy, session.energy);
      add(PeriodInsightMetric.workoutSleep, session.sleep);
      add(PeriodInsightMetric.workoutStrain, session.strain);
      add(PeriodInsightMetric.workoutFeel, session.stars);
      if (hasRating) ratedWorkoutSessions++;
    }

    return PeriodInsightsResult(
      series: {for (final entry in accumulators.entries) entry.key: entry.value.build()},
      loggedWellbeingDays: loggedDates.length,
      ratedWorkoutSessions: ratedWorkoutSessions,
    );
  }
}

class _MetricAccumulator {
  final Map<PeriodPhase, _Values> _phases = {};
  final Map<int, _Values> _cycleDays = {};
  int observations = 0;
  int unassignedPhaseObservations = 0;
  int unassignedCycleDayObservations = 0;

  void add(double value, PeriodPhase? phase, int? cycleDay) {
    observations++;
    if (phase == null) {
      unassignedPhaseObservations++;
    } else {
      (_phases[phase] ??= _Values()).add(value);
    }
    if (cycleDay == null || cycleDay < 1) {
      unassignedCycleDayObservations++;
    } else {
      (_cycleDays[cycleDay] ??= _Values()).add(value);
    }
  }

  PeriodInsightSeries build() => PeriodInsightSeries(
    byPhase: {for (final entry in _phases.entries) entry.key: entry.value.build()},
    byCycleDay: {for (final entry in _cycleDays.entries) entry.key: entry.value.build()},
    observations: observations,
    unassignedPhaseObservations: unassignedPhaseObservations,
    unassignedCycleDayObservations: unassignedCycleDayObservations,
  );
}

class _Values {
  double sum = 0;
  int count = 0;

  void add(double value) {
    sum += value;
    count++;
  }

  PeriodInsightBucket build() => PeriodInsightBucket(mean: sum / count, observations: count);
}
