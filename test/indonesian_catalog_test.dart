import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/catalog_id.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';

void main() {
  test('Indonesian steps match the built-in catalog step for step', () {
    addTearDown(() => setAppLanguage('en'));
    final ids = kExercises.map((exercise) => exercise.id).toSet();
    expect(ids.containsAll(kExerciseStepsId.keys), isTrue);
    setAppLanguage('id');
    for (final exercise in kExercises.where((e) => kExerciseStepsId.containsKey(e.id))) {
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
