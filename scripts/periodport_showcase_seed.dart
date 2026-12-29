import 'dart:convert';
import 'dart:io';

import 'package:gymmane/models/period.dart';
import 'package:gymmane/models/profile.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/period_product_timer.dart';

class _ExerciseSpec {
  const _ExerciseSpec(this.id, this.name, this.primary, this.weightKg, this.reps);

  final String id;
  final String name;
  final String primary;
  final double weightKg;
  final int reps;
}

const _gobletSquat = _ExerciseSpec('yn8yg1r', 'Dumbbell Goblet Squat', 'quads', 20, 10);
const _romanianDeadlift = _ExerciseSpec('nUwVh7b', 'Dumbbell Romanian Deadlift', 'hamstrings', 22, 10);
const _hipThrust = _ExerciseSpec('hip-thrust', 'Hip Thrust', 'glutes', 55, 10);
const _latPulldown = _ExerciseSpec('reverse-grip-lat-pulldown', 'Reverse-Grip Lat Pulldown', 'back', 30, 10);
const _singleArmBench = _ExerciseSpec(
  'single-arm-dumbbell-bench-press',
  'Single-Arm Dumbbell Bench Press',
  'chest',
  14,
  10,
);
const _rearDeltRow = _ExerciseSpec('cable-rear-delt-row', 'Cable Rear Delt Row', 'shoulders', 16, 12);

