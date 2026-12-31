import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/start_sheet.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/day_off_sheet.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.startCountdown = false;
    setAppLanguage('en');
  });

  Future<void> frames(WidgetTester tester, [int n = 14]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  Future<void> open(WidgetTester tester, [String route = 'home']) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    fit.resetRoute(route);
    await tester.pumpWidget(const GymManeApp());
    await frames(tester);
  }

  Future<void> leave(WidgetTester tester) async {
    fit.resetRoute('home');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  }

  void routines(int n) {
    for (var i = 0; i < n; i++) {
      fit.toggleRoutineExercise(fit.createRoutine('Day $i'), 'EIeI8Vf');
    }
  }

  test('a ready-made plan is added once and only fills in what is missing', () {
    final full = kProgramTemplates.firstWhere((p) => p.id == 'fullbody');
    expect(fit.hasTemplate(full), isFalse);
    expect(fit.applyTemplate(full), 1);
    expect(fit.hasTemplate(full), isTrue);
    expect(fit.applyTemplate(full), 0);
    expect(fit.routinesInGroup(full.name).length, 1);
    final ppl = kProgramTemplates.firstWhere((p) => p.id == 'ppl');
    fit.applyTemplate(ppl);
    fit.deleteRoutine(fit.routinesInGroup(ppl.name).first.id);
    expect(fit.hasTemplate(ppl), isFalse);
    expect(fit.applyTemplate(ppl), 1);
    expect(fit.hasTemplate(ppl), isTrue);
    final names = [for (final r in fit.routinesInGroup(ppl.name)) r.name];
    expect(names.toSet().length, names.length);
  });

  testWidgets('the week is still there after scrolling Home down and back up', (tester) async {
    for (var i = 1; i < 30; i++) {
      fit.sessions.add(LoggedSession(DateTime.now().subtract(Duration(days: 7 * i)), 1800, []));
    }
    expect(fit.weeksToLookBack, greaterThan(20));
    routines(4);
    await open(tester);
    tester.view.physicalSize = const Size(1080, 1500);
    await frames(tester);
    final week = find.byKey(const ValueKey('home-weeks'), skipOffstage: false);
    double page() => tester.widget<PageView>(week).controller!.page!;
    final list = find.byKey(const PageStorageKey('home'));
    final home = tester.state<ScrollableState>(find.descendant(of: list, matching: find.byType(Scrollable)).first).position;
    Future<void> scroll(double to) async {
      home.animateTo(to, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      await frames(tester);
    }

    for (var round = 0; round < 2; round++) {
      await scroll(1200);
      expect(week, findsNothing);
      await scroll(0);
      expect(page(), 0);
    }
    await leave(tester);
  });

  testWidgets('each reason for a day off has its own colour in the week', (tester) async {
    await open(tester);
    final seen = <Color>{};
    for (final reason in StatsState.dayOffReasons) {
      fit.setDayOff(todayDate(), reason);
      await frames(tester);
      final icon = tester.widget<Icon>(
          find.descendant(of: find.byKey(const ValueKey('home-weeks')), matching: find.byIcon(dayOffFill(reason))));
      seen.add(icon.color!);
      final circle = tester.widget<AnimatedContainer>(
          find.ancestor(of: find.byIcon(dayOffFill(reason)), matching: find.byType(AnimatedContainer)).first);
      expect(((circle.decoration! as BoxDecoration).border! as Border).top.color, icon.color);
    }
    expect(seen.length, 4);
    for (final gc in [GymColors.dark, GymColors.light]) {
      expect({for (final r in StatsState.dayOffReasons) dayOffTint(gc, r)}.length, 4);
    }
    await leave(tester);
  });

  testWidgets('a day marked as trained offers to log the workout, and can stay just marked', (tester) async {
    await open(tester);
    final day = todayDate();
    showDayOffSheet(tester.element(find.byKey(const ValueKey('home-weeks'))), day);
    await frames(tester);
    await tester.tap(find.text(t.dayOffTrained));
    await frames(tester, 20);
    expect(fit.isCheckedIn(day), isTrue);
    expect(find.text(t.trainedWhat), findsOneWidget);
    await tester.tap(find.text(t.trainedJustMark));
    await frames(tester, 20);
    expect(find.text(t.trainedWhat), findsNothing);
    expect(fit.isCheckedIn(day), isTrue);
    await leave(tester);
  });

  testWidgets('many routines fold to three and the other options stay in reach', (tester) async {
    routines(14);
    await open(tester);
    showStartSheet(tester.element(find.byKey(const ValueKey('home-weeks'))));
    await frames(tester, 20);
    Finder rows() => find.descendant(of: find.byType(StartSheet), matching: find.textContaining('Day '));
    expect(rows(), findsNWidgets(3));
    expect(find.text(t.chooseFocusOption).hitTestable(), findsOneWidget);
    await tester.tap(find.text(t.startMoreRoutines(11)));
    await frames(tester, 20);
    expect(rows(), findsNWidgets(14));
    expect(find.text(t.chooseFocusOption).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    await leave(tester);
  });

  for (final (name, size, scale, lang) in [
    ('phone', const Size(392, 870), 1.0, 'en'),
    ('small phone with large text', const Size(320, 568), 1.5, 'es'),
    ('right to left', const Size(392, 870), 1.0, 'ar'),
  ]) {
    testWidgets('the exercise picker folds its tools and goes back up: $name', (tester) async {
      setAppLanguage(lang);
      fit.setLanguage(lang);
      await open(tester);
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      fit.startWorkout(['chest']);
      await frames(tester);
      fit.trainContinue();
      await frames(tester);
      final plus = find.byIcon(PhosphorIconsRegular.plus).hitTestable();
      final reset = find.byIcon(PhosphorIconsRegular.arrowCounterClockwise).hitTestable();
      expect(plus, findsOneWidget);
      expect(tester.getCenter(plus).dy, greaterThan(100));
      final list = find.byType(BackToTop);
      expect(list, findsOneWidget);
      final scroll = tester.widget<BackToTop>(list).controller;
      scroll.jumpTo(1200);
      await frames(tester);
      expect(tester.getCenter(plus).dy, lessThan(40));
      expect(tester.getCenter(reset).dy, lessThan(40));
      await tester.tap(find.bySemanticsLabel(t.backToTop));
      await frames(tester, 20);
      expect(scroll.offset, 0);
      scroll.jumpTo(600);
      await frames(tester);
      await tester.tap(find.bySemanticsLabel(t.searchAllExercises).last, warnIfMissed: false);
      await frames(tester, 20);
      expect(scroll.offset, 0);
      expect(tester.takeException(), isNull);
      await leave(tester);
      setAppLanguage('en');
    });
  }
}
