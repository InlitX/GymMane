import 'package:archive/archive.dart';

import 'realm_reader.dart';
import 'workout_import.dart';

const double _lbPerKg = 2.2046226218;
const double _kmPerMile = 1.609344;

const _muscleOf = {
  'chest': 'chest',
  'biceps': 'biceps',
  'triceps': 'triceps',
  'forearms': 'forearm',
  'back': 'back',
  'lats': 'back',
  'traps': 'trapezius',
  'legs': 'quads',
  'quads': 'quads',
  'hams': 'hamstrings',
  'glutes': 'glutes',
  'calves': 'calves',
  'shoulders': 'shoulders',
  'lateral': 'shoulders',
  'anterior': 'shoulders',
  'posterior': 'shoulders',
  'core': 'abdomen',
  'abs': 'abdomen',
  'oblique': 'obliques',
};

ImportResult? parseGymKeeper(List<int> bytes) {
  final db = RealmDb.open(bytes);
  if (db == null || !db.has('Diary') || !db.has('Day') || !db.has('Set')) return null;
  final words = db.rows('TranslatableString');
  String? word(Object? link) {
    if (link is! RealmLink || link.key == null) return null;
    final w = words[link.key];
    final text = (w?['textEn'] as String?)?.trim();
    if (text != null && text.isNotEmpty) return text;
    final ru = (w?['textRu'] as String?)?.trim();
    return ru == null || ru.isEmpty ? null : ru;
  }

  final groups = db.rows('MuscleGroup');
  final parentOf = <int, int>{};
  for (final g in groups.entries) {
    for (final child in (g.value['muscles'] as List<int>? ?? const [])) {
      parentOf[child] = g.key;
    }
  }
  String? muscle(Object? link) {
    if (link is! RealmLink || link.key == null) return null;
    final name = (word(groups[link.key]?['name']) ?? '').toLowerCase();
    final parent = parentOf[link.key];
    final parentName = parent == null ? '' : (word(groups[parent]?['name']) ?? '').toLowerCase();
    if (parentName == 'chest') return 'chest';
    if (parentName == 'back') return name == 'lower' ? 'lowerback' : 'back';
    return _muscleOf[name] ?? _muscleOf[parentName];
  }

  final settings = db.rows('Settings').values.firstOrNull;
  final imperial = settings?['unitsId'] == 1;
  final exercises = db.rows('Exercise');
  final sets = db.rows('Set');
  final days = db.rows('Day');
  final sessions = <ParsedSession>[];
  final weights = <ParsedWeight>[];
  final measures = db.rows('Measure');
  final weightMeasures = {
    for (final m in measures.values)
      if (_isBodyWeight(m, words)) m['id'],
  };

  for (final diary in db.rows('Diary').values) {
    for (final dayKey in (diary['days'] as List<int>? ?? const [])) {
      final day = days[dayKey];
      final epoch = day?['epochDay'];
      if (day == null || epoch is! int || epoch <= 0) continue;
      final utc = DateTime.utc(1970).add(Duration(days: epoch));
      var date = DateTime(utc.year, utc.month, utc.day);
      final parsed = <ParsedExercise>[];
      DateTime? first;
      for (final exKey in (day['exercises'] as List<int>? ?? const [])) {
        final ex = exercises[exKey];
        final name = _cleanName(word(ex?['name']) ?? '');
        if (ex == null || name.isEmpty) continue;
        final cardio = ex['exerciseTypeId'] == 1;
        final pe = ParsedExercise(name, muscle(ex['muscleGroup']));
        for (final setKey in (ex['sets'] as List<int>? ?? const [])) {
          final s = sets[setKey];
          if (s == null) continue;
          final reps = (s['reps'] as int? ?? 0).clamp(0, 100000);
          final sec = (s['timeSeconds'] as int? ?? 0).clamp(0, 86400 * 2);
          final rawKm = (s['distance'] as double? ?? 0);
          final km = s['distanceUnitId'] == 1 ? rawKm * _kmPerMile : rawKm;
          if (reps <= 0 && sec <= 0 && km <= 0) continue;
          final raw = (s['weight'] as double? ?? 0);
          final kg = raw <= 0 ? 0.0 : (s['weightUnitId'] == 1 ? raw / _lbPerKg : raw);
          final at = s['date'];
          if (at is DateTime) {
            final local = at.toLocal();
            if (local.year == date.year && local.month == date.month && local.day == date.day) {
              if (first == null || local.isBefore(first)) first = local;
            }
          }
          final note = (s['comment'] as String? ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');
          pe.sets.add(cardio
              ? ParsedSet(0, 0,
                  note: note, sec: sec > 0 ? sec : null, km: km > 0 ? double.parse(km.toStringAsFixed(3)) : null)
              : ParsedSet(reps, double.parse(kg.toStringAsFixed(2)),
                  note: note, sec: reps <= 0 && sec > 0 ? sec : null, km: km > 0 ? double.parse(km.toStringAsFixed(3)) : null));
        }
        if (pe.sets.isNotEmpty) parsed.add(pe);
      }
      if (parsed.isEmpty) continue;
      if (first != null) date = first;
      final minutes = day['durationMin'] as int? ?? 0;
      final session = ParsedSession(date, minutes > 0 && minutes <= 24 * 60 ? minutes * 60 : 0);
      session.exercises.addAll(parsed);
      sessions.add(session);
    }
  }

  for (final r in db.rows('MeasureRecord').values) {
    if (!weightMeasures.contains(r['measureId'])) continue;
    final at = r['date'];
    final v = r['val'] as double? ?? 0;
    if (at is! DateTime || v <= 0) continue;
    weights.add(ParsedWeight(at.toLocal(), imperial ? v / _lbPerKg : v));
  }

  sessions.sort((a, b) => a.date.compareTo(b.date));
  return ImportResult(ImportFormat.gymkeeper, sessions, weights: weights);
}

ImportResult? parseGymKeeperZip(List<int> bytes) {
  Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(bytes);
  } catch (_) {
    return null;
  }
  ImportResult? best;
  for (final file in archive.files) {
    if (!file.isFile) continue;
    final content = file.content as List<int>;
    if (!RealmDb.looksLikeRealm(content)) continue;
    final parsed = parseGymKeeper(content);
    if (parsed != null && (best == null || parsed.sessions.length > best.sessions.length)) best = parsed;
  }
  return best;
}

bool _isBodyWeight(Map<String, Object?> measure, Map<int, Map<String, Object?>> words) {
  final link = measure['name'];
  if (link is! RealmLink || link.key == null) return false;
  final w = words[link.key];
  return w?['textResName'] == 'measure_weight';
}

String _cleanName(String raw) {
  final name = raw
      .trim()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAllMapped(RegExp(r'\b(Declin|Inclin)ed\b'), (m) => '${m[1]}e');
  final parts = name.split(RegExp(r'\s+[·\-–—]\s+'));
  if (parts.length != 2) return name;
  return '${parts[1]} ${parts[0]}';
}