void main() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final firstDay = _addDays(today, -90);
  final currentCycleStart = _addDays(today, -2);
  final cycleStarts = [
    for (var cyclesBack = 4; cyclesBack >= 0; cyclesBack--) _addDays(currentCycleStart, -28 * cyclesBack),
  ];
  final cycles = [
    for (var index = 0; index < cycleStarts.length; index++)
      PeriodEntry(
        id: 'demo-cycle-${_dateKey(cycleStarts[index])}',
        startDate: cycleStarts[index],
        endDate: index == cycleStarts.length - 1 ? null : _addDays(cycleStarts[index], 4),
        cycleLength: 28,
        notes: 'Synthetic period-tracking demo record.',
      ),
  ];

  const dayPad = PeriodProductProfile(
    id: 'demo-pad-day-regular',
    product: PeriodProduct.pad,
    name: 'Day pad · regular absorbency',
    absorbency: PeriodProductAbsorbency.regular,
  );
  const nightPad = PeriodProductProfile(
    id: 'demo-pad-night-super',
    product: PeriodProduct.pad,
    name: 'Overnight pad · super absorbency',
    absorbency: PeriodProductAbsorbency.superAbsorbency,
  );

  var eventSequence = 0;
  final dailyLogs = <PeriodDayLog>[];
  var dayIndex = 0;
  for (var date = firstDay; !date.isAfter(today); date = _addDays(date, 1)) {
    final cycleIndex = _cycleIndexAt(cycleStarts, date);
    final cycleDay = _daysBetween(cycleStarts[cycleIndex], date) + 1;
    final phase = phaseForDay(cycleDay, cycleLength: 28, periodLength: 5);
    final inPeriod = cycleDay <= 5;
    final flow = inPeriod ? _flowFor(cycleDay, cycleIndex) : null;
    final energy = dayIndex % 11 == 3 ? null : _dailyEnergy(phase, cycleDay, dayIndex, cycleIndex);
    final sleep = dayIndex % 13 == 7 ? null : _dailySleep(phase, cycleDay, dayIndex, cycleIndex);
    final productEvents = <PeriodProductEvent>[];

    void addProductEvent(
      DateTime at,
      PeriodProductAction action, {
      PeriodProductProfile? profile,
      double? fullnessPercent,
    }) {
      if (at.isAfter(now)) return;
      productEvents.add(
        PeriodProductEvent(
          id: 'demo-product-event-${++eventSequence}',
          at: at,
          product: PeriodProduct.pad,
          action: action,
          fullnessPercent: fullnessPercent,
          profileId: profile?.id,
          profileName: profile?.name,
          profileAbsorbency: profile?.absorbency,
        ),
      );
    }

    if (inPeriod) {
      final checkAt = _sameDay(date, today)
          ? _currentReadingTime(now, date)
          : DateTime(date.year, date.month, date.day, 11, 30);
      final checkPercent = _dayPadReading(flow!, cycleIndex, cycleDay);
      final changePercent = (checkPercent + 24).clamp(0, 95).toDouble();

      if (cycleDay > 1) {
        final nightReading = (42 + (cycleIndex % 2) * 5 + cycleDay * 2).clamp(0, 90).toDouble();
        addProductEvent(
          DateTime(date.year, date.month, date.day, 6, 30),
          PeriodProductAction.checked,
          profile: nightPad,
          fullnessPercent: nightReading,
        );
      }
      addProductEvent(
        DateTime(date.year, date.month, date.day, 7),
        PeriodProductAction.changed,
        profile: dayPad,
        fullnessPercent: 0,
      );
      addProductEvent(checkAt, PeriodProductAction.checked, profile: dayPad, fullnessPercent: checkPercent);
      addProductEvent(
        DateTime(date.year, date.month, date.day, 16, 15),
        PeriodProductAction.changed,
        profile: dayPad,
        fullnessPercent: changePercent,
      );
      if (cycleDay < 5) {
        addProductEvent(
          DateTime(date.year, date.month, date.day, 21, 30),
          PeriodProductAction.changed,
          profile: nightPad,
        );
      } else {
        addProductEvent(DateTime(date.year, date.month, date.day, 20, 15), PeriodProductAction.stopped);
      }
    }

    final mucus = inPeriod ? null : _mucusFor(cycleDay);
    final note = _dayNote(date, today, cycleDay, inPeriod);
    if (energy != null || sleep != null || inPeriod || mucus != null || note.isNotEmpty) {
      dailyLogs.add(
        PeriodDayLog(
          id: 'demo-day-${_dateKey(date)}',
          date: date,
          flow: flow,
          clotLevel: inPeriod && cycleDay <= 2
              ? PeriodClotLevel.small
              : inPeriod
              ? PeriodClotLevel.none
              : null,
          painLevel: inPeriod ? _painFor(cycleDay, cycleIndex) : null,
          energy: energy,
          sleep: sleep,
          symptoms: inPeriod ? _symptomsFor(cycleDay, cycleIndex) : const [],
          cervicalMucus: mucus,
          product: inPeriod ? PeriodProduct.pad : null,
          productEvents: productEvents,
          notes: note,
        ),
      );
    }
    dayIndex++;
  }

  final sessions = <LoggedSession>[];
  var sessionIndex = 0;
  for (var date = firstDay; !date.isAfter(today); date = _addDays(date, 1)) {
    if (!const {DateTime.tuesday, DateTime.thursday, DateTime.saturday}.contains(date.weekday)) {
      continue;
    }
    final cycleIndex = _cycleIndexAt(cycleStarts, date);
    final cycleDay = _daysBetween(cycleStarts[cycleIndex], date) + 1;
    final phase = phaseForDay(cycleDay, cycleLength: 28, periodLength: 5);
    final periodDay = cycleDay <= 5;
    final loadFactor = _loadFactor(phase, cycleDay, sessionIndex);
    final progress = 1 + (sessionIndex ~/ 8) * 0.018;
    final specs = switch (date.weekday) {
      DateTime.tuesday => const [_gobletSquat, _romanianDeadlift, _hipThrust],
      DateTime.thursday => const [_singleArmBench, _latPulldown, _rearDeltRow],
      _ => const [_gobletSquat, _hipThrust, _singleArmBench, _latPulldown],
    };
    final workingSets = periodDay && cycleDay <= 2 ? 2 : 3;
    final exercises = [
      for (final spec in specs)
        _loggedExercise(spec, loadFactor * progress, workingSets, sessionIndex, periodDay),
    ];
    final workoutAt = _sameDay(date, today)
        ? now.subtract(const Duration(hours: 2))
        : DateTime(date.year, date.month, date.day, 18);
    final minutes = periodDay ? 38 + (cycleDay % 3) * 3 : 52 + sessionIndex % 3 * 5;
    final energy = sessionIndex % 11 == 4 ? null : _sessionEnergy(phase, cycleDay, sessionIndex);
    final sleep = sessionIndex % 9 == 5 ? null : _sessionSleep(phase, cycleDay, sessionIndex);
    sessions.add(
      LoggedSession(
        workoutAt,
        minutes * 60,
        exercises,
        name: switch (date.weekday) {
          DateTime.tuesday => 'Lower-body strength',
          DateTime.thursday => 'Upper-body strength',
          _ => 'Full-body strength',
        },
        sleep: sleep,
        energy: energy,
        stars: periodDay ? 3.5 : 4.0 + (sessionIndex % 3) * 0.5,
        strain: periodDay ? 2 + cycleDay % 2 : 3 + sessionIndex % 2,
        deload: periodDay && cycleDay <= 2,
      ),
    );
    sessionIndex++;
  }

  final profile = Profile(
    name: 'Maya (Demo)',
    sex: 'female',
    age: 32,
    heightCm: 166,
    weightKg: 63,
    activity: 1.55,
    weeklyGoal: 3,
    since: firstDay,
  );
  final periodJson = <String, dynamic>{
    'on': true,
    'showPeriodForecast': true,
    'showFertilityForecast': true,
    'productReminderOn': true,
    'productReminderLeadMinutes': 30,
    'productReminderTargetPercent': 75,
    'productFallbackIntervalHours': 12,
    'log': [for (final entry in cycles) entry.toJson()],
    'daily': [for (final log in dailyLogs) log.toJson()],
    'productProfiles': [dayPad.toJson(), nightPad.toJson()],
  };
  final backup = <String, dynamic>{
    'profile': profile.toJson(),
    'onboarded': true,
    'language': 'en',
    'theme': 'dark',
    'units': 'kg',
    'sessions': [for (final session in sessions) session.toJson()],
    'period': periodJson,
  };

  final encoded = const JsonEncoder.withIndent('  ').convert(backup);
  _validateRoundTrip(encoded, now, sessions.length, dailyLogs.length, eventSequence);

  final outputDirectory = Directory(
    '${Directory.current.path}${Platform.pathSeparator}artifacts'
    '${Platform.pathSeparator}period-port-showcase',
  )..createSync(recursive: true);
  final output = File('${outputDirectory.path}${Platform.pathSeparator}gymmane-periodport-demo.json');
  output.writeAsStringSync(encoded);
  final preferencesXml = File(
    '${outputDirectory.path}${Platform.pathSeparator}periodport-showcase-preferences.xml',
  );
  preferencesXml.writeAsStringSync(
    '<?xml version="1.0" encoding="utf-8" standalone="yes"?>\n'
    '<map><string name="flutter.gymmane_v1">'
    '${const HtmlEscape().convert(encoded)}'
    '</string></map>',
  );
  stdout.writeln('Created ${output.path}');
  stdout.writeln(
    'Validated ${sessions.length} workouts, ${dailyLogs.length} dated logs, '
    '$eventSequence pad events, and an active ${_dateKey(firstDay)}–${_dateKey(today)} timer demo.',
  );
}

