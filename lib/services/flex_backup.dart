import 'package:archive/archive.dart';

import 'sqlite_reader.dart';
import 'workout_import.dart';

typedef FlexExercise = ({String name, String category, bool cardio});
typedef FlexWorkout = ({DateTime start, DateTime? end, String? plan});
typedef FlexSet = ({int exercise, int? workout, DateTime at, double reps, double kg, double body, int ms, double metres, String note});

const _categoryMuscle = {
  'chest': 'chest',
  'back': 'back',
  'shoulders': 'shoulders',
  'core': 'abdomen',
  'abs': 'abdomen',
  'calves': 'calves',
  'glutes': 'glutes',
  'hamstrings': 'hamstrings',
  'quads': 'quads',
  'legs': 'quads',
  'biceps': 'biceps',
  'triceps': 'triceps',
  'forearms': 'forearm',
};

ImportResult flexResult(
  Map<int, FlexExercise> exercises,
  Map<int, FlexWorkout> workouts,
  List<FlexSet> sets,
  List<ParsedWeight> weights,
) {
  final ordered = [...sets]..sort((a, b) => a.at.compareTo(b.at));
  final sessions = <String, ParsedSession>{};
  final exercisesOf = <String, Map<int, ParsedExercise>>{};
  for (final s in ordered) {
    final exercise = exercises[s.exercise];
    if (exercise == null || exercise.name.trim().isEmpty) continue;
    final reps = s.reps.round();
    final sec = (s.ms / 1000).round();
    final km = s.metres / 1000;
    if (reps <= 0 && sec <= 0 && km <= 0) continue;
    final workout = s.workout == null ? null : workouts[s.workout];
    final key = workout == null ? 'd${s.at.year}-${s.at.month}-${s.at.day}' : 'w${s.workout}';
    final session = sessions.putIfAbsent(key, () {
      if (workout == null) return ParsedSession(s.at, 0);
      final span = workout.end == null ? 0 : workout.end!.difference(workout.start).inSeconds;
      final plan = workout.plan?.trim() ?? '';
      return ParsedSession(workout.start, span > 0 && span <= 24 * 3600 ? span : 0, name: plan.isEmpty ? null : plan);
    });
    final parsed = exercisesOf.putIfAbsent(key, () => {}).putIfAbsent(s.exercise, () {
      final e = ParsedExercise(exercise.name.trim(), _categoryMuscle[exercise.category.trim().toLowerCase()]);
      session.exercises.add(e);
      return e;
    });
    final note = s.note.trim().replaceAll(RegExp(r'\s+'), ' ');
    parsed.sets.add(exercise.cardio
        ? ParsedSet(0, 0, note: note, sec: sec > 0 ? sec : null, km: km > 0 ? double.parse(km.toStringAsFixed(3)) : null)
        : ParsedSet(reps < 0 ? 0 : reps, s.kg < 0 ? 0 : s.kg,
            note: note, sec: reps <= 0 && sec > 0 ? sec : null, bodyKg: s.body > 0 ? s.body : null));
  }
  final out = sessions.values.where((s) => s.exercises.isNotEmpty).toList()..sort((a, b) => a.date.compareTo(b.date));
  return ImportResult(ImportFormat.flex, out, weights: weights);
}

ImportResult? parseFlex(List<int> bytes) {
  final db = SqliteDb.open(bytes);
  if (db == null || !db.has('exercise_sets') || !db.has('exercises') || !db.has('workouts')) return null;
  final categories = {for (final c in db.rows('categories')) _int(c['id']): _text(c['name'])};
  final plans = {for (final p in db.rows('plans')) _int(p['id']): _text(p['title'])};
  final exercises = <int, FlexExercise>{
    for (final e in db.rows('exercises'))
      _int(e['id']): (
        name: _text(e['name']),
        category: categories[_int(e['category_id'])] ?? '',
        cardio: _text(e['kind']).toLowerCase() == 'cardio',
      ),
  };
  final workouts = <int, FlexWorkout>{};
  for (final w in db.rows('workouts')) {
    final start = _date(w['started_at']);
    if (start == null) continue;
    workouts[_int(w['id'])] = (start: start, end: _date(w['ended_at']), plan: plans[_int(w['plan_id'])]);
  }
  final sets = <FlexSet>[];
  for (final s in db.rows('exercise_sets')) {
    final at = _date(s['timestamp']);
    if (at == null) continue;
    final workout = s['workout_id'];
    sets.add((
      exercise: _int(s['exercise_id']),
      workout: workout == null ? null : _int(workout),
      at: at,
      reps: _double(s['reps']),
      kg: _double(s['load_kg']),
      body: _double(s['body_weight_kg']),
      ms: _int(s['duration_ms']),
      metres: _double(s['distance_metres']),
      note: _text(s['notes']),
    ));
  }
  final weights = <ParsedWeight>[];
  for (final b in db.rows('body_weights')) {
    final at = _date(b['timestamp']);
    final kg = _double(b['weight_kg']);
    if (at != null && kg > 0) weights.add(ParsedWeight(at, kg));
  }
  return flexResult(exercises, workouts, sets, weights);
}

ImportResult? parseFlexZip(List<int> bytes) {
  Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(bytes);
  } catch (_) {
    return null;
  }
  for (final file in archive.files) {
    if (!file.isFile) continue;
    final name = file.name.split('/').last.toLowerCase();
    if (!name.endsWith('.sqlite') && !name.endsWith('.db')) continue;
    try {
      final parsed = parseFlex(file.content as List<int>);
      if (parsed != null) return parsed;
    } catch (_) {
      continue;
    }
  }
  return null;
}

int _int(Object? v) => v is int ? v : (v is double ? v.toInt() : (v is String ? int.tryParse(v) ?? 0 : 0));

double _double(Object? v) =>
    v is double ? v : (v is int ? v.toDouble() : (v is String ? double.tryParse(v) ?? 0 : 0));

String _text(Object? v) => v is String ? v : '';

DateTime? _date(Object? v) {
  if (v is num) {
    final n = v.toInt();
    if (n <= 0) return null;
    return DateTime.fromMillisecondsSinceEpoch(n > 100000000000 ? n : n * 1000);
  }
  if (v is String && v.isNotEmpty) return DateTime.tryParse(v.replaceFirst(' ', 'T'))?.toLocal();
  return null;
}
