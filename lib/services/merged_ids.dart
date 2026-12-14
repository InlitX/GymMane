import 'package:sync/detailed_muscles.dart';

import '../catalog/merged_exercises.dart';

Map<String, dynamic> withMergedExercises(Map<String, dynamic> data) {
  if (kMergedExercises.isEmpty) return data;
  if (!data.containsKey(detailedMusclesKey)) return _remap(data) as Map<String, dynamic>;
  final legacy = Map<String, dynamic>.of(data)..remove(detailedMusclesKey);
  return (_remap(legacy) as Map<String, dynamic>)..[detailedMusclesKey] = data[detailedMusclesKey];
}

String? _moved(String s) {
  final direct = kMergedExercises[s];
  if (direct != null) return direct;
  final i = s.indexOf('#');
  if (i <= 0) return null;
  final base = kMergedExercises[s.substring(0, i)];
  return base == null ? null : '$base${s.substring(i)}';
}

Object? _remap(Object? v) {
  if (v is String) return _moved(v) ?? v;
  if (v is List) {
    final out = <dynamic>[];
    for (final x in v) {
      final y = _remap(x);
      if (x is String && y != x && (v.contains(y) || out.contains(y))) continue;
      out.add(y);
    }
    return out;
  }
  if (v is Map) {
    final out = <String, dynamic>{};
    for (final e in v.entries) {
      final key = e.key.toString();
      final moved = _moved(key);
      if (moved != null && (v.containsKey(moved) || out.containsKey(moved))) continue;
      out[moved ?? key] = _remap(e.value);
    }
    return out;
  }
  return v;
}
