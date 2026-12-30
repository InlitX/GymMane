import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/widgets/day_off_sheet.dart';
import 'package:gymmane/app/desktop.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/home_widget_views.dart';
import 'package:gymmane/widgets/scroll_away.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('rutinas en inicio', () {
    late List<String> ids;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      ids = fit.allExercises.take(6).map((e) => e.id).toList();
    });

    tearDown(() {
      if (fit.session != null) fit.saveAndExit();
    });

    String routineWith(String name, List<String> exs) {
      final r = fit.createRoutine(name);
      for (final id in exs) {
        fit.toggleRoutineExercise(r, id);
      }
      return r;
    }

    LoggedSession done(String routineId, int ago) =>
        LoggedSession(DateTime.now().copyWith(hour: 12).subtract(Duration(days: ago)), 1800, [
          LoggedExercise(ids[0], 'x', 'chest', [LoggedSet(8, 60)]),
        ], routineId: routineId);

    test('period tracking is off by default and can be enabled independently', () {
      expect(fit.periodTrackingEnabled, isFalse);
      fit.setPeriodTrackingEnabled(true);
      expect(fit.periodTrackingEnabled, isTrue);
      fit.persistNow();
    });

    testWidgets('period home card visibility follows tracking opt-in', (tester) async {
      fit.resetRoute('home');
      await tester.pumpWidget(const GymManeApp());
      await tester.pump();
      expect(find.byKey(const ValueKey('home-period-log')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);

      fit.setHomeOrder(['period', ...fit.homeOrderShown.where((id) => id != 'period')]);
      expect(fit.periodTrackingEnabled, isFalse);
      fit.setPeriodTrackingEnabled(true);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      fit.setPeriodTrackingEnabled(false);
      await tester.pump(const Duration(milliseconds: 500));

      fit.setPeriodTrackingEnabled(true);
      fit.loadPeriod({
        'on': true,
        'log': [
          {'id': 'active-period', 's': DateTime.now().toIso8601String().split('T').first},
        ],
      });
      fit.persistNow();
      await tester.pump();

      expect(fit.periodTrackingEnabled, isTrue);
      expect(fit.showPeriodCard, isTrue);
      expect(fit.route, 'home');
      expect(find.byKey(const ValueKey('home-period-log')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('home-period-log')),
          matching: find.text(t.periodCalendarIntro),
        ),
        findsOneWidget,
      );

      fit.togglePeriodCard();
      await tester.pump(const Duration(milliseconds: 500));
      expect(fit.periodTrackingEnabled, isTrue);
      expect(find.byKey(const ValueKey('home-period-log')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(fit.toJson()['showPeriodCard'], isFalse);

      fit.togglePeriodCard();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-log')), findsOneWidget);
      expect(find.text(t.periodCalendarIntro), findsOneWidget);

      expect(fit.homeOrderShown.first, 'period');
      expect(fit.toJson()['showPeriodCard'], isNull);

      fit.setPeriodTrackingEnabled(false);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-log')), findsNothing);
      expect(fit.periodEntries, isNotEmpty);
    });

    testWidgets('Today advisory follows estimated period dates after forecast opt-in', (tester) async {
      fit.resetRoute('home');
      final today = DateTime.now();
      final start = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 28));
      final end = start.add(const Duration(days: 4));
      fit.loadPeriod({
        'on': true,
        'log': [
          {
            'id': 'past-period',
            's': start.toIso8601String().substring(0, 10),
            'e': end.toIso8601String().substring(0, 10),
          },
        ],
      });

      await tester.pumpWidget(const GymManeApp());
      await tester.pump();
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsNothing);

      fit.setPeriodForecastEnabled(true);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsOneWidget);
      expect(find.text(t.periodTodayEstimatedAdvice), findsOneWidget);

      fit.setPeriodTrackingEnabled(false);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsNothing);
    });

    testWidgets('Home training advice follows its independent Period Log setting', (tester) async {
      fit.resetRoute('home');
      final today = DateTime.now();
      fit.loadPeriod({
        'on': true,
        'log': [
          {
            'id': 'active-period',
            's': DateTime(today.year, today.month, today.day).toIso8601String().substring(0, 10),
          },
        ],
      });

      await tester.pumpWidget(const GymManeApp());
      await tester.pump();
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsOneWidget);
      expect(find.text(t.periodTodayAdvice), findsOneWidget);

      fit.setPeriodAdviceEnabled(false);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsNothing);

      fit.setPeriodAdviceEnabled(true);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsOneWidget);

      fit.setPeriodTrackingEnabled(false);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const ValueKey('home-period-training-advisory')), findsNothing);
    });

    testWidgets('Home training advice appears below the Today card', (tester) async {
      fit.resetRoute('home');
      final today = DateTime.now();
      fit.loadPeriod({
        'on': true,
        'log': [
          {
            'id': 'active-period',
            's': DateTime(today.year, today.month, today.day).toIso8601String().substring(0, 10),
          },
        ],
      });

      await tester.pumpWidget(const GymManeApp());
      await tester.pump();

      final todayCard = find.byKey(const ValueKey('home-today-card'));
      final advice = find.byKey(const ValueKey('home-period-training-advisory'));
      expect(todayCard, findsOneWidget);
      expect(advice, findsOneWidget);
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(tester.getTopLeft(advice).dy, greaterThan(tester.getBottomLeft(todayCard).dy));
    });

    testWidgets('desktop Home training advice appears below the Today card', (tester) async {
      tester.view.physicalSize = const Size(1400, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(() => DesktopScope.forceWide = false);
      DesktopScope.forceWide = true;

      fit.resetRoute('home');
      final today = DateTime.now();
      fit.loadPeriod({
        'on': true,
        'log': [
          {
            'id': 'active-period',
            's': DateTime(today.year, today.month, today.day).toIso8601String().substring(0, 10),
          },
        ],
      });

      await tester.pumpWidget(const GymManeApp());
      await tester.pump();

      final todayCard = find.byKey(const ValueKey('home-today-card'));
      final advice = find.byKey(const ValueKey('home-period-training-advisory'));
      expect(todayCard, findsOneWidget);
      expect(advice, findsOneWidget);
      expect(find.byKey(const ValueKey('home-period-phase-banner')), findsNothing);
      expect(tester.getTopLeft(advice).dy, greaterThan(tester.getBottomLeft(todayCard).dy));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('Home Cards hides period visibility and order while tracking is off', (tester) async {
      fit.resetRoute('preferences/home');
      await tester.pumpWidget(const GymManeApp());
      await tester.pump();

      expect(find.text(t.periodLogTitle), findsNothing);
      final reorderButton = find.text(t.homeOrderRow);
      await tester.ensureVisible(reorderButton);
      await tester.tap(reorderButton);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('period')), findsNothing);
    });

    testWidgets('Home Cards exposes the Period visibility and reorder controls when enabled', (tester) async {
      if (!fit.showPeriodCard) fit.togglePeriodCard();
      fit.setHomeOrder([...fit.homeOrderShown.where((id) => id != 'period'), 'period']);
      fit.setPeriodTrackingEnabled(true);
      fit.persistNow();
      fit.resetRoute('preferences/home');
      await tester.pumpWidget(const GymManeApp());
      await tester.pump();

      final periodVisibility = find.text(t.periodLogTitle);
      expect(periodVisibility, findsOneWidget);
      await tester.ensureVisible(periodVisibility);
      await tester.tap(periodVisibility);
      await tester.pump(const Duration(milliseconds: 500));

      expect(fit.showPeriodCard, isFalse);
      expect(fit.periodTrackingEnabled, isTrue);

      final reorderButton = find.text(t.homeOrderRow);
      await tester.ensureVisible(reorderButton);
      await tester.tap(reorderButton);
      await tester.pumpAndSettle();
      final periodRow = find.byKey(const ValueKey('period'));
      expect(periodRow, findsOneWidget);
      final dragHandle = find.descendant(of: periodRow, matching: find.byType(ReorderableDragStartListener));
      await tester.ensureVisible(dragHandle);
      await tester.drag(dragHandle, const Offset(0, -700));
      await tester.pumpAndSettle();
      expect(fit.homeOrderShown.first, 'period');
    });

    group('#174 rutina de hoy hecha', () {
      test('tras hacerla no queda nada pendiente hoy', () {
        final r = routineWith('Básica', ids.take(2).toList());
        fit.weeklyPlan[DateTime.now().weekday] = r;
        expect(fit.pendingRoutinesOn(DateTime.now()).map((e) => e.id), [r]);

        fit.sessions.add(done(r, 0));
        expect(fit.pendingRoutinesOn(DateTime.now()), isEmpty);
        expect(fit.todayRoutine?.id, r);
      });

      testWidgets('#593 tocar la tarjeta de la rutina hecha abre su registro', (tester) async {
        final r = routineWith('Pecho', ids.take(2).toList());
        fit.weeklyPlan[DateTime.now().weekday] = r;
        final other = LoggedSession(DateTime.now().copyWith(hour: 12, minute: 30), 600, [
          LoggedExercise(ids[3], 'y', 'back', [LoggedSet(5, 40)]),
        ]);
        final mine = done(r, 0);
        fit.sessions.addAll([mine, other]);
        fit.resetRoute('home');
        await tester.pumpWidget(const GymManeApp());
        await tester.pump();

        await tester.tap(find.text(t.routineDoneToday));
        await tester.pump(const Duration(milliseconds: 400));
        expect(fit.route, 'workout');
        expect(fit.viewedSession, same(mine), reason: 'la de su rutina, no la última suelta');

        fit.popRoute();
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(find.text(t.trainAgain));
        await tester.pump(const Duration(milliseconds: 400));
        expect(fit.session, isNotNull, reason: 'el botón sigue empezando otra vez');
        expect(fit.route, isNot('workout'));
        fit.saveAndExit();
        await tester.pump(const Duration(seconds: 2));
      });
    });

    group('#176 rutinas en inicio', () {
      test('la última hecha va primero y las nunca hechas al final en su orden', () {
        final a = routineWith('A', [ids[0]]);
        final b = routineWith('B', [ids[1]]);
        final c = routineWith('C', [ids[2]]);
        final d = routineWith('D', [ids[3]]);
        fit.sessions.addAll([done(a, 5), done(c, 1), done(a, 9)]);

        expect(fit.routinesByLastDone.map((r) => r.id), [c, a, b, d]);
        expect(fit.lastDoneOf(b), isNull);
      });
    });

    group('#175 ajustes de inicio', () {
      test('las dos tarjetas se pueden quitar y se recuerdan', () async {
        expect(fit.showWeekStats, isTrue);
        expect(fit.showRoutineRow, isTrue);
        fit.toggleWeekStats();
        fit.toggleRoutineRow();
        fit.persistNow();
        fit.loadFromStore();
        expect(fit.showWeekStats, isFalse);
        expect(fit.showRoutineRow, isFalse);
      });

      test('las series de la tarjeta semanal son las de la semana', () {
        fit.sessions.add(
          LoggedSession(DateTime.now(), 600, [
            LoggedExercise(ids[0], 'x', 'chest', [LoggedSet(8, 60), LoggedSet(8, 60)]),
          ]),
        );
        expect(fit.weekSetCount, 2);
      });
    });
  });

  group('#234 tira de la semana', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      setAppLanguage('en');
    });

    test('con una rutina pendiente el día sale a medias, no hecho', () {
      fit.toggleMultiPlan();
      final a = fit.createRoutine('A');
      final b = fit.createRoutine('B');
      final today = DateTime.now().weekday;
      fit.togglePlanDay(today, a);
      fit.togglePlanDay(today, b);
      expect(fit.isDayPartial(fit.todayIndex), isFalse);

      fit.sessions.add(
        LoggedSession(DateTime.now().copyWith(hour: 12), 600, [
          LoggedExercise('x', 'X', 'chest', [LoggedSet(5, 60)]),
        ], routineId: a),
      );
      expect(fit.isDayDone(fit.todayIndex), isTrue);
      expect(fit.isDayPartial(fit.todayIndex), isTrue);

      fit.sessions.add(
        LoggedSession(DateTime.now().copyWith(hour: 12), 600, [
          LoggedExercise('x', 'X', 'chest', [LoggedSet(5, 60)]),
        ], routineId: b),
      );
      expect(fit.isDayPartial(fit.todayIndex), isFalse);
    });

    test('#672 cambiar el plan no desmarca los días ya hechos', () {
      fit.toggleMultiPlan();
      final a = fit.createRoutine('A');
      final b = fit.createRoutine('B');
      final i = fit.todayIndex == 0 ? 6 : fit.todayIndex - 1;
      final day = fit.todayIndex == 0 ? fit.dateForWeekday(0).subtract(const Duration(days: 1)) : fit.dateForWeekday(i);
      fit.togglePlanDay(day.weekday, a);
      LoggedSession done(int? left) => LoggedSession(day.copyWith(hour: 12), 600, [
            LoggedExercise('x', 'X', 'chest', [LoggedSet(5, 60)]),
          ], routineId: a, left: left);
      if (fit.todayIndex > 0) {
        fit.sessions.add(done(null));
        fit.togglePlanDay(day.weekday, b);
        expect(fit.isDayDone(i), isTrue);
        expect(fit.isDayPartial(i), isFalse);
        fit.sessions
          ..clear()
          ..add(done(1));
        expect(fit.isDayPartial(i), isTrue);
      }
      expect(LoggedSession.fromJson(done(1).toJson()).left, 1);
      fit.sessions.clear();
      final today = DateTime.now().weekday;
      final bench = fit.matchExerciseByName('Barbell Bench Press')!.id;
      for (final r in [a, b]) {
        fit.toggleRoutineExercise(r, bench);
        if (!fit.plannedOn(today, r)) fit.togglePlanDay(today, r);
      }
      for (final (r, left) in [(a, 1), (b, 0)]) {
        fit.startRoutine(fit.routines.firstWhere((x) => x.id == r));
        fit.session!.exercises.first.sets.first.done = true;
        fit.finishSession();
        expect(fit.sessions.last.left, left);
        fit.saveAndExit();
      }
      expect(done(0).toJson().containsKey('left'), isFalse);
    });

    test('un día con una sola rutina sigue igual que antes', () {
      final a = fit.createRoutine('A');
      fit.togglePlanDay(DateTime.now().weekday, a);
      fit.sessions.add(
        LoggedSession(DateTime.now().copyWith(hour: 12), 600, [
          LoggedExercise('x', 'X', 'chest', [LoggedSet(5, 60)]),
        ], routineId: a),
      );
      expect(fit.isDayPartial(fit.todayIndex), isFalse);
    });
  });

  group('widgets de inicio', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    tearDown(() {
      if (fit.session != null) fit.saveAndExit();
    });

    testWidgets('el widget de hoy dice hecho o no sin poner el día', (tester) async {
      Future<void> show(bool done) => tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: TodayWidgetView(gc: GymColors.dark, done: done, planned: true, streak: 0),
          ),
        ),
      );
      await show(false);
      expect(find.text('${DateTime.now().day}'), findsNothing);
      expect(find.byIcon(Icons.fitness_center_rounded), findsOneWidget);
      await show(true);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    testWidgets('el widget de la semana cuenta los días hechos', (tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: WeekWidgetView(
              gc: GymColors.dark,
              done: const [true, false, true, false, false, false, false],
              goal: 4,
            ),
          ),
        ),
      );
      expect(find.text('2'), findsOneWidget);
      expect(find.text('/4'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsNWidgets(2));
      final geo = WeekWidgetView.geometry(const Size(320, 150));
      final origin = tester.getTopLeft(find.byType(WeekWidgetView));
      final dots = find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.decoration is BoxDecoration &&
            (w.decoration as BoxDecoration).shape == BoxShape.circle,
      );
      expect(dots, findsNWidgets(7));
      for (var i = 0; i < 7; i++) {
        final c = tester.getCenter(dots.at(i)) - origin;
        expect(c.dx / 320, closeTo(geo[0] + geo[1] * i, 0.002));
        expect(c.dy / 150, closeTo(geo[2], 0.002));
      }
    });
  });

  group('objetivo semanal y racha', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    tearDown(() {
      if (fit.session != null) fit.saveAndExit();
    });

    String idOf(String name) => fit.matchExerciseByName(name)!.id;

    Routine routineOf(List<String> names) {
      final id = fit.createRoutine('Push');
      for (final name in names) {
        fit.toggleRoutineExercise(id, idOf(name));
      }
      return fit.routines.firstWhere((r) => r.id == id);
    }

    LoggedSession logged(DateTime at, List<LoggedSet> sets, {String id = 'push', String primary = 'chest'}) =>
        LoggedSession(at, 600, [LoggedExercise(id, id, primary, sets)]);

    group('#117 objetivo semanal por días', () {
      test('dos sesiones el mismo día son un día', () {
        fit.sessions.add(logged(DateTime.now(), [LoggedSet(5, 60)]));
        fit.sessions.add(logged(DateTime.now(), [LoggedSet(5, 60)]));
        expect(fit.daysDoneThisWeek, 1);
      });

      test('marcar y desmarcar un día lo deja como estaba', () {
        final before = fit.daysDoneThisWeek;
        fit.toggleCheckin(fit.todayIndex);
        expect(fit.daysDoneThisWeek, before + 1);
        fit.toggleCheckin(fit.todayIndex);
        expect(fit.daysDoneThisWeek, before);
        expect(fit.currentStreak, 0);
      });
    });

    group('#85 racha con calendario', () {
      test('un día sin rutina no rompe la racha', () {
        final today = DateTime.now();
        final yesterday = DateTime(today.year, today.month, today.day - 1);
        final before = DateTime(today.year, today.month, today.day - 2, 18);
        fit.sessions.add(logged(today, [LoggedSet(5, 60)]));
        fit.sessions.add(logged(before, [LoggedSet(5, 60)]));
        expect(fit.currentStreak, 1);

        final r = routineOf(['Barbell Bench Press']);
        for (var d = 1; d <= 7; d++) {
          if (d != yesterday.weekday) fit.assignRoutineToDay(d, r.id);
        }
        expect(fit.currentStreak, 2);
      });

      test('un día marcado como enfermo no rompe la racha ni cuenta', () {
        final today = DateTime.now();
        final yesterday = DateTime(today.year, today.month, today.day - 1);
        fit.sessions.add(logged(today, [LoggedSet(5, 60)]));
        fit.sessions.add(logged(DateTime(today.year, today.month, today.day - 2, 18), [LoggedSet(5, 60)]));
        expect(fit.currentStreak, 1);
        fit.setDayOff(yesterday, 'sick');
        expect(fit.dayOffOn(yesterday), 'sick');
        expect(fit.currentStreak, 2);
        fit.setDayOff(yesterday, null);
        expect(fit.currentStreak, 1);
      });

      test('marcar un día como entrenado quita el motivo y al revés', () {
        final today = DateTime.now();
        final day = DateTime(today.year, today.month, today.day - 1);
        fit.setDayOff(day, 'travel');
        fit.setCheckedIn(day, true);
        expect(fit.dayOffOn(day), isNull);
        expect(fit.isCheckedIn(day), isTrue);
        fit.setDayOff(day, 'rest');
        expect(fit.isCheckedIn(day), isFalse);
        expect(fit.dayOffOn(day), 'rest');
      });

      test('los días libres sobreviven a guardar y cargar', () {
        final today = DateTime.now();
        final day = DateTime(today.year, today.month, today.day - 3);
        fit.setDayOff(day, 'injury');
        fit.persistNow();
        fit.loadFromStore();
        expect(fit.dayOffOn(day), 'injury');
      });

      test('con rotación, dos días de descanso seguidos no rompen la racha y tres sí', () {
        final today = DateTime.now();
        DateTime ago(int d) => DateTime(today.year, today.month, today.day - d, 18);
        fit.setRotation(true);
        fit.toggleRotationRoutine(routineOf(['Barbell Bench Press']).id);
        fit.sessions.add(logged(ago(0), [LoggedSet(5, 60)]));
        fit.sessions.add(logged(ago(3), [LoggedSet(5, 60)]));
        expect(fit.currentStreak, 2);
        fit.sessions.add(logged(ago(7), [LoggedSet(5, 60)]));
        expect(fit.currentStreak, 2);
      });
    });

    group('#488 racha por objetivo semanal', () {
      DateTime on(int week, int day) {
        final w = fit.weekStartDate;
        return DateTime(w.year, w.month, w.day + 7 * week + day, 18);
      }

      void train(int week, List<int> days) {
        for (final d in days) {
          fit.sessions.add(logged(on(week, d), [LoggedSet(5, 60)]));
        }
      }

      void goal(int n) => fit.updateProfile(weeklyGoalDelta: n - fit.profile.weeklyGoal);

      setUp(() => goal(3));

      test('entrenar otros días que los del plan no rompe la racha si se llega al objetivo', () {
        final r = routineOf(['Barbell Bench Press']);
        for (final i in [4, 5, 6]) {
          fit.assignRoutineToDay(fit.weekdayAt(i), r.id);
        }
        train(-1, [0, 1, 2]);
        train(-2, [0, 1, 2]);
        expect(fit.currentStreak, 0);
        fit.toggleStreakByGoal();
        expect(fit.currentStreak, 6);
      });

      test('una semana acabada por debajo del objetivo rompe la racha', () {
        fit.toggleStreakByGoal();
        train(-1, [1, 3, 5]);
        train(-2, [0, 6]);
        train(-3, [0, 1, 2]);
        expect(fit.currentStreak, 3);
      });

      test('la semana en curso no rompe la racha y suma lo que lleva', () {
        fit.toggleStreakByGoal();
        train(-1, [0, 2, 4]);
        train(-2, [1, 3, 5]);
        expect(fit.currentStreak, 6);
        fit.sessions.add(logged(DateTime.now(), [LoggedSet(5, 60)]));
        expect(fit.currentStreak, 7);
      });

      test('cada día libre baja el objetivo de esa semana', () {
        fit.toggleStreakByGoal();
        train(-1, [0, 2]);
        train(-2, [0, 1, 2]);
        expect(fit.currentStreak, 0);
        fit.setDayOff(on(-1, 4), 'sick');
        expect(fit.currentStreak, 5);
      });

      test('la primera semana, aunque sea corta, no rompe la racha', () {
        fit.toggleStreakByGoal();
        train(-1, [0, 1, 2]);
        train(-2, [6]);
        expect(fit.currentStreak, 4);
      });

      test('un objetivo de más de siete días pide la semana entera', () {
        fit.toggleStreakByGoal();
        goal(10);
        train(-1, [0, 1, 2, 3, 4, 5, 6]);
        train(-2, [0, 1, 2, 3, 4, 5]);
        train(-3, [0]);
        expect(fit.currentStreak, 7);
      });

      test('con rotación cuenta solo el objetivo semanal', () {
        fit.setRotation(true);
        fit.toggleRotationRoutine(routineOf(['Barbell Bench Press']).id);
        fit.toggleStreakByGoal();
        train(-1, [0, 1, 2]);
        train(-2, [0, 1, 2]);
        expect(fit.currentStreak, 6);
      });

      test('las semanas empiezan el día elegido en ajustes', () {
        fit.toggleStreakByGoal();
        goal(2);
        fit.setWeekStart(DateTime.monday);
        train(-1, [5, 6]);
        train(-2, [0, 1]);
        train(-3, [0]);
        expect(fit.currentStreak, 5);
        fit.setWeekStart(DateTime.sunday);
        expect(fit.currentStreak, lessThan(5));
      });
    });
  });

  group('hábitos y ajustes de inicio', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    String bench() => fit.matchExerciseByName('Barbell Bench Press')!.id;

    group('hábitos (recordatorio inteligente)', () {
      void logAt(DateTime when, int minutes) {
        fit.sessions.add(
          LoggedSession(when, minutes * 60, [
            LoggedExercise(bench(), 'Bench', 'chest', [LoggedSet(5, 60)]),
          ]),
        );
      }

      test('sin historial no hay hábito', () {
        expect(fit.usualWeekdays, isEmpty);
        expect(fit.usualStartMinute, isNull);
        expect(fit.hasTrainingHabit, isFalse);
      });

      test('saca los días que más entrenas y la hora de siempre', () {
        final monday = DateTime(2026, 9, 7, 20, 0);
        for (var week = 0; week < 3; week++) {
          logAt(monday.add(Duration(days: 7 * week)), 60);
          logAt(monday.add(Duration(days: 7 * week + 2)), 60);
        }
        expect(fit.usualWeekdays, [1, 3]);
        expect(fit.usualStartMinute, 19 * 60);
        expect(fit.hasTrainingHabit, isTrue);
      });

      test('el foco de hoy sigue siendo uno de los tres días', () {
        final today = DateTime.now();
        for (var week = 1; week <= 3; week++) {
          fit.sessions.add(
            LoggedSession(today.copyWith(hour: 12).subtract(Duration(days: 7 * week)), 3600, [
              LoggedExercise(bench(), 'Bench', 'chest', [LoggedSet(5, 60)]),
            ]),
          );
        }
        expect(fit.familyOnWeekday(today.weekday), 'push');
        expect(fit.suggestedFocus.muscles, contains('chest'));
      });
    });

    group('ajustes nuevos', () {
      test('el objetivo semanal es el que se enseña en el anillo', () {
        fit.updateProfile(weeklyGoalDelta: 10 - fit.profile.weeklyGoal);
        expect(fit.weeklyTarget, 10);
        expect(fit.goalPct, 0);
      });

      test('el foco de hoy se puede apagar y se guarda', () {
        expect(fit.showFocus, isTrue);
        fit.toggleFocusCard();
        final saved = fit.toJson();
        fit.resetAllData();
        fit.applyBackup(saved);
        expect(fit.showFocus, isFalse);
      });

      test('la hora del aviso se guarda y se puede quitar', () {
        fit.setTrainReminder(19 * 60 + 30);
        final saved = fit.toJson();
        fit.resetAllData();
        fit.applyBackup(saved);
        expect(fit.trainReminderMin, 19 * 60 + 30);
        fit.setTrainReminder(null);
        expect(fit.trainReminderMin, isNull);
      });
    });
  });

  group('tarjeta que se aleja', () {
    Future<ScrollController> pump(WidgetTester tester) async {
      final ctrl = ScrollController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: ctrl,
              child: Column(
                children: [
                  const SizedBox(height: 80),
                  const ScrollAway(child: SizedBox(key: Key('card'), height: 200)),
                  const SizedBox(height: 2000),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      return ctrl;
    }

    double progress(WidgetTester tester) =>
        tester.state<ScrollAwayState>(find.byType(ScrollAway)).progress.value;

    double opacity(WidgetTester tester) => tester
        .widget<Opacity>(find.descendant(of: find.byType(ScrollAway), matching: find.byType(Opacity)))
        .opacity;

    testWidgets('quieta arriba, a medias al bajar y del todo cuando sale', (tester) async {
      final ctrl = await pump(tester);
      expect(progress(tester), 0);
      expect(opacity(tester), 1);

      ctrl.jumpTo(10);
      await tester.pump();
      expect(progress(tester), 0);

      ctrl.jumpTo(148);
      await tester.pump();
      expect(progress(tester), closeTo(0.5, 0.001));
      expect(opacity(tester), inExclusiveRange(0, 1));

      ctrl.jumpTo(600);
      await tester.pump();
      expect(progress(tester), 1);
      expect(opacity(tester), 0);

      ctrl.jumpTo(0);
      await tester.pump();
      expect(progress(tester), 0);
      expect(opacity(tester), 1);
    });

    testWidgets('en cascada: cada tarjeta espera a llegar arriba para irse', (tester) async {
      final ctrl = ScrollController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: ctrl,
              child: const Column(
                children: [
                  ScrollAway(key: Key('a'), child: SizedBox(height: 200)),
                  ScrollAway(key: Key('b'), child: SizedBox(height: 200)),
                  SizedBox(height: 2000),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      double of(String k) => tester.state<ScrollAwayState>(find.byKey(Key(k))).progress.value;

      ctrl.jumpTo(100);
      await tester.pump();
      expect(of('a'), closeTo(0.5, 0.001));
      expect(of('b'), 0);

      ctrl.jumpTo(130);
      await tester.pump();
      expect(of('b'), 0);

      ctrl.jumpTo(300);
      await tester.pump();
      expect(of('a'), 1);
      expect(of('b'), inExclusiveRange(0, 1));
    });

    testWidgets('sin animaciones del sistema no se mueve', (tester) async {
      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SingleChildScrollView(child: ScrollAway(child: SizedBox(height: 200))),
          ),
        ),
      );
      expect(find.byType(Transform), findsNothing);
    });
  });

  testWidgets('the home week goes back and a past day can be filled in', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    setAppLanguage('en');
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    fit.resetRoute('home');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    final week = find.byKey(const ValueKey('home-weeks'));
    expect(find.text(t.nutritionToday), findsNothing);
    await tester.fling(week, const Offset(300, 0), 1200);
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    final day = shiftDays(fit.weekStartDate, -5);
    expect(find.text(t.nutritionToday), findsOneWidget);
    await tester.tap(find.descendant(of: week, matching: find.text('${day.day}')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.longDate(day)), findsOneWidget);
    await tester.tap(find.text(dayOffLabel('travel')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(fit.dayOffOn(day), 'travel');
    await tester.tap(find.text(t.nutritionToday));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text(t.nutritionToday), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });
}
