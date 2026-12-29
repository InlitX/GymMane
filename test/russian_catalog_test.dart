import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/catalog_ru.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';

void main() {
  test('Russian covers the whole built-in catalog without changing other locales', () {
    addTearDown(() => setAppLanguage('en'));
    final waiting = File('test/pending_exercise_ids.txt').readAsLinesSync().where((k) => k.isNotEmpty).toSet();
    final ready = kExercises.where((exercise) => !waiting.contains(exercise.id));
    final ids = ready.map((exercise) => exercise.id).toSet();
    expect(kExerciseNameRu.keys.toSet(), ids);
    expect(kExerciseStepsRu.keys.toSet(), ids);
    final russian = RegExp(r'[А-Яа-яЁё]');
    setAppLanguage('ru');
    for (final exercise in ready) {
      expect(exerciseName(exercise), matches(russian), reason: exercise.id);
      final steps = exerciseSteps(exercise);
      expect(steps, hasLength(exercise.steps.length), reason: exercise.id);
      for (final step in steps) {
        expect(step, matches(russian), reason: exercise.id);
      }
    }
    expect(t.catalogName('personal-exercise', 'Свой жим'), 'Свой жим');
    expect(t.catalogSteps('personal-exercise', ['Моя подсказка']), ['Моя подсказка']);
    setAppLanguage('en');
    final sample = kExercises.firstWhere((e) => e.id == 'incline-chest-press-machine');
    expect(exerciseName(sample), 'Incline Chest Press Machine');
    expect(exerciseSteps(sample), sample.steps);
  });
}
