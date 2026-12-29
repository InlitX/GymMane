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
  final today = DateTime(now.year, now.month, now.day);
  final firstDay = _addDays(today, -90);
  final cycleStarts = [
    for (var cyclesBack = 4; cyclesBack >= 0; cyclesBack--) _addDays(_addDays(today, -2), -28 * cyclesBack),
  ];
  final periods = [
    for (var index = 0; index < cycleStarts.length; index++)
      PeriodEntry(
        id: 'demo-period-${_dateKey(cycleStarts[index])}',
        startDate: cycleStarts[index],
        endDate: index == cycleStarts.length - 1 ? null : _addDays(cycleStarts[index], 4),
      ),
  ];

  final sessions = <LoggedSession>[];
  var sessionIndex = 0;
  for (var date = firstDay; !date.isAfter(today); date = _addDays(date, 1)) {
    if (!const {DateTime.tuesday, DateTime.thursday, DateTime.saturday}.contains(date.weekday)) continue;
    final cycleIndex = _cycleIndexAt(cycleStarts, date);
    final cycleDay = _daysBetween(cycleStarts[cycleIndex], date) + 1;
    final periodDay = cycleDay <= 5;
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
        _loggedExercise(spec, loadFactor * progress, workingSets, sessionIndex, periodDay),
    ];
    final workoutAt = _sameDay(date, today)
        ? now.subtract(const Duration(hours: 2))
        : DateTime(date.year, date.month, date.day, 18);
    final minutes = periodDay ? 38 + (cycleDay % 3) * 3 : 52 + sessionIndex % 3 * 5;
    final energy = sessionIndex % 11 == 4
        ? null
        : (periodDay ? (cycleDay <= 2 ? 3 : 4) : 4 + sessionIndex % 2);
    final sleep = sessionIndex % 9 == 5 ? null : (periodDay ? 3 : 4 + (sessionIndex + 1) % 2);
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
  _validateRoundTrip(encoded, sessions.length, periods);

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
  stdout.writeln('Validated ${sessions.length} workouts and ${periods.length} date-only period entries.');
}

void _validateRoundTrip(String encoded, int expectedSessions, List<PeriodEntry> expectedPeriods) {
  final decoded = jsonDecode(encoded) as Map<String, dynamic>;
  final period = decoded['period'] as Map<String, dynamic>;
  final periods = [
    for (final raw in period['log'] as List) PeriodEntry.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  final sessions = [
    for (final raw in decoded['sessions'] as List)
      LoggedSession.fromJson((raw as Map).cast<String, dynamic>()),
  ];
  if (sessions.length != expectedSessions || periods.length != expectedPeriods.length) {
    throw StateError('The generated backup did not round-trip its expected counts.');
  }
  if (periods.any((entry) => entry.endDate != null && entry.endDate!.isBefore(entry.startDate))) {
    throw StateError('The generated backup contains an invalid period date range.');
  }
  if (periods.where((entry) => entry.endDate == null).length != 1) {
    throw StateError('The generated backup should contain exactly one ongoing period.');
  }
  if (sessions.any((session) => session.energy != null && (session.energy! < 1 || session.energy! > 5))) {
    throw StateError('A workout rating fell outside the 1–5 scale.');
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
