import '../models/period.dart';

enum PeriodProductTimerState { none, active, overdue, stopped }

enum PeriodProductTimerSource { none, modeled, fallback, insufficientData }

class PeriodProductTimerResult {
  const PeriodProductTimerResult({
    required this.state,
    this.source = PeriodProductTimerSource.none,
    this.startedAt,
    this.dueAt,
    this.currentFullnessPercent,
    this.readingsUsed = 0,
    this.profileName,
  });

  final PeriodProductTimerState state;
  final PeriodProductTimerSource source;
  final DateTime? startedAt;
  final DateTime? dueAt;
  final double? currentFullnessPercent;
  final int readingsUsed;
  final String? profileName;
}

class PeriodProductTimer {
  const PeriodProductTimer._();

  static PeriodProductTimerResult calculate({
    required Iterable<PeriodDayLog> logs,
    required DateTime now,
    required int targetFullnessPercent,
    int? fallbackIntervalHours,
  }) {
    final events = [
      for (final log in logs)
        if (log.source == PeriodDayLogSource.local) ...log.productEvents,
    ]..sort((a, b) => a.at.compareTo(b.at));
    final pastEvents = events.where((event) => !event.at.isAfter(now)).toList();
    if (pastEvents.isEmpty) {
      return const PeriodProductTimerResult(state: PeriodProductTimerState.none);
    }

    final rates = <_RateSample>[];
    PeriodProductEvent? runStart;
    PeriodProductEvent? lastReading;
    var stopped = false;

    for (final event in pastEvents) {
      switch (event.action) {
        case PeriodProductAction.checked:
          if (runStart == null || !_sameProfile(runStart, event) || !_validFullness(event.fullnessPercent)) {
            continue;
          }
          final previousAt = lastReading?.at ?? runStart.at;
          final previousFullness = lastReading?.fullnessPercent ?? 0.0;
          _addRate(
            rates,
            profile: runStart,
            previousAt: previousAt,
            previousFullness: previousFullness,
            reading: event,
          );
          lastReading = event;
          break;
        case PeriodProductAction.changed:
          if (runStart != null && _sameProfile(runStart, event) && _validFullness(event.fullnessPercent)) {
            _addRate(
              rates,
              profile: runStart,
              previousAt: lastReading?.at ?? runStart.at,
              previousFullness: lastReading?.fullnessPercent ?? 0.0,
              reading: event,
            );
          }
          runStart = event;
          lastReading = null;
          stopped = false;
          break;
        case PeriodProductAction.stopped:
          runStart = null;
          lastReading = null;
          stopped = true;
          break;
      }
    }

    if (runStart == null) {
      return PeriodProductTimerResult(
        state: stopped ? PeriodProductTimerState.stopped : PeriodProductTimerState.none,
      );
    }

    final currentRunRates = rates.where((sample) => _sameProfile(runStart!, sample.profile)).toList();
    final currentFullness = lastReading?.fullnessPercent;
    final target = targetFullnessPercent.clamp(1, 100).toDouble();
    DateTime? dueAt;
    var source = PeriodProductTimerSource.insufficientData;
    var readingsUsed = 0;

    if (currentRunRates.length >= 2) {
      currentRunRates.sort((a, b) => a.at.compareTo(b.at));
      final recentRates = currentRunRates.length > 5
          ? currentRunRates.sublist(currentRunRates.length - 5)
          : currentRunRates;
      final sortedRates = recentRates.map((sample) => sample.percentPerHour).toList()..sort();
      final middle = sortedRates.length ~/ 2;
      final medianRate = sortedRates.length.isOdd
          ? sortedRates[middle]
          : (sortedRates[middle - 1] + sortedRates[middle]) / 2;
      if (medianRate.isFinite && medianRate > 0) {
        final latestAt = lastReading?.at ?? runStart.at;
        final latestPercent = currentFullness ?? 0.0;
        final hoursRemaining = (target - latestPercent).clamp(0, 100) / medianRate;
        dueAt = latestAt.add(
          Duration(milliseconds: (hoursRemaining * Duration(hours: 1).inMilliseconds).round()),
        );
        source = PeriodProductTimerSource.modeled;
        readingsUsed = recentRates.length;
      }
    }

    if (dueAt == null && fallbackIntervalHours != null && fallbackIntervalHours > 0) {
      dueAt = runStart.at.add(Duration(hours: fallbackIntervalHours));
      source = PeriodProductTimerSource.fallback;
    }

    return PeriodProductTimerResult(
      state: dueAt != null && !dueAt.isAfter(now)
          ? PeriodProductTimerState.overdue
          : PeriodProductTimerState.active,
      source: source,
      startedAt: runStart.at,
      dueAt: dueAt,
      currentFullnessPercent: currentFullness,
      readingsUsed: readingsUsed,
      profileName: runStart.profileName,
    );
  }

  static void _addRate(
    List<_RateSample> rates, {
    required PeriodProductEvent profile,
    required DateTime previousAt,
    required double previousFullness,
    required PeriodProductEvent reading,
  }) {
    final nextFullness = reading.fullnessPercent;
    if (nextFullness == null || !_validFullness(nextFullness)) return;
    final elapsed = reading.at.difference(previousAt).inMilliseconds;
    final change = nextFullness - previousFullness;
    if (elapsed <= 0 || change <= 0) return;
    final rate = change / (elapsed / Duration(hours: 1).inMilliseconds);
    if (!rate.isFinite || rate <= 0) return;
    rates.add(_RateSample(profile: profile, at: reading.at, percentPerHour: rate));
  }

  static bool _validFullness(double? value) => value != null && value.isFinite && value >= 0 && value <= 100;

  static bool _sameProfile(PeriodProductEvent a, PeriodProductEvent b) {
    if (a.product != b.product) return false;
    if (a.profileId != null || b.profileId != null) {
      return a.profileId == b.profileId;
    }
    return a.profileName == b.profileName &&
        a.profileCapacityMl == b.profileCapacityMl &&
        a.profileAbsorbency == b.profileAbsorbency;
  }
}

class _RateSample {
  const _RateSample({required this.profile, required this.at, required this.percentPerHour});

  final PeriodProductEvent profile;
  final DateTime at;
  final double percentPerHour;
}
