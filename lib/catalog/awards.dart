import '../l10n/l10n.dart';
import '../state/fit_state.dart';

String medalAsset(AwardId id) => 'assets/badges/${id.name}.webp';

String medalOffAsset(AwardId id) => 'assets/badges/${id.name}_off.webp';

const medal3dMaps = ['fs', 'fc', 'fb', 'bs', 'bc', 'bb', 'fn', 'bn'];

String medal3dAsset(AwardId id, String map) => 'assets/badges3d/${id.name}_$map.webp';

double medal3dSpan(AwardId id) => id == AwardId.sets10000 ? 3.0 : 2.2;

double medal3dZoom(AwardId id) => id == AwardId.sets10000 ? 0.8 : 1.0;

double medal3dWidth(AwardId id) => id == AwardId.sets10000 ? 1.4 : 1.0;

String awardName(AwardId id) => switch (id) {
      AwardId.firstStep => t.awardFirstStepName,
      AwardId.firstWorkout => t.awardFirstWorkoutName,
      AwardId.firstRoutine => t.awardFirstRoutineName,
      AwardId.firstRecord => t.awardFirstRecordName,
      AwardId.streak3 => t.awardStreak3Name,
      AwardId.streak7 => t.awardStreak7Name,
      AwardId.workouts10 => t.awardWorkouts10Name,
      AwardId.tonne1 => t.awardTonne1Name,
      AwardId.sets100 => t.awardSets100Name,
      AwardId.hours10 => t.awardHours10Name,
      AwardId.workouts50 => t.awardWorkouts50Name,
      AwardId.tonnes10 => t.awardTonnes10Name,
      AwardId.hours50 => t.awardHours50Name,
      AwardId.streak30 => t.awardStreak30Name,
      AwardId.sets1000 => t.awardSets1000Name,
      AwardId.workouts100 => t.awardWorkouts100Name,
      AwardId.hours100 => t.awardHours100Name,
      AwardId.streak100 => t.awardStreak100Name,
      AwardId.tonnes100 => t.awardTonnes100Name,
      AwardId.workouts365 => t.awardWorkouts365Name,
      AwardId.food1 => t.awardFood1Name,
      AwardId.food7 => t.awardFood7Name,
      AwardId.water30 => t.awardWater30Name,
      AwardId.food30 => t.awardFood30Name,
      AwardId.food100 => t.awardFood100Name,
      AwardId.km5 => t.awardKm5Name,
      AwardId.km21 => t.awardKm21Name,
      AwardId.km42 => t.awardKm42Name,
      AwardId.km100 => t.awardKm100Name,
      AwardId.km250 => t.awardKm250Name,
      AwardId.streak365 => t.awardStreak365Name,
      AwardId.workouts500 => t.awardWorkouts500Name,
      AwardId.workouts1000 => t.awardWorkouts1000Name,
      AwardId.tonnes1000 => t.awardTonnes1000Name,
      AwardId.hours500 => t.awardHours500Name,
      AwardId.records100 => t.awardRecords100Name,
      AwardId.heavyDay => t.awardHeavyDayName,
      AwardId.earlyBird => t.awardEarlyBirdName,
      AwardId.exercises75 => t.awardExercises75Name,
      AwardId.sets10000 => t.awardSets10000Name,
      AwardId.winter => t.awardWinterName,
    };

String awardLine(AwardId id) => switch (id) {
      AwardId.firstStep => t.awardFirstStepLine,
      AwardId.firstWorkout => t.awardFirstWorkoutLine,
      AwardId.firstRoutine => t.awardFirstRoutineLine,
      AwardId.firstRecord => t.awardFirstRecordLine,
      AwardId.streak3 => t.awardStreak3Line,
      AwardId.streak7 => t.awardStreak7Line,
      AwardId.workouts10 => t.awardWorkouts10Line,
      AwardId.tonne1 => t.awardTonne1Line,
      AwardId.sets100 => t.awardSets100Line,
      AwardId.hours10 => t.awardHours10Line,
      AwardId.workouts50 => t.awardWorkouts50Line,
      AwardId.tonnes10 => t.awardTonnes10Line,
      AwardId.hours50 => t.awardHours50Line,
      AwardId.streak30 => t.awardStreak30Line,
      AwardId.sets1000 => t.awardSets1000Line,
      AwardId.workouts100 => t.awardWorkouts100Line,
      AwardId.hours100 => t.awardHours100Line,
      AwardId.streak100 => t.awardStreak100Line,
      AwardId.tonnes100 => t.awardTonnes100Line,
      AwardId.workouts365 => t.awardWorkouts365Line,
      AwardId.food1 => t.awardFood1Line,
      AwardId.food7 => t.awardFood7Line,
      AwardId.water30 => t.awardWater30Line,
      AwardId.food30 => t.awardFood30Line,
      AwardId.food100 => t.awardFood100Line,
      AwardId.km5 => t.awardKm5Line,
      AwardId.km21 => t.awardKm21Line,
      AwardId.km42 => t.awardKm42Line,
      AwardId.km100 => t.awardKm100Line,
      AwardId.km250 => t.awardKm250Line,
      AwardId.streak365 => t.awardStreak365Line,
      AwardId.workouts500 => t.awardWorkouts500Line,
      AwardId.workouts1000 => t.awardWorkouts1000Line,
      AwardId.tonnes1000 => t.awardTonnes1000Line,
      AwardId.hours500 => t.awardHours500Line,
      AwardId.records100 => t.awardRecords100Line,
      AwardId.heavyDay => t.awardHeavyDayLine,
      AwardId.earlyBird => t.awardEarlyBirdLine,
      AwardId.exercises75 => t.awardExercises75Line,
      AwardId.sets10000 => t.awardSets10000Line,
      AwardId.winter => t.awardWinterLine,
    };
