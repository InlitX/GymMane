import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/home_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/widgets/award_celebration.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    setAppLanguage('es');
    fit.onboarded = true;
    fit.session = null;
    fit.sessions.clear();
    fit.awards.clear();
    fit.awardsSeen.clear();
    fit.pendingAwards.clear();
    fit.resetRoute('home');
  });

  double homeOpacity(WidgetTester tester) {
    final fade = tester.widget<Opacity>(
      find.ancestor(of: find.byType(HomeScreen), matching: find.byType(Opacity)).first,
    );
    return fade.opacity;
  }

  testWidgets('the screen being left is gone before the new one shows up', (tester) async {
    await tester.pumpWidget(const GymManeApp());
    await tester.pump();

    fit.goProgress();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(homeOpacity(tester), 0, reason: 'la pantalla anterior se quedaba de fondo');

    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('a medal waits before taking over the screen', (tester) async {
    await tester.pumpWidget(const GymManeApp());
    await tester.pump();

    fit.refreshAwards();
    await tester.pump();
    expect(find.byType(AwardCelebration), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AwardCelebration), findsNothing,
        reason: 'no da tiempo a ver la app antes de la medalla');

    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(AwardCelebration), findsNothing);

    await tester.pump(const Duration(milliseconds: 1500));
    expect(find.byType(AwardCelebration), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    fit.persistNow();
  });

  testWidgets('medals queue up one after another with a pause in between', (tester) async {
    await tester.pumpWidget(const GymManeApp());
    await tester.pump();

    fit.sessions.add(LoggedSession(DateTime.now(), 1200, [
      LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(10, 60)]),
    ]));
    fit.refreshAwards();
    expect(fit.pendingAwards.length, greaterThan(1));

    await tester.pump(const Duration(milliseconds: 4500));
    expect(find.byType(AwardCelebration), findsOneWidget);

    await tester.tap(find.text(t.awardNice));
    await tester.pump();
    expect(find.byType(AwardCelebration), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(AwardCelebration), findsNothing,
        reason: 'la segunda medalla salía pegada a la primera');

    await tester.pump(const Duration(milliseconds: 2500));
    expect(find.byType(AwardCelebration), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    fit.persistNow();
  });

  testWidgets('holding a tab lets the pill slide to another one', (tester) async {
    await tester.pumpWidget(const GymManeApp());
    await tester.pump();

    final home = tester.getCenter(find.bySemanticsLabel(t.home));
    final profile = tester.getCenter(find.bySemanticsLabel(t.profile.toUpperCase()));
    final gesture = await tester.startGesture(home);
    await tester.pump(const Duration(milliseconds: 700));
    for (var i = 1; i <= 10; i++) {
      await gesture.moveTo(Offset.lerp(home, profile, i / 10)!);
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(fit.route, 'home');
    await gesture.up();
    await tester.pump();
    expect(fit.route, 'settings');
    await tester.pump(const Duration(seconds: 1));
  });
  testWidgets('#551 the flexible tab opens a menu and keeps what you pick', (tester) async {
    fit.setNavSlot('exercises');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump();

    await tester.tap(find.bySemanticsLabel(titleCase(t.exercises)).last);
    await tester.pump(const Duration(seconds: 1));
    expect(fit.route, 'exercises');

    await tester.tap(find.bySemanticsLabel(titleCase(t.exercises)).last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(titleCase(t.tools)).last);
    await tester.pump(const Duration(seconds: 1));
    expect(fit.navSlot, 'tools');
    expect(fit.route, 'tools');
    expect(fit.showNav, isTrue);
    expect(find.byType(NavTabScope), findsOneWidget);

    expect(fit.handleBack(), isTrue);
    expect(fit.route, 'home');
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.bySemanticsLabel(titleCase(t.tools)).last);
    await tester.pump(const Duration(seconds: 1));
    expect(fit.route, 'tools');

    fit.browseMuscle('chest');
    await tester.pump(const Duration(seconds: 1));
    expect(fit.navShown, 'exercises', reason: 'the slot shows where you are');
    fit.goHome();
    expect(fit.navShown, 'tools');

    fit.setNutritionBeta(false);
    fit.setNavSlot('nutrition');
    expect(fit.navSlot, 'exercises', reason: 'a hidden section never sits in the bar');
    fit.setNutritionBeta(true);
    fit.setNavSlot('exercises');
    await tester.pump(const Duration(seconds: 1));
  });
}
