import 'dart:math' as math;

import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/state/fit_state.dart';

void seedHeavy(int days, {int perWeek = 5}) {
  final rnd = math.Random(7);
  final now = DateTime.now();
  final midnight = DateTime(now.year, now.month, now.day);
  fit.resetAllData();
  fit.onboarded = true;
  fit.session = null;
  fit.profile.name = 'Prueba';
  fit.profile.weightKg = 78;
  fit.profile.heightCm = 178;
  fit.profile.weeklyGoal = perWeek;
  fit.nutritionBeta = true;
  final pool = kExercises.where((e) => fit.countsForMuscles(e.id)).take(60).toList();
  for (var ago = days; ago >= 1; ago--) {
    final at = midnight.subtract(Duration(days: ago));
    if (at.weekday <= perWeek) {
      final base = (ago % 10) * 6;
      fit.sessions.add(LoggedSession(at.add(const Duration(hours: 19)), 3600 + rnd.nextInt(1500), [
        for (var i = 0; i < 6; i++)
          LoggedExercise(pool[(base + i) % pool.length].id, pool[(base + i) % pool.length].name,
              pool[(base + i) % pool.length].primary, [
            for (var k = 0; k < 4; k++) LoggedSet(6 + rnd.nextInt(6), 40 + (days - ago) / 14 + k * 2.5),
          ]),
      ]));
    }
    for (var k = 0; k < 6; k++) {
      fit.foodLog.add(FoodEntry(
          id: 'e$ago-$k',
          at: at.add(Duration(hours: 8 + k * 2)),
          meal: mealForHour(8 + k * 2),
          name: 'Comida ${k + 1}',
          servings: 1,
          grams: 120,
          per: Macros(kcal: 280 + k * 20, protein: 22, carbs: 30, fat: 9)));
    }
    if (ago % 3 == 0) fit.bodyweight.add(BodyweightEntry(at, 82 - 4 * (days - ago) / days));
  }
  for (final (n, name) in ['Empuje', 'Tirón', 'Pierna', 'Torso', 'Full body'].indexed) {
    final id = fit.createRoutine(name);
    for (var i = 0; i < 7; i++) {
      fit.toggleRoutineExercise(id, pool[(n * 7 + i) % pool.length].id);
    }
    fit.assignRoutineToDay(n + 1, id);
  }
  fit.refreshAwards(silent: true);
  fit.pendingAwards.clear();
}
