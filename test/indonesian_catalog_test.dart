import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/catalog_id.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';

void main() {
  test('Indonesian covers the whole built-in catalog step for step', () {
    addTearDown(() => setAppLanguage('en'));
    final waiting = File('test/pending_exercise_ids.txt').readAsLinesSync().where((k) => k.isNotEmpty).toSet();
    final ready = kExercises.where((exercise) => !waiting.contains(exercise.id));
    final ids = ready.map((exercise) => exercise.id).toSet();
    expect(kExerciseStepsId.keys.toSet(), ids);
    setAppLanguage('id');
    for (final exercise in ready) {
      final steps = exerciseSteps(exercise);
      expect(steps, hasLength(exercise.steps.length), reason: exercise.id);
      for (var i = 0; i < steps.length; i++) {
        expect(steps[i], isNot(exercise.steps[i]), reason: '${exercise.id} step ${i + 1}');
      }
      expect(exerciseName(exercise), exercise.name, reason: exercise.id);
    }
  });

  test('Indonesian steps never fall back to grip jargon or dashes', () {
    final jargon = RegExp(r'overhand|underhand|[\u2013\u2014]', caseSensitive: false);
    for (final entry in kExerciseStepsId.entries) {
      for (final step in entry.value) {
        expect(step, isNot(matches(jargon)), reason: entry.key);
      }
    }
  });

  test('other languages keep their own steps', () {
    addTearDown(() => setAppLanguage('en'));
    final sample = kExercises.firstWhere((e) => kExerciseStepsId.containsKey(e.id));
    setAppLanguage('en');
    expect(exerciseSteps(sample), sample.steps);
  });
}
