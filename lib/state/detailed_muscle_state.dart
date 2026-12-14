part of 'fit_state.dart';

typedef DetailedMuscleSelection = ({List<String> targets, Map<String, String> labels, bool inherit});

typedef DetailedMuscleStats = ({
  int explicitlyTagged,
  int groupClassifiedOnly,
  int unclassified,
  Map<String, int> exact,
});

class _DetailedMuscles {
  final _assignments = <String, List<String>?>{};
  final _labels = <String, String>{};
  final _deletedLabels = <String>{};

  Map<String, String> get labels => Map.unmodifiable(_labels);
  bool get isNotEmpty => _assignments.isNotEmpty || _labels.isNotEmpty || _deletedLabels.isNotEmpty;
  bool hasOverride(String id) => _assignments[id] != null;
  bool isDeleted(String id) => _deletedLabels.contains(id);

  List<String> targets(String id) =>
      _assignments[id] ?? [for (final target in kDetailedDefaults[id] ?? const <DetailedTarget>[]) target.id];

  bool resolves(String id) => DetailedTarget.byId.containsKey(id) || _labels.containsKey(id);

  void load(Object? raw) {
    final data = normalizeDetailedMuscles(raw);
    _assignments.clear();
    _labels.clear();
    _deletedLabels.clear();
    for (final record in (data['assignments'] as List?) ?? const []) {
      _assignments[record['id'] as String] = record['inherit'] == true
          ? null
          : List<String>.unmodifiable((record['targets'] as List).cast<String>());
    }
    for (final record in (data['labels'] as List?) ?? const []) {
      _labels[record['id'] as String] = record['name'] as String;
    }
    for (final record in (data['deletedLabels'] as List?) ?? const []) {
      _deletedLabels.add(record['id'] as String);
    }
  }

  void set(String id, DetailedMuscleSelection selection) {
    for (final MapEntry(key: id, value: name) in selection.labels.entries) {
      if (!isDeleted(id)) _labels.putIfAbsent(id, () => name);
    }
    _assignments[id] = selection.inherit
        ? null
        : List.unmodifiable(selection.targets.where((target) => !isDeleted(target)).toSet());
  }

  bool rename(String id, String name) {
    final normalized = normalizeDetailedLabel(name);
    if (normalized.isEmpty || !_labels.containsKey(id) || _labels[id] == normalized) return false;
    _labels[id] = normalized;
    return true;
  }

  bool delete(String id) {
    if (_labels.remove(id) == null) return false;
    _deletedLabels.add(id);
    _assignments.updateAll((_, targets) {
      if (targets == null || !targets.contains(id)) return targets;
      return List.unmodifiable(targets.where((target) => target != id));
    });
    return true;
  }

  Map<String, dynamic> toJson() => {
    if (_assignments.isNotEmpty)
      'assignments': [
        for (final MapEntry(key: id, value: targets) in _assignments.entries)
          {'id': id, if (targets == null) 'inherit': true else 'targets': targets},
      ],
    if (_deletedLabels.isNotEmpty)
      'deletedLabels': [
        for (final id in _deletedLabels) {'id': id},
      ],
    if (_labels.isNotEmpty)
      'labels': [
        for (final MapEntry(key: id, value: name) in _labels.entries) {'id': id, 'name': name},
      ],
  };
}
