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

  Future<void> openEdit(WidgetTester tester, {bool settleGuard = true}) async {
    await tester.tap(find.bySemanticsLabel(t.navMore));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.bySemanticsLabel(t.navEditTitle));
    await tester.pump();
    if (settleGuard) await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> longPressDrag(WidgetTester tester, Finder from, Finder to) async {
    final start = tester.getCenter(from);
    final end = tester.getCenter(to);
    final gesture = await tester.startGesture(start);
    await tester.pump(const Duration(milliseconds: 260));
    for (var i = 1; i <= 6; i++) {
      await gesture.moveTo(Offset.lerp(start, end, i / 6)!);
      await tester.pump(const Duration(milliseconds: 20));
    }
    await gesture.up();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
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

      final profileTile = tester.widget<Semantics>(find.byKey(const ValueKey('nav-view-settings')));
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

  testWidgets('Start button sits dead-center in the edit bar tray', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await openEdit(tester);
    final trayCenter = tester.getCenter(find.byKey(const ValueKey('nav-bar-tray'))).dx;
    final startCenter = tester.getCenter(find.byKey(const ValueKey('nav-fixed-start'))).dx;
    expect((startCenter - trayCenter).abs(), lessThanOrEqualTo(2.0));

    await tester.tap(find.bySemanticsLabel(t.cancel));
    await tester.pump();
  });

  testWidgets('tapping fixed Start or More flashes hint feedback', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await openEdit(tester);
    expect(find.text(t.navEditHint), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-fixed-start')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(t.navFixedHint), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1700));
    expect(find.text(t.navEditHint), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-fixed-more')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(t.navFixedHint), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1700));
    await tester.tap(find.bySemanticsLabel(t.cancel));
    await tester.pump();
  });

  testWidgets('rapid double-tap guard ignores hide taps right after entering Edit Mode', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await openEdit(tester, settleGuard: false);
    await tester.tap(find.byKey(const ValueKey('nav-hide-history')));
    await tester.pump();
    expect(find.byKey(const ValueKey('nav-unhide-history')), findsNothing);
    expect(find.byKey(const ValueKey('nav-tile-history')), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byKey(const ValueKey('nav-hide-history')));
    await tester.pump();
    expect(find.byKey(const ValueKey('nav-unhide-history')), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(t.cancel));
    await tester.pump();
  });

  testWidgets('in-place Edit Mode cancels cleanly, flashes non-pinnable hint, and keeps Profile pinnable', (
    tester,
  ) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await openEdit(tester);
    expect(find.text(t.navEditTitle), findsOneWidget);
    expect(find.byKey(const ValueKey('nav-hide-settings')), findsNothing);
    expect(find.byKey(const ValueKey('nav-hide-preferences')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('nav-hide-notes')));
    await tester.pump();
    expect(find.byKey(const ValueKey('nav-unhide-notes')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-slot-0')));
    await tester.pump();
    expect(find.text(t.navTapToSwap), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav-tile-weight')));
    await tester.pump();
    expect(find.text(t.navMoreOnlyHint), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));

    await tester.tap(find.byKey(const ValueKey('nav-tile-preferences')));
    await tester.pump();
    expect(find.text(t.navMoreOnlyHint), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));

    await tester.tap(find.byKey(const ValueKey('nav-tile-settings')));
    await tester.pump();
    expect(
      tester.widget<Semantics>(find.byKey(const ValueKey('nav-slot-0'))).properties.label,
      sentenceCase(t.profile),
    );

    await tester.tap(find.bySemanticsLabel(t.cancel));
    await tester.pump();

    expect(find.text(t.navMore), findsOneWidget);
    expect(fit.navShortcuts, kDefaultNavShortcuts);
    expect(fit.navMoreHidden, isEmpty);
    expect(find.byKey(const ValueKey('nav-view-notes')), findsOneWidget);
  });

  testWidgets('in-place Edit Mode swaps slots, hides/unhides, saves on Done, and resets', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    await openEdit(tester);
    await tester.tap(find.byKey(const ValueKey('nav-slot-1')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('nav-tile-history')));
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('nav-hide-moments')));
    await tester.pump();
    expect(find.byKey(const ValueKey('nav-unhide-moments')), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(t.navDone));
    await tester.pump();

    expect(find.text(t.navMore), findsOneWidget);
    expect(fit.navShortcuts, ['home', 'history', 'exercises']);
    expect(fit.navMoreHidden, ['moments']);
    expect(find.byKey(const ValueKey('nav-view-moments')), findsNothing);
    expect(find.byKey(const ValueKey('nav-view-progress')), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(t.navEditTitle));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(t.alarmReset), findsOneWidget);

    await tester.ensureVisible(find.byKey(const ValueKey('nav-unhide-moments')));
    await tester.tap(find.byKey(const ValueKey('nav-unhide-moments')));
    await tester.pump();
    expect(find.byKey(const ValueKey('nav-tile-moments')), findsOneWidget);

    await tester.ensureVisible(find.text(t.alarmReset));
    await tester.tap(find.text(t.alarmReset));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel(t.navDone));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(fit.navShortcuts, kDefaultNavShortcuts);
    expect(fit.navMoreHidden, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Edit Mode supports bar reorder, More reorder, and cross-zone drag both ways', (tester) async {
    phone(tester, const Size(390, 844));
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    final ctx = tester.element(find.byType(Scaffold).first);
    showMoreNavSheet(ctx, startEditing: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    final slot0 = tester.getCenter(find.byKey(const ValueKey('nav-slot-0')));
    final slot2 = tester.getCenter(find.byKey(const ValueKey('nav-slot-2')));
    await tester.dragFrom(slot0, slot2 - slot0);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    await longPressDrag(
      tester,
      find.byKey(const ValueKey('nav-tile-history')),
      find.byKey(const ValueKey('nav-tile-tools')),
    );

    await longPressDrag(
      tester,
      find.byKey(const ValueKey('nav-tile-weight')),
      find.byKey(const ValueKey('nav-slot-1')),
    );
    expect(
      tester.widget<Semantics>(find.byKey(const ValueKey('nav-slot-1'))).properties.label,
      titleCase(t.progress),
    );

    await longPressDrag(
      tester,
      find.byKey(const ValueKey('nav-tile-routines')),
      find.byKey(const ValueKey('nav-slot-1')),
    );
    expect(
      tester.widget<Semantics>(find.byKey(const ValueKey('nav-slot-1'))).properties.label,
      titleCase(t.routines),
    );

    await tester.dragFrom(
      tester.getCenter(find.byKey(const ValueKey('nav-slot-0'))),
      tester.getCenter(find.byKey(const ValueKey('nav-tile-weight'))) -
          tester.getCenter(find.byKey(const ValueKey('nav-slot-0'))),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(
      tester.widget<Semantics>(find.byKey(const ValueKey('nav-slot-0'))).properties.label,
      titleCase(t.exercises),
    );

    await tester.dragFrom(
      tester.getCenter(find.byKey(const ValueKey('nav-slot-0'))),
      tester.getCenter(find.byKey(const ValueKey('nav-tile-nutrition'))) -
          tester.getCenter(find.byKey(const ValueKey('nav-slot-0'))),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.bySemanticsLabel(t.navDone));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(fit.navShortcuts, ['nutrition', 'routines', 'home']);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Edit Mode pins header and tray while scrolling More grid at 320px large text', (tester) async {
    phone(tester, const Size(320, 640), textScale: 1.35);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 500));

    final ctx = tester.element(find.byType(Scaffold).first);
    showMoreNavSheet(ctx, startEditing: true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    final cancelBefore = tester.getCenter(find.bySemanticsLabel(t.cancel));
    final doneBefore = tester.getCenter(find.bySemanticsLabel(t.navDone));
    final trayBefore = tester.getCenter(find.byKey(const ValueKey('nav-bar-tray')));

    await tester.tap(find.byKey(const ValueKey('nav-hide-notes')));
    await tester.pump();
    final scroll = find.byType(SingleChildScrollView).last;
    await tester.drag(scroll, const Offset(0, -500));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.getCenter(find.bySemanticsLabel(t.cancel)), cancelBefore);
    expect(tester.getCenter(find.bySemanticsLabel(t.navDone)), doneBefore);
    expect(tester.getCenter(find.byKey(const ValueKey('nav-bar-tray'))), trayBefore);
    expect(find.byKey(const ValueKey('nav-unhide-notes')), findsOneWidget);
    expect(find.text(t.alarmReset), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.bySemanticsLabel(t.cancel));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('Home top bar fits cleanly at 320px and 390px with large text', (tester) async {
    seasonNow = () => DateTime(2026, 12, 26);
    addTearDown(() => seasonNow = DateTime.now);
    fit.sessions.add(
      LoggedSession(DateTime(2026, 12, 20), 1800, [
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
      expect(find.byType(YearPill), findsOneWidget);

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
