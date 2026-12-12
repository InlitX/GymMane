import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/services/workout_import.dart';
import 'package:gymmane/services/train_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/medal_shelf.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    TrainReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.awardsSeen.clear();
    fit.pendingAwards.clear();
  });

  void logWorkouts(int n) {
    final now = DateTime.now();
    for (var i = 0; i < n; i++) {
      fit.sessions.add(LoggedSession(now.subtract(Duration(days: i + 1)), 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 60)]),
      ]));
    }
  }

  test('it is on by default and a new medal is queued to be shown', () {
    expect(fit.gamification, isTrue);
    logWorkouts(1);
    fit.refreshAwards();
    expect(fit.nextCelebration, isNotNull);
  });

  test('switched off, medals are still earned but nothing pops up', () {
    fit.toggleGamification();
    expect(fit.gamification, isFalse);
    logWorkouts(10);
    fit.refreshAwards();
    expect(fit.hasAward(AwardId.workouts10), isTrue);
    expect(fit.pendingAwards, isEmpty);
    expect(fit.nextCelebration, isNull);
    expect(fit.unseenAwards, isEmpty);
  });

  test('switching it off drops the medals waiting to be shown', () {
    logWorkouts(1);
    fit.refreshAwards();
    expect(fit.pendingAwards, isNotEmpty);
    fit.toggleGamification();
    expect(fit.pendingAwards, isEmpty);
    expect(fit.nextCelebration, isNull);
  });

  test('turning it back on does not replay old medals', () {
    fit.toggleGamification();
    logWorkouts(10);
    fit.refreshAwards();
    fit.toggleGamification();
    expect(fit.gamification, isTrue);
    expect(fit.nextCelebration, isNull);
  });

  test('the choice survives a restart', () {
    fit.toggleGamification();
    fit.persistNow();
    fit.gamification = true;
    fit.loadFromStore();
    expect(fit.gamification, isFalse);
    expect(fit.nextCelebration, isNull);
  });

  testWidgets('the profile hides medals and level when it is off', (tester) async {
    setAppLanguage('en');
    logWorkouts(3);
    fit.refreshAwards(silent: true);
    fit.pendingAwards.clear();
    fit.resetRoute('settings');

    Future<void> show() async {
      await tester.pumpWidget(const GymManeApp());
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await show();
    expect(find.byType(MedalShelf), findsOneWidget);
    expect(find.text(t.levelShort(fit.athleteLevel)), findsOneWidget);

    fit.toggleGamification();
    await show();
    expect(find.byType(MedalShelf), findsNothing);
    expect(find.text(t.levelShort(fit.athleteLevel)), findsNothing);
    expect(find.text(t.awardsTitle), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });
  test('records are counted each time a best is beaten, not once per exercise', () {
    final now = DateTime.now();
    for (final (i, kg) in [60.0, 62.5, 62.5, 65.0].indexed) {
      fit.sessions.add(LoggedSession(now.subtract(Duration(days: 10 - i)), 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, kg)]),
      ]));
    }
    expect(fit.awardValue(AwardId.records100), 2);
  });

  test('cardio km, heavy day and early starts feed their medals', () {
    final day = DateTime.now().subtract(const Duration(days: 2));
    final start = DateTime(day.year, day.month, day.day, 6, 30);
    fit.sessions.add(LoggedSession(start.add(const Duration(hours: 1)), 3600, [
      LoggedExercise('run', 'Run', 'cardio', [LoggedSet(0, 0, sec: 1500, km: 5.4)]),
      LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [for (var i = 0; i < 10; i++) LoggedSet(10, 100)]),
    ]));
    fit.refreshAwards(silent: true);
    expect(fit.hasAward(AwardId.km5), isTrue);
    expect(fit.hasAward(AwardId.km21), isFalse);
    expect(fit.hasAward(AwardId.heavyDay), isTrue);
    expect(fit.awardValue(AwardId.earlyBird), 1);
  });

  test('imported workouts keep their start time and earn medals quietly', () {
    final start = DateTime.now().subtract(const Duration(days: 3));
    final run = ParsedSession(DateTime(start.year, start.month, start.day, 23, 30), 3600);
    run.exercises.add(ParsedExercise('Running', null)..sets.add(ParsedSet(0, 0, sec: 3600, km: 6)));
    expect(fit.importParsedSessions([run]), 1);
    final s = fit.sessions.single;
    expect(s.day, run.date);
    expect(fit.hasAward(AwardId.km5), isTrue);
    expect(fit.pendingAwards, isEmpty);
    expect(fit.importParsedSessions([run]), 0, reason: 'reimporting the same file adds nothing');
  });

  void logOn(List<DateTime> days) {
    for (final d in days) {
      fit.sessions.add(LoggedSession(d, 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 60)]),
      ]));
    }
  }

  test('the winter medal needs five workouts inside one winter, across new year', () {
    logOn([DateTime(2024, 12, 20, 9), DateTime(2024, 12, 27, 9), DateTime(2024, 12, 31, 9), DateTime(2025, 1, 2, 9)]);
    logOn([DateTime(2025, 12, 21, 9)]);
    fit.refreshAwards();
    expect(fit.hasAward(AwardId.winter), isFalse);
    logOn([DateTime(2025, 1, 6, 20)]);
    fit.refreshAwards();
    expect(fit.hasAward(AwardId.winter), isTrue);
  });

  test('outside the season the winter medal is hidden until you have it', () {
    expect(winterSeasonOf(DateTime(2026, 12, 19)), isNull);
    expect(winterSeasonOf(DateTime(2026, 12, 20)), 2026);
    expect(winterSeasonOf(DateTime(2027, 1, 6)), 2026);
    expect(winterSeasonOf(DateTime(2027, 1, 7)), isNull);
  });
}
