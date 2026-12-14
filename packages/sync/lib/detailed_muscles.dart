import 'merged_exercises.dart';

const detailedMusclesKey = 'detailedMuscles';

final _targetId = RegExp(r'^[a-z][a-z0-9-]*:[A-Za-z0-9][A-Za-z0-9_-]*$');

String normalizeDetailedLabel(String label) => label.trim().replaceAll(RegExp(r'\s+', unicode: true), ' ');

Map<String, dynamic> normalizeDetailedMuscles(Object? raw) {
  if (raw is! Map) return {};
  final deleted = <String>{};
  if (raw['deletedLabels'] case final List records) {
    for (final record in records) {
      if (record case {'id': final String id} when id.startsWith('custom:') && _targetId.hasMatch(id)) {
        deleted.add(id);
      }
    }
  }
  final assignments = <String, Map<String, dynamic>>{};
  final canonicalKeys = <String>{};
  if (raw['assignments'] case final List records) {
    for (final record in records) {
      if (record is! Map || record['id'] is! String) continue;
      final original = record['id'] as String;
      if (original.isEmpty || original.trim() != original) continue;
      final id = kMergedExercises[original] ?? original;
      final targets = record['targets'];
      final inherit = record['inherit'];
      final Map<String, dynamic> entry;
      if (inherit == true && !record.containsKey('targets')) {
        entry = {'id': id, 'inherit': true};
      } else if ((inherit == null || inherit == false) &&
          targets is List &&
          targets.every((target) => target is String && _targetId.hasMatch(target))) {
        entry = {
          'id': id,
          'targets': targets.cast<String>().where((target) => !deleted.contains(target)).toSet().toList(),
        };
      } else {
        continue;
      }
      if (canonicalKeys.contains(id)) continue;
      if (original == id) {
        canonicalKeys.add(id);
        assignments[id] = entry;
      } else {
        assignments.putIfAbsent(id, () => entry);
      }
    }
  }

  final labels = <String, Map<String, String>>{};
  if (raw['labels'] case final List records) {
    for (final record in records) {
      if (record is! Map || record['id'] is! String || record['name'] is! String) continue;
      final id = record['id'] as String;
      final name = record['name'] as String;
      if (!id.startsWith('custom:') ||
          !_targetId.hasMatch(id) ||
          deleted.contains(id) ||
          normalizeDetailedLabel(name).isEmpty) {
        continue;
      }
      labels.putIfAbsent(id, () => {'id': id, 'name': name});
    }
  }

  return {
    if (assignments.isNotEmpty) 'assignments': assignments.values.toList(),
    if (labels.isNotEmpty) 'labels': labels.values.toList(),
    if (deleted.isNotEmpty)
      'deletedLabels': [
        for (final id in deleted) {'id': id},
      ],
  };
}