void _validateRoundTrip(
  String encoded,
  DateTime now,
  int expectedSessions,
  int expectedLogs,
  int expectedEvents,
) {
  final decoded = jsonDecode(encoded) as Map<String, dynamic>;
  final period = decoded['period'] as Map<String, dynamic>;
  final logs = [
    for (final raw in period['daily'] as List) PeriodDayLog.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  final sessions = [
    for (final raw in decoded['sessions'] as List)
      LoggedSession.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  final events = logs.fold<int>(0, (total, log) => total + log.productEvents.length);
  if (sessions.length != expectedSessions || logs.length != expectedLogs || events != expectedEvents) {
    throw StateError('The generated backup did not round-trip its expected counts.');
  }
  if (sessions.any((session) => session.energy != null && (session.energy! < 1 || session.energy! > 5))) {
    throw StateError('A workout rating fell outside the 1–5 scale.');
  }
  if (logs.any(
    (log) =>
        (log.energy != null && (log.energy! < 1 || log.energy! > 5)) ||
        (log.sleep != null && (log.sleep! < 1 || log.sleep! > 5)),
  )) {
    throw StateError('A day-level rating fell outside the 1–5 scale.');
  }
  final timer = PeriodProductTimer.calculate(
    logs: logs,
    now: now,
    targetFullnessPercent: 75,
    fallbackIntervalHours: 12,
  );
  if (timer.dueAt == null || !timer.dueAt!.isAfter(now)) {
    throw StateError('The sample pad history did not produce a future check estimate.');
  }
}

LoggedExercise _loggedExercise(
  _ExerciseSpec spec,
  double loadFactor,
  int workingSets,
  int sessionIndex,
  bool lighterSession,
) {
  final weight = _nearestHalf(spec.weightKg * loadFactor);
  final effort = lighterSession ? 6.0 : 7.0 + (sessionIndex % 3) * 0.5;
  return LoggedExercise(spec.id, spec.name, spec.primary, [
    LoggedSet((spec.reps + 2).clamp(1, 20), _nearestHalf(weight * 0.55), kind: SetKind.warmup, rpe: 5),
    for (var set = 0; set < workingSets; set++)
      LoggedSet(set == workingSets - 1 ? spec.reps - 1 : spec.reps, weight, rpe: effort),
  ]);
}

PeriodFlow _flowFor(int cycleDay, int cycleIndex) => switch (cycleDay) {
  1 => cycleIndex.isEven ? PeriodFlow.heavy : PeriodFlow.medium,
  2 => PeriodFlow.heavy,
  3 => PeriodFlow.medium,
  4 => PeriodFlow.light,
  _ => PeriodFlow.spotting,
};

int _dailyEnergy(PeriodPhase phase, int cycleDay, int dayIndex, int cycleIndex) {
  final base = switch (phase) {
    PeriodPhase.menstrual => cycleDay <= 2 ? 2.6 : 3.0,
    PeriodPhase.follicular => 4.1,
    PeriodPhase.ovulatory => 4.4,
    PeriodPhase.luteal => cycleDay >= 23 ? 3.0 : 3.7,
  };
  return (base + ((dayIndex + cycleIndex * 2) % 3 - 1)).round().clamp(1, 5);
}

int _dailySleep(PeriodPhase phase, int cycleDay, int dayIndex, int cycleIndex) {
  final base = switch (phase) {
    PeriodPhase.menstrual => 3.2,
    PeriodPhase.follicular => 4.0,
    PeriodPhase.ovulatory => 3.8,
    PeriodPhase.luteal => cycleDay >= 23 ? 3.0 : 3.6,
  };
  return (base + ((dayIndex * 2 + cycleIndex) % 3 - 1)).round().clamp(1, 5);
}

int _sessionEnergy(PeriodPhase phase, int cycleDay, int sessionIndex) {
  final base = switch (phase) {
    PeriodPhase.menstrual => cycleDay <= 2 ? 2.5 : 3.0,
    PeriodPhase.follicular => 4.0,
    PeriodPhase.ovulatory => 4.5,
    PeriodPhase.luteal => cycleDay >= 23 ? 3.0 : 3.5,
  };
  return (base + (sessionIndex % 3 - 1)).round().clamp(1, 5);
}

int _sessionSleep(PeriodPhase phase, int cycleDay, int sessionIndex) {
  final base = switch (phase) {
    PeriodPhase.menstrual => 3.0,
    PeriodPhase.follicular => 4.0,
    PeriodPhase.ovulatory => 4.0,
    PeriodPhase.luteal => cycleDay >= 23 ? 3.0 : 3.5,
  };
  return (base + ((sessionIndex + 1) % 3 - 1)).round().clamp(1, 5);
}

double _loadFactor(PeriodPhase phase, int cycleDay, int sessionIndex) {
  if (phase == PeriodPhase.menstrual) return cycleDay <= 2 ? 0.86 : 0.94;
  if (phase == PeriodPhase.luteal && cycleDay >= 23) return 0.95;
  return 1;
}

double _dayPadReading(PeriodFlow flow, int cycleIndex, int cycleDay) {
  final base = switch (flow) {
    PeriodFlow.heavy => 56,
    PeriodFlow.medium => 38,
    PeriodFlow.light => 22,
    PeriodFlow.spotting => 10,
  };
  return (base + cycleIndex % 2 * 4 + cycleDay % 2 * 2).clamp(0, 90).toDouble();
}

int _painFor(int cycleDay, int cycleIndex) {
  final base = switch (cycleDay) {
    1 => 6,
    2 => 5,
    3 => 4,
    4 => 2,
    _ => 1,
  };
  return (base + cycleIndex % 3 - 1).clamp(0, 10);
}

List<String> _symptomsFor(int cycleDay, int cycleIndex) => switch (cycleDay) {
  1 => const ['cramps', 'fatigue', 'bloating'],
  2 => cycleIndex.isEven ? const ['cramps', 'fatigue', 'backPain'] : const ['cramps', 'fatigue', 'headache'],
  3 => const ['cramps', 'bloating'],
  4 => const ['fatigue'],
  _ => const [],
};

PeriodCervicalMucus? _mucusFor(int cycleDay) => switch (cycleDay) {
  6 || 7 => PeriodCervicalMucus.sticky,
  9 || 10 => PeriodCervicalMucus.creamy,
  12 => PeriodCervicalMucus.watery,
  13 || 14 => PeriodCervicalMucus.eggWhite,
  17 => PeriodCervicalMucus.creamy,
  _ => null,
};

String _dayNote(DateTime date, DateTime today, int cycleDay, bool inPeriod) {
  if (!inPeriod) return '';
  if (_sameDay(date, today)) {
    return 'Demo: overnight pad checked on waking; daytime pad changed and checked later.';
  }
  if (cycleDay == 1) {
    return 'Demo use: daytime pad checked and changed; overnight pad started in the evening.';
  }
  if (cycleDay == 5) {
    return 'Demo use: final daytime change recorded; product use stopped in the evening.';
  }
  return 'Demo use: overnight pad checked on waking; daytime pad changed after observed fullness.';
}

DateTime _currentReadingTime(DateTime now, DateTime date) {
  final candidate = now.subtract(const Duration(minutes: 30));
  final reading = DateTime(date.year, date.month, date.day, candidate.hour, candidate.minute);
  return reading.isBefore(DateTime(date.year, date.month, date.day, 7))
      ? DateTime(date.year, date.month, date.day, 10, 30)
      : reading;
}

int _cycleIndexAt(List<DateTime> starts, DateTime date) {
  for (var index = starts.length - 1; index >= 0; index--) {
    if (!starts[index].isAfter(date)) return index;
  }
  throw StateError('No cycle anchor exists for ${_dateKey(date)}.');
}

int _daysBetween(DateTime start, DateTime end) => DateTime.utc(
  end.year,
  end.month,
  end.day,
).difference(DateTime.utc(start.year, start.month, start.day)).inDays;

DateTime _addDays(DateTime value, int days) => DateTime(value.year, value.month, value.day + days);

bool _sameDay(DateTime first, DateTime second) =>
    first.year == second.year && first.month == second.month && first.day == second.day;

double _nearestHalf(double value) => (value * 2).round() / 2;

String _dateKey(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-'
    '${value.month.toString().padLeft(2, '0')}-'
    '${value.day.toString().padLeft(2, '0')}';
