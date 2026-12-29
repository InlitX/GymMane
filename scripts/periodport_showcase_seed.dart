import 'dart:convert';
import 'dart:io';

import 'package:gymmane/models/period.dart';
import 'package:gymmane/models/profile.dart';
import 'package:gymmane/models/workout.dart';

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
  final today = _dateOnly(now);
  final firstDay = today.subtract(const Duration(days: 90));
  final latestStart = today.subtract(const Duration(days: 2));
  final cycleStarts = [
    for (var cyclesBack = 4; cyclesBack >= 0; cyclesBack--)
      latestStart.subtract(Duration(days: 28 * cyclesBack)),
  ];
  final periods = [
    for (var index = 0; index < cycleStarts.length; index++)
      PeriodEntry(
        id: 'demo-period-${_dateKey(cycleStarts[index])}',
        startDate: cycleStarts[index],
        endDate: index == cycleStarts.length - 1 ? null : cycleStarts[index].add(const Duration(days: 4)),
      ),
  ];

  final sessions = <LoggedSession>[];
  var sessionIndex = 0;
  for (var date = firstDay; !date.isAfter(today); date = date.add(const Duration(days: 1))) {
    if (!const {DateTime.tuesday, DateTime.thursday, DateTime.saturday}.contains(date.weekday)) continue;

    final cycleDay = _cycleDayAt(cycleStarts, date);
    final periodDay = _isPeriodDay(date, periods);
    final loadFactor = periodDay ? (cycleDay <= 2 ? 0.86 : 0.94) : 1.0;
    final progress = 1 + (sessionIndex ~/ 8) * 0.018;
    final specs = switch (date.weekday) {
      DateTime.tuesday => const [_gobletSquat, _romanianDeadlift, _hipThrust],
      DateTime.thursday => const [_singleArmBench, _latPulldown, _rearDeltRow],
      _ => const [_gobletSquat, _hipThrust, _singleArmBench, _latPulldown],
    };
    final workingSets = periodDay && cycleDay <= 2 ? 2 : 3;
    final exercises = [
      for (final spec in specs)
        _loggedExercise(spec, loadFactor * progress, workingSets, sessionIndex, periodDay && cycleDay <= 2),
    ];
    final workoutAt = date == today
        ? now.subtract(const Duration(hours: 2))
        : DateTime(date.year, date.month, date.day, 18);
    final minutes = periodDay ? 38 + cycleDay % 3 * 3 : 52 + sessionIndex % 3 * 5;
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
        sleep: 2 + (sessionIndex + 1) % 4,
        energy: 3 + sessionIndex % 3,
        stars: periodDay ? 3.5 : 4.0 + sessionIndex % 3 * 0.5,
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
  final backup = <String, dynamic>{
    'profile': profile.toJson(),
    'onboarded': true,
    'language': 'en',
    'theme': 'dark',
    'units': 'kg',
    'sessions': [for (final session in sessions) session.toJson()],
    'period': {
      'on': true,
      'log': [for (final entry in periods) entry.toJson()],
    },
  };

  final encoded = const JsonEncoder.withIndent('  ').convert(backup);
  _validateRoundTrip(encoded, sessions.length, periods.length, periods);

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
  stdout.writeln('Validated ${sessions.length} workouts and ${periods.length} period date ranges.');
}

void _validateRoundTrip(
  String encoded,
  int expectedSessions,
  int expectedPeriods,
  List<PeriodEntry> periods,
) {
  final decoded = jsonDecode(encoded) as Map<String, dynamic>;
  final period = decoded['period'] as Map<String, dynamic>;
  final sessions = [
    for (final raw in decoded['sessions'] as List)
      LoggedSession.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  final restoredPeriods = [
    for (final raw in period['log'] as List) PeriodEntry.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  if (sessions.length != expectedSessions || restoredPeriods.length != expectedPeriods) {
    throw StateError('The generated backup did not round-trip its expected counts.');
  }
  if (period.keys.toSet().difference({'on', 'log'}).isNotEmpty) {
    throw StateError('The period backup contains out-of-scope fields.');
  }
  if (!sessions.any((session) => _isPeriodDay(session.day, restoredPeriods)) ||
      !sessions.any((session) => !_isPeriodDay(session.day, restoredPeriods))) {
    throw StateError('The training sample must include both period-date and other-date sessions.');
  }
  if (sessions.any(
    (session) =>
        (session.energy != null && (session.energy! < 1 || session.energy! > 5)) ||
        (session.sleep != null && (session.sleep! < 1 || session.sleep! > 5)),
  )) {
    throw StateError('A workout check-in fell outside the 1–5 scale.');
  }
  if (periods.any((entry) => entry.endDate != null && entry.endDate!.isBefore(entry.startDate))) {
    throw StateError('A period end date precedes its start date.');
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
  final effort = lighterSession ? 6.0 : 7.0 + sessionIndex % 3 * 0.5;
  return LoggedExercise(spec.id, spec.name, spec.primary, [
    LoggedSet((spec.reps + 2).clamp(1, 20), _nearestHalf(weight * 0.55), kind: SetKind.warmup, rpe: 5),
    for (var set = 0; set < workingSets; set++)
      LoggedSet(set == workingSets - 1 ? spec.reps - 1 : spec.reps, weight, rpe: effort),
  ]);
}

bool _isPeriodDay(DateTime date, List<PeriodEntry> periods) {
  final day = _dateOnly(date);
  return periods.any((entry) {
    final start = _dateOnly(entry.startDate);
    final end = _dateOnly(entry.endDate ?? DateTime.now());
    return !day.isBefore(start) && !day.isAfter(end);
  });
}

int _cycleDayAt(List<DateTime> starts, DateTime date) {
  for (var index = starts.length - 1; index >= 0; index--) {
    if (!starts[index].isAfter(date)) return _daysBetween(starts[index], date) + 1;
  }
  return 1;
}

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

int _daysBetween(DateTime start, DateTime end) => DateTime.utc(
  end.year,
  end.month,
  end.day,
).difference(DateTime.utc(start.year, start.month, start.day)).inDays;

double _nearestHalf(double value) => (value * 2).round() / 2;

String _dateKey(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-'
    '${value.month.toString().padLeft(2, '0')}-'
    '${value.day.toString().padLeft(2, '0')}';
