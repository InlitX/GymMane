import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/nav_sheet.dart';
import 'package:gymmane/widgets/profile_avatar.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/widgets/year_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    setAppLanguage('en');
    fit.resetAllData();
    fit.onboarded = true;
    fit.session = null;
    fit.awards.clear();
    fit.pendingAwards.clear();
    fit.resetRoute('home');
  });

  void phone(WidgetTester tester, Size size, {double textScale = 1.0}) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 20);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  }

  testWidgets('bottom bar shows 3 default shortcuts and More with Profile in Home header', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.bySemanticsLabel(sentenceCase(t.home)), findsOneWidget);
    expect(find.bySemanticsLabel(titleCase(t.progress)), findsOneWidget);
    expect(find.bySemanticsLabel(titleCase(t.exercises)), findsOneWidget);
    expect(find.bySemanticsLabel(t.navMore), findsOneWidget);
    expect(find.byType(ProfileAvatar), findsOneWidget);

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pump(const Duration(milliseconds: 500));
    expect(fit.route, 'settings');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'More sheet hides pinned tabs, keeps Weight and Settings, and highlights active unpinned route',
    (tester) async {
      phone(tester, const Size(390, 844));
      fit.goSettings();
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.bySemanticsLabel(t.navMore));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text(t.navMore), findsOneWidget);
      expect(find.bySemanticsLabel(t.navEditTitle), findsOneWidget);
      expect(find.text(sentenceCase(t.weightLabel)), findsOneWidget);
      expect(find.text(sentenceCase(t.settings)), findsOneWidget);
      expect(find.text(sentenceCase(t.profile)), findsOneWidget);
      expect(find.text(sentenceCase(t.home)), findsNothing);
      expect(find.text(titleCase(t.progress)), findsNothing);
      expect(find.text(titleCase(t.exercises)), findsNothing);

      final profileTile = tester.widget<Semantics>(find.bySemanticsLabel(sentenceCase(t.profile)).last);
      expect(profileTile.properties.selected, isTrue);

      await tester.tap(find.text(sentenceCase(t.settings)));
      await tester.pump(const Duration(milliseconds: 500));
      expect(fit.route, 'preferences');
    },
  );

  testWidgets('dismissing More sheet keeps active shortcut selected', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    final more = find.bySemanticsLabel(t.navMore);
    await tester.tap(more);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(t.navMore), findsOneWidget);

    await tester.tapAt(const Offset(20, 40));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    final homeSem = tester.widget<Semantics>(find.bySemanticsLabel(sentenceCase(t.home)));
    final moreSem = tester.widget<Semantics>(more);
    expect(homeSem.properties.selected, isTrue);
    expect(moreSem.properties.selected, isFalse);
  });

  testWidgets('More sheet pencil button opens customize sheet and resets to default', (tester) async {
    phone(tester, const Size(390, 844));
    fit.setNavShortcuts(['routines', 'tools', 'history']);
    fit.goNavShortcut('routines');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.bySemanticsLabel(t.navMore));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.bySemanticsLabel(t.navEditTitle));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text(t.navEditTitle), findsOneWidget);
    expect(find.text(t.alarmReset), findsOneWidget);

    await tester.tap(find.text(t.alarmReset));
    await tester.pump(const Duration(milliseconds: 400));
    expect(fit.navShortcuts, kDefaultNavShortcuts);
    expect(find.text(t.alarmReset), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home top bar fits cleanly at 320px and 390px with large text', (tester) async {
    fit.sessions.add(
      LoggedSession(DateTime(seasonNow().year, seasonNow().month, seasonNow().day), 1800, [
        LoggedExercise(fit.allExercises.first.id, 'Bench', 'chest', [LoggedSet(8, 60)]),
      ]),
    );
    for (final (size, scale) in [
      (const Size(320, 640), 1.0),
      (const Size(320, 640), 1.35),
      (const Size(390, 844), 1.0),
      (const Size(390, 844), 1.35),
    ]) {
      phone(tester, size, textScale: scale);
      fit.festiveOn = true;
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull, reason: 'size=$size scale=$scale');
      expect(find.byType(ProfileAvatar), findsOneWidget);

      fit.festiveOn = false;
      fit.notifyListeners();
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull, reason: 'no year pill size=$size scale=$scale');
      expect(find.byType(YearPill), findsNothing);
    }
  });

  testWidgets('Weight quick action in More opens bodyweight sheet', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    final ctx = tester.element(find.byType(Scaffold).first);
    showMoreNavSheet(ctx);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text(sentenceCase(t.weightLabel)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(tester.takeException(), isNull);
  });
}
