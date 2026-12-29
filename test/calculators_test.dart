import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/state/fit_state.dart';

void main() {
  test('every tool in the menu has a screen behind it', () {
    expect(kToolMeta.map((t) => t.id).toSet(),
        {'rm', 'bmi', 'cal', 'bf', 'ffmi', 'plate', 'warmup', 'rpe', 'dots', 'wilks', 'protein', 'water'});
    for (final t in kToolMeta) {
      expect(t.name.trim(), isNotEmpty);
      expect(t.desc.trim(), isNotEmpty);
    }
  });

  group('Wilks', () {
    test('80 kg man, 420 kg total → 286.7', () {
      fit.dotsSex = 'male';
      fit.dotsBody = 80;
      fit.dotsSquat = 160;
      fit.dotsBench = 100;
      fit.dotsDeadlift = 160;
      expect(fit.wilksScore, closeTo(286.7, 0.05));
    });

    test('60 kg woman, 300 kg total → 334.5', () {
      fit.dotsSex = 'female';
      fit.dotsBody = 60;
      fit.dotsSquat = 110;
      fit.dotsBench = 60;
      fit.dotsDeadlift = 130;
      expect(fit.wilksScore, closeTo(334.5, 0.05));
    });
  });

  group('FFMI', () {
    test('175 cm, 75 kg, 15 % → 21.1 above average', () {
      fit.ffmiSex = 'male';
      fit.ffmiHeight = 175;
      fit.ffmiWeight = 75;
      fit.ffmiBf = 15;
      expect(fit.ffmiLean, closeTo(63.75, 0.01));
      expect(fit.ffmiScore, closeTo(21.1, 0.05));
      expect(fit.ffmiLevel, 2);
    });

    test('the same number ranks higher for a woman', () {
      fit.ffmiHeight = 165;
      fit.ffmiWeight = 60;
      fit.ffmiBf = 22;
      fit.ffmiSex = 'female';
      final woman = fit.ffmiLevel;
      fit.ffmiSex = 'male';
      expect(woman, greaterThan(fit.ffmiLevel));
    });
  });

  group('1RM (Epley)', () {
    test('100 kg x 5 → 116.7', () {
      fit.rmWeight = 100;
      fit.rmReps = 5;
      expect(fit.rmResult, closeTo(116.7, 0.05));
    });

    test('a single rep is the max itself', () {
      fit.rmWeight = 140;
      fit.rmReps = 1;
      expect(fit.rmResult, closeTo(144.7, 0.05));
    });
  });

  group('BMI', () {
    test('75 kg, 175 cm → 24.5 Normal', () {
      fit.bmiWeight = 75;
      fit.bmiHeight = 175;
      expect(fit.bmiVal, closeTo(24.5, 0.05));
      expect(fit.bmiCat, 'Normal');
    });

    test('the categories land on the WHO cut-offs', () {
      fit.bmiHeight = 100;
      fit.bmiWeight = 18.4;
      expect(fit.bmiCat, 'Underweight');
      fit.bmiWeight = 18.5;
      expect(fit.bmiCat, 'Normal');
      fit.bmiWeight = 25;
      expect(fit.bmiCat, 'Overweight');
      fit.bmiWeight = 30;
      expect(fit.bmiCat, 'Obese');
    });
  });

  group('Calories (Mifflin-St Jeor)', () {
    test('male 28y, 175 cm, 75 kg, moderate → 2649 kcal', () {
      fit.calSex = 'male';
      fit.calAge = 28;
      fit.calHeight = 175;
      fit.calWeight = 75;
      fit.calActivity = 1.55;

      expect(fit.tdee, 2649);
    });

    test('female uses the -161 constant, not -5', () {
      fit.calSex = 'female';
      fit.calAge = 28;
      fit.calHeight = 175;
      fit.calWeight = 75;
      fit.calActivity = 1.0;
      expect(fit.tdee, 1543);
    });

    test('macros split 30/40/30 and add back up to the target', () {
      fit.calSex = 'male';
      fit.calAge = 28;
      fit.calHeight = 175;
      fit.calWeight = 75;
      fit.calActivity = 1.55;
      final kcal = fit.calProtein * 4 + fit.calCarbs * 4 + fit.calFat * 9;
      expect(kcal, closeTo(fit.tdee, 6));
    });

    test('the activity label matches the factor', () {
      for (final (factor, label) in [
        (1.2, 'Sedentary'),
        (1.375, 'Light'),
        (1.55, 'Moderate'),
        (1.725, 'Active'),
      ]) {
        fit.calActivity = factor;
        expect(fit.activityLabel, label);
      }
    });
  });

  group('Body fat (US Navy)', () {
    test('se rellena con las últimas medidas: abdomen en hombres, cintura y cadera en mujeres (#410)', () {
      fit.resetAllData();
      fit.addMeasure('neck', 39);
      fit.addMeasure('abdomen', 91);
      fit.addMeasure('waist', 72);
      fit.addMeasure('hips', 99);
      expect(fit.allMeasureKeys, contains('abdomen'));
      fit.bfSex = 'male';
      fit.selectTool('bf');
      expect(fit.bfNeck, 39);
      expect(fit.bfWaist, 91);
      fit.setBfSex('female');
      expect(fit.bfWaist, 72);
      expect(fit.bfHip, 99);
    });

    test('male 175 cm, neck 38, waist 84 → 16.2%', () {
      fit.bfSex = 'male';
      fit.bfHeight = 175;
      fit.bfNeck = 38;
      fit.bfWaist = 84;
      expect(fit.bfVal, closeTo(16.2, 0.15));
    });

    test('female uses hip as well', () {
      fit.bfSex = 'female';
      fit.bfHeight = 165;
      fit.bfNeck = 32;
      fit.bfWaist = 70;
      fit.bfHip = 95;
      expect(fit.bfVal, greaterThan(15));
      expect(fit.bfVal, lessThan(40));
    });

    test('absurd input is clamped instead of returning nonsense', () {
      fit.bfSex = 'male';
      fit.bfHeight = 175;
      fit.bfNeck = 38;
      fit.bfWaist = 39;
      expect(fit.bfVal, greaterThanOrEqualTo(3));
      fit.bfWaist = 200;
      expect(fit.bfVal, lessThanOrEqualTo(50));
    });
  });

  group('Plates', () {
    test('100 kg on a 20 kg bar → 25 + 15 per side', () {
      fit.plateTarget = 100;
      fit.plateBar = 20;
      final b = fit.plateBreakdown;
      expect(b.map((p) => '${fmt(p.weight)}x${p.count}'), ['25x1', '15x1']);
    });

    test('the plates always add up to the target', () {
      for (final target in [60.0, 82.5, 100.0, 142.5, 227.5]) {
        fit.plateTarget = target;
        fit.plateBar = 20;
        final perSide = fit.plateBreakdown.fold(0.0, (a, p) => a + p.weight * p.count);
        expect(perSide * 2 + 20, closeTo(target, 0.01), reason: 'con $target kg');
      }
    });

    test('an empty or lighter-than-bar target asks for no plates', () {
      fit.plateBar = 20;
      fit.plateTarget = 20;
      expect(fit.plateBreakdown, isEmpty);
      fit.plateTarget = 10;
      expect(fit.plateBreakdown, isEmpty);
    });
  });

  group('Warm-up', () {
    test('ramps 40/60/80% of the target, the same ramp as the automatic warm-ups', () {
      fit.warmupTarget = 100;
      final sets = fit.warmupSets;
      expect(sets.map((s) => s.pct), ['40\u00A0%', '60\u00A0%', '80\u00A0%']);
      expect(sets.map((s) => s.weight), [40.0, 60.0, 80.0]);
      expect(sets.map((s) => s.reps), [10, 5, 3]);
    });

    test('your own ramp: steps stay in order, it is saved and the workout warms up with it', () {
      fit.addRampStep();
      expect(fit.warmupRamp.last, (90, 1));
      fit.setRampStep(1, pct: 85);
      expect(fit.warmupRamp[1].$1, 75, reason: 'never past the next step');
      fit.setRampStep(0, reps: 8);
      expect(fit.customRamp, isTrue);
      expect(fit.toJson()['warmupRamp'], [[40, 8], [75, 5], [80, 3], [90, 1]]);

      final bench = fit.matchExerciseByName('Bench Press')!.id;
      fit.sessions.add(LoggedSession(DateTime.now().subtract(const Duration(days: 2)), 1200, [
        LoggedExercise(bench, 'Bench Press', 'chest', [LoggedSet(5, 100)])
      ]));
      if (!fit.warmsUp(bench)) fit.toggleAutoWarmup(bench);
      final r = fit.createRoutine('Ramp');
      fit.toggleRoutineExercise(r, bench);
      fit.startRoutine(fit.routines.firstWhere((x) => x.id == r));
      final warm = fit.session!.exercises.single.sets.where((st) => !st.counts).toList();
      expect([for (final st in warm) (st.reps, st.weight)], [(8, 40.0), (5, 75.0), (3, 80.0), (1, 90.0)]);
      fit.saveAndExit();

      fit.removeRampStep(3);
      fit.resetRamp();
      expect(fit.customRamp, isFalse);
      expect(fit.toJson().containsKey('warmupRamp'), isFalse);
    });

    test('weights land on loadable plate increments', () {
      fit.warmupTarget = 137;
      for (final s in fit.warmupSets) {
        expect(s.weight % 2.5, closeTo(0, 0.001), reason: '${s.pct} = ${s.weight}');
      }
    });
  });

  test('the profile feeds the calculators so they open ready to use', () {
    fit.updateProfile(name: 'Test', sex: 'female');
    expect(fit.calSex, 'female');
    expect(fit.bfSex, 'female');
    expect(fit.calHeight, fit.profile.heightCm);
    expect(fit.bmiWeight, fit.profile.weightKg);
    fit.updateProfile(sex: 'male');
  });

  test('protein and water follow weight, goal and training', () {
    fit.protWeight = 80;
    fit.setProtGoal('hold');
    expect((fit.protLow, fit.protHigh), (110, 145));
    fit.setProtGoal('lose');
    expect((fit.protLow, fit.protHigh), (145, 175));
    fit.waterWeight = 80;
    fit.waterMinutes = 0;
    expect(fit.waterLiters, 2.8);
    fit.bumpWaterMinutes(60);
    expect(fit.waterLiters, 3.5);
  });
  test('the activity level is suggested from the last four weeks of workouts', () {
    fit.sessions.clear();
    expect(fit.suggestedActivity, isNull);
    final now = DateTime.now();
    void log(int n) {
      fit.sessions.clear();
      for (var i = 0; i < n; i++) {
        fit.sessions.add(LoggedSession(now.subtract(Duration(days: i * 27 ~/ n.clamp(1, 99) + 1)), 1800, []));
      }
    }

    fit.sessions.add(LoggedSession(now.subtract(const Duration(days: 60)), 1800, []));
    expect(fit.suggestedActivity, 1.2);
    log(6);
    expect(fit.suggestedActivity, 1.375);
    log(16);
    expect(fit.suggestedActivity, 1.55);
    log(24);
    expect(fit.suggestedActivity, 1.725);
    fit.sessions.clear();
    for (var i = 0; i < 8; i++) {
      final day = DateTime(now.year, now.month, now.day - 1 - i * 3, 18);
      for (var j = 0; j < 3; j++) {
        fit.sessions.add(LoggedSession(day.add(Duration(minutes: 40 * j)), 1800, []));
      }
    }
    expect(fit.suggestedActivity, 1.375);
    fit.sessions.clear();
  });
}
