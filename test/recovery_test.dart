import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/recovery.dart';
import 'package:gymmane/screens/recovery_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/wear/wear_sync.dart';
import 'package:gymmane/widgets/ruler_picker.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
    fit.resetAllData();
    fit.onboarded = true;
  });

  test('viene encendido y se puede apagar', () {
    expect(fit.recoveryOn, isTrue);
    fit.setRecoveryOn(false);
    expect(fit.recoveryOn, isFalse);
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.recoveryOn, isFalse);
  });

  test('la semana separa calor, frío y respiración, y el contraste cuenta en los dos', () {
    fit.addRecovery(kind: 'sauna', sec: 15 * 60, tempC: 80, rounds: 2);
    fit.addRecovery(kind: 'cold', sec: 3 * 60, tempC: 8);
    fit.addRecovery(kind: 'contrast', sec: 10 * 60, coldSec: 2 * 60, rounds: 3);
    fit.addRecovery(kind: 'breath', sec: 5 * 60, pattern: 'box');
    final week = fit.recoveryWeek;
    expect(week.heat, 25 * 60);
    expect(week.cold, 5 * 60);
    expect(week.breath, 5 * 60);
    expect(week.sessions, 4);
    expect(fit.recoveryWeekKinds.nonNulls, ['sauna']);
  });

  test('lo de semanas anteriores no entra en esta semana', () {
    fit.addRecovery(kind: 'sauna', sec: 600, date: fit.weekStartDate.subtract(const Duration(days: 2)));
    expect(fit.recoveryWeek.sessions, 0);
    expect(fit.recoveryStreakWeeks, 1);
    fit.addRecovery(kind: 'sauna', sec: 600);
    expect(fit.recoveryStreakWeeks, 2);
  });

  test('borrar y deshacer', () {
    final e = fit.addRecovery(kind: 'cold', sec: 120);
    fit.removeRecovery(e.id);
    expect(fit.recovery, isEmpty);
    fit.restoreRecovery(e);
    expect(fit.recovery.single.id, e.id);
  });

  test('va en la copia de seguridad y vuelve igual', () {
    fit.setRecoveryOn(false);
    fit.addRecovery(kind: 'sauna', sec: 900, tempC: 85.5, rounds: 3, note: 'Muy bien');
    fit.addRecovery(kind: 'contrast', sec: 600, coldSec: 180, coldTempC: 6);
    final saved = fit.toJson();
    fit.resetAllData();
    expect(fit.recovery, isEmpty);
    expect(fit.recoveryOn, isTrue);
    fit.applyBackup(saved);
    expect(fit.recoveryOn, isFalse);
    expect(fit.recovery.length, 2);
    final sauna = fit.recovery.firstWhere((e) => e.kind == 'sauna');
    expect(sauna.tempC, 85.5);
    expect(sauna.rounds, 3);
    expect(sauna.note, 'Muy bien');
    expect(fit.recovery.firstWhere((e) => e.kind == 'contrast').coldSec, 180);
  });

  test('un registro raro en el JSON no rompe la carga', () {
    expect(RecoveryEntry.fromJson({'k': 'lava', 'd': '2026-11-19T10:00:00.000'}), isNull);
    expect(RecoveryEntry.fromJson({'k': 'sauna'}), isNull);
    expect(RecoveryEntry.fromJson({'k': 'sauna', 'd': '2026-11-19T10:00:00.000', 's': 600})!.sec, 600);
  });

  test('las respiraciones tienen sus fases en orden', () {
    final box = kBreathPatterns.firstWhere((p) => p.id == 'box');
    expect(box.phases.map((p) => p.$1).toList(), ['in', 'hold', 'out', 'rest']);
    expect(box.cycle, 16);
    final even = kBreathPatterns.firstWhere((p) => p.id == 'even');
    expect(even.phases.map((p) => p.$1).toList(), ['in', 'out']);
  });

  test('el plan de sauna intercala descansos y no deja uno al final', () {
    final plan = recoveryPlan('sauna', heat: 900, rest: 300, rounds: 3);
    expect(plan.map((p) => p.$1).toList(), ['heat', 'rest', 'heat', 'rest', 'heat']);
    expect(recoveryPlan('contrast', heat: 600, cold: 120, rounds: 2).map((p) => p.$1).toList(),
        ['heat', 'cold', 'heat', 'cold']);
    expect(recoveryPlan('cold', heat: 120), [('cold', 120)]);
  });

  test('la fase en curso y lo que falta', () {
    final plan = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);
    expect(phaseAt(plan, 0), (index: 0, left: 600, into: 0));
    expect(phaseAt(plan, 650), (index: 1, left: 70, into: 50));
    expect(phaseAt(plan, 2000).index, plan.length);
  });

  test('parar a medias guarda solo lo hecho, y el frío de más también cuenta', () {
    final plan = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);
    final half = recoveryDone(plan, 900);
    expect(half.heat, 600 + 180);
    expect(half.rest, 120);
    expect(half.rounds, 2);
    final cold = recoveryDone(recoveryPlan('cold', heat: 120), 150);
    expect(cold.cold, 150);
    expect(cold.rounds, 1);
  });

  test('metas, valoración y marcas se guardan', () {
    fit.setRecoveryGoals(heat: 45, cold: 15);
    final e = fit.addRecovery(kind: 'cold', sec: 190);
    fit.addRecovery(kind: 'breath', sec: 600, pattern: 'retention', holds: [62, 95, 80]);
    fit.addRecovery(kind: 'sauna', sec: 1800, restSec: 600, rounds: 3);
    fit.setRecoveryFeel(e.id, 4);
    fit.seeRecoveryTip();
    expect(fit.bestColdSec, 190);
    expect(fit.bestHoldSec, 95);
    final saved = fit.toJson();
    fit.resetAllData();
    fit.applyBackup(saved);
    expect(fit.heatGoalMin, 45);
    expect(fit.coldGoalMin, 15);
    expect(fit.recoveryTipSeen, isTrue);
    expect(fit.recovery.firstWhere((x) => x.kind == 'cold').feel, 4);
    expect(fit.recovery.firstWhere((x) => x.kind == 'breath').holds, [62, 95, 80]);
    expect(fit.recovery.firstWhere((x) => x.kind == 'sauna').restSec, 600);
  });

  group('#491 sesiones en otro día', () {
    DateTime on(int week, int day, [int hour = 0]) {
      final w = fit.weekStartDate;
      return DateTime(w.year, w.month, w.day + 7 * week + day, hour);
    }

    test('una sesión pasada cuenta en su día y su semana', () {
      fit.addRecovery(kind: 'sauna', sec: 600, date: on(0, 0));
      fit.addRecovery(kind: 'cold', sec: 120, date: on(-1, 3, 19));
      expect(fit.recoveryWeekKinds, ['sauna', null, null, null, null, null, null]);
      expect(fit.recoveryWeek.sessions, 1);
      expect(fit.recoveryWeek.cold, 0);
      expect(fit.recoveryStreakWeeks, 2);
    });

    test('editar mantiene el id, cambia la fecha y reordena sin duplicar', () {
      final a = fit.addRecovery(kind: 'sauna', sec: 600, date: on(-1, 2));
      final b = fit.addRecovery(kind: 'cold', sec: 120, date: on(-1, 4));
      fit.addRecovery(kind: 'cold', sec: 150, date: on(-1, 1, 8), feel: 4, note: 'Lago', replacing: b);
      expect(fit.recovery.length, 2);
      expect(fit.recovery.first.id, b.id);
      expect(fit.recovery.last.id, a.id);
      final edited = fit.recovery.first;
      expect(edited.date, on(-1, 1, 8));
      expect(edited.sec, 150);
      expect(edited.feel, 4);
      expect(edited.note, 'Lago');
    });

    test('pasar una sesión a esta semana la suma a esta semana', () {
      final e = fit.addRecovery(kind: 'sauna', sec: 900, date: on(-1, 5));
      expect(fit.recoveryWeek.sessions, 0);
      fit.addRecovery(kind: 'sauna', sec: 900, date: on(0, 0), replacing: e);
      expect(fit.recoveryWeek.sessions, 1);
      expect(fit.recoveryWeek.heat, 900);
    });

    test('lo editado va en la copia de seguridad', () {
      final e = fit.addRecovery(kind: 'breath', sec: 300, pattern: 'box', holds: [40]);
      fit.addRecovery(
        kind: 'breath',
        sec: e.sec,
        pattern: e.pattern,
        holds: e.holds,
        date: on(-1, 6, 21),
        feel: 5,
        replacing: e,
      );
      final saved = fit.toJson();
      fit.resetAllData();
      fit.applyBackup(saved);
      final back = fit.recovery.single;
      expect(back.id, e.id);
      expect(back.date, on(-1, 6, 21));
      expect(back.pattern, 'box');
      expect(back.holds, [40]);
      expect(back.feel, 5);
    });

    test('una hora que aún no llegó no vale', () {
      final now = DateTime.now();
      expect(fit.recoveryInFuture(now), isFalse);
      expect(fit.recoveryInFuture(now.subtract(const Duration(hours: 3))), isFalse);
      expect(fit.recoveryInFuture(now.add(const Duration(minutes: 5))), isTrue);
    });
  });

  group('#565 el temporizador sobrevive a que maten la app', () {
    setUp(() => ProgressReminder.instance.enabled = false);
    tearDown(() => ProgressReminder.instance.enabled = true);

    void killAndReopen() {
      fit.recoveryLive = null;
      fit.loadFromStore();
    }

    void startedAgo(String kind, List<(String, int)> plan, Duration ago, {double? tempC}) {
      fit.startRecoveryLive(kind, plan, tempC: tempC);
      final live = fit.recoveryLive!;
      fit.recoveryLive = RecoverySession(
        kind: kind,
        clock: PhaseClock(plan: plan, startedAt: DateTime.now().subtract(ago), openEnd: live.clock.openEnd),
        tempC: live.tempC,
      );
      fit.persistNow();
    }

    test('empezar se guarda al momento y vuelve igual', () {
      final plan = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);
      fit.startRecoveryLive('sauna', plan, tempC: 85);
      killAndReopen();
      final live = fit.recoveryLive!;
      expect(live.kind, 'sauna');
      expect(live.clock.plan, plan);
      expect(live.clock.openEnd, isFalse);
      expect(live.tempC, 85);
      expect(live.clock.elapsedAt(DateTime.now()), lessThan(3));
    });

    test('el frío no tiene final y sigue contando', () {
      startedAgo('cold', recoveryPlan('cold', heat: 120), const Duration(seconds: 300));
      killAndReopen();
      expect(fit.recoveryLive!.clock.openEnd, isTrue);
      expect(fit.recoveryLive!.clock.elapsedAt(DateTime.now()), closeTo(300, 2));
    });

    test('pausa, seguir y saltar sobreviven a reabrir', () {
      final plan = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);
      startedAgo('sauna', plan, const Duration(seconds: 100));
      final now = DateTime.now();
      fit.pauseRecoveryLive(at: now);
      killAndReopen();
      expect(fit.recoveryLive!.clock.paused, isTrue);
      expect(fit.recoveryLive!.clock.elapsedAt(now.add(const Duration(minutes: 5))), closeTo(100, 1));
      fit.resumeRecoveryLive(at: now.add(const Duration(seconds: 60)));
      fit.skipRecoveryPhase(at: now.add(const Duration(seconds: 60)));
      killAndReopen();
      final clock = fit.recoveryLive!.clock;
      expect(clock.paused, isFalse);
      expect(clock.phase(now.add(const Duration(seconds: 60))).index, 1);
    });

    test('terminar guarda lo hecho y cierra la sesión', () {
      startedAgo('cold', recoveryPlan('cold', heat: 120), const Duration(seconds: 150), tempC: 4);
      final result = fit.finishRecoveryLive()!;
      expect(result.done.cold, closeTo(150, 2));
      expect(result.entry!.kind, 'cold');
      expect(result.entry!.sec, closeTo(150, 2));
      expect(result.entry!.tempC, 4);
      expect(result.entry!.note, isEmpty);
      expect(fit.recoveryLive, isNull);
      killAndReopen();
      expect(fit.recoveryLive, isNull);
      expect(fit.recovery.single.kind, 'cold');
      expect(fit.finishRecoveryLive(), isNull);
    });

    test('la pantalla sigue encendida mientras corre, también tras pausar o saltar', () {
      fit.keepScreenOn = false;
      expect(fit.screenStaysOn, isFalse);
      fit.startRecoveryLive('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2));
      expect(fit.screenStaysOn, isTrue);
      fit.pauseRecoveryLive();
      fit.resumeRecoveryLive();
      fit.skipRecoveryPhase();
      expect(fit.screenStaysOn, isTrue);
      fit.finishRecoveryLive();
      expect(fit.screenStaysOn, isFalse);
      fit.keepScreenOn = true;
    });

    test('menos de 10 s no se guarda', () {
      fit.startRecoveryLive('cold', recoveryPlan('cold', heat: 120));
      expect(fit.finishRecoveryLive()!.entry, isNull);
      expect(fit.recovery, isEmpty);
      expect(fit.recoveryLive, isNull);
    });

    test('un plan que acabó con la app cerrada se guarda tal cual se planeó', () {
      final plan = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);
      startedAgo('sauna', plan, const Duration(hours: 1));
      killAndReopen();
      final result = fit.finishRecoveryLive()!;
      expect(result.done.heat, 1200);
      expect(result.done.rest, 120);
      expect(result.done.rounds, 2);
      expect(DateTime.now().difference(result.entry!.date).inMinutes, closeTo(38, 1));
    });

    test('una sauna olvidada más de 6 h se guarda tal cual se planeó, una sola vez', () {
      startedAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), const Duration(hours: 7));
      killAndReopen();
      killAndReopen();
      expect(fit.recoveryLive, isNull);
      expect(fit.recovery, hasLength(1));
      final saved = fit.recovery.single;
      expect((saved.kind, saved.sec, saved.restSec, saved.rounds), ('sauna', 1200, 120, 2));
      expect(DateTime.now().difference(saved.date).inMinutes, closeTo(7 * 60 - 22, 1));
    });

    test('un frío olvidado más de 6 h se guarda hasta la meta, sin el tiempo de más', () {
      startedAgo('cold', recoveryPlan('cold', heat: 120), const Duration(hours: 7), tempC: 8);
      killAndReopen();
      expect(fit.recoveryLive, isNull);
      final saved = fit.recovery.single;
      expect((saved.kind, saved.sec, saved.tempC), ('cold', 120, 8));
      expect(DateTime.now().difference(saved.date).inMinutes, closeTo(7 * 60 - 2, 1));
    });

    test('un contraste en pausa olvidado más de 6 h se guarda hasta la pausa', () {
      final plan = recoveryPlan('contrast', heat: 300, cold: 60, rounds: 2);
      final started = DateTime.now().subtract(const Duration(hours: 7));
      final pausedAt = started.add(const Duration(seconds: 330));
      fit.startRecoveryLive('contrast', plan);
      fit.recoveryLive = RecoverySession(
        kind: 'contrast',
        clock: PhaseClock(plan: plan, startedAt: started, pausedAt: pausedAt),
      );
      fit.persistNow();
      killAndReopen();
      expect(fit.recoveryLive, isNull);
      final saved = fit.recovery.single;
      expect((saved.sec, saved.coldSec, saved.rounds), (300, 30, 1));
      expect(saved.date, pausedAt);
    });

    test('una sesión de menos de 6 h sigue en marcha al volver', () {
      startedAgo('cold', recoveryPlan('cold', heat: 120), const Duration(hours: 5));
      killAndReopen();
      expect(fit.recoveryLive, isNotNull);
      expect(fit.recovery, isEmpty);
    });

    test('una sesión guardada rota no rompe la carga', () {
      fit.restoreRecoveryLive({'k': 'sauna', 'c': 'roto'});
      expect(fit.recoveryLive, isNull);
      final breath = {'s': '2026-01-01', 'p': [['heat', 60]]};
      expect(RecoverySession.fromJson({'k': 'breath', 'c': breath}), isNull);
    });

    test('una copia de seguridad ni trae ni pisa la sesión en curso, como el entreno', () {
      fit.startRecoveryLive('contrast', recoveryPlan('contrast', heat: 600, cold: 60, rounds: 3));
      final saved = fit.toJson();
      expect((saved['recovery'] as Map).containsKey('live'), isFalse);
      fit.resetAllData();
      fit.applyBackup(saved);
      expect(fit.recoveryLive, isNull);
      fit.startRecoveryLive('sauna', recoveryPlan('sauna', heat: 600));
      fit.applyBackup(saved);
      expect(fit.recoveryLive!.kind, 'sauna');
    });

    test('el reloj no recibe la sesión del móvil', () {
      fit.startRecoveryLive('contrast', recoveryPlan('contrast', heat: 600, cold: 60, rounds: 3));
      expect(fit.toJson()['recoveryLive'], isNotNull);
      expect(mirrorPhone({}, fit.toJson()).containsKey('recoveryLive'), isFalse);
    });
  });

  void liveAgo(String kind, List<(String, int)> plan, int sec) {
    fit.recoveryLive = RecoverySession(
      kind: kind,
      clock: PhaseClock(
        plan: plan,
        startedAt: DateTime.now().subtract(Duration(seconds: sec)),
        openEnd: kind == 'cold',
      ),
    );
    fit.persistNow();
  }

  Future<void> settle(WidgetTester tester, [int steps = 12]) async {
    for (var i = 0; i < steps; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> openSheet(WidgetTester tester, String kind, {RecoveryEntry? entry}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(tester.view.resetPhysicalSize);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: Builder(builder: (context) {
        return Center(
          child: TextButton(
              onPressed: () => showRecoverySheet(context, kind, entry: entry), child: const Text('open')),
        );
      })),
    ));
    await tester.tap(find.text('open'));
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  group('#565 la pantalla retoma el temporizador', () {
    setUp(() {
      ProgressReminder.instance.enabled = false;
      setAppLanguage('es');
    });
    tearDown(() => ProgressReminder.instance.enabled = true);

    testWidgets('empezar crea la sesión en curso', (tester) async {
      await openSheet(tester, 'cold');
      await tester.ensureVisible(find.text(t.recoveryStart));
      await tester.tap(find.text(t.recoveryStart));
      await settle(tester, 3);
      expect(fit.recoveryLive!.kind, 'cold');
      expect(find.text(t.recoveryFinish), findsOneWidget);
      await tester.tap(find.text(t.recoveryPause));
      await settle(tester, 2);
      expect(fit.recoveryLive!.clock.paused, isTrue);
      expect(find.text(t.recoveryResume), findsOneWidget);
      await close(tester);
    });

    testWidgets('al volver abre el temporizador donde iba, aunque se pida otro tipo', (tester) async {
      liveAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), 650);
      await openSheet(tester, 'cold');
      expect(find.text(t.recoveryFinish), findsOneWidget);
      expect(find.text(t.recoveryRest.toUpperCase()), findsOneWidget);
      expect(find.textContaining(RegExp(r'^1:(0\d|10)$')), findsOneWidget);
      await tester.tap(find.text(t.recoveryNext));
      await settle(tester, 2);
      expect(fit.recoveryLive!.clock.phase(DateTime.now()).index, 2);
      await close(tester);
    });

    testWidgets('si el plan acabó con la app cerrada, se guarda y enseña el resumen', (tester) async {
      liveAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), 3600);
      await openSheet(tester, 'sauna');
      expect(fit.recoveryLive, isNull);
      expect(fit.recovery.single.sec, 1200);
      expect(find.text(t.recoveryFinish), findsNothing);
      expect(find.text(t.breathDone), findsWidgets);
      await close(tester);
    });

    testWidgets('si el plan acaba con la app en segundo plano, espera a que vuelva', (tester) async {
      liveAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), 60);
      await openSheet(tester, 'sauna');
      for (final s in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      liveAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), 3600);
      await settle(tester);
      expect(fit.recoveryLive, isNotNull);
      expect(fit.recovery, isEmpty);
      for (final s in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      await settle(tester);
      expect(fit.recoveryLive, isNull);
      expect(fit.recovery.single.sec, 1200);
      expect(find.text(t.breathDone), findsWidgets);
      await close(tester);
    });

    testWidgets('al abrir la app vuelve sola al temporizador', (tester) async {
      liveAgo('cold', recoveryPlan('cold', heat: 120), 30);
      fit.resetRoute('home');
      await tester.pumpWidget(const GymManeApp());
      await settle(tester, 20);
      expect(fit.route, 'recovery');
      expect(find.text(t.recoveryFinish), findsOneWidget);
      await close(tester);
    });
  });

  group('#573 la nota se escribe después de la sesión', () {
    setUp(() => ProgressReminder.instance.enabled = false);
    tearDown(() => ProgressReminder.instance.enabled = true);

    test('la nota se guarda recortada y sin tocar la valoración', () {
      final e = fit.addRecovery(kind: 'sauna', sec: 900, feel: 4);
      fit.setRecoveryNote(e.id, '  Muy bien  ');
      expect(fit.recovery.single.note, 'Muy bien');
      expect(fit.recovery.single.feel, 4);
      fit.setRecoveryNote(e.id, 'a' * 250);
      expect(fit.recovery.single.note.length, 200);
      fit.setRecoveryNote('otro', 'nada');
      expect(fit.recovery.single.note.length, 200);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.recovery.single.note.length, 200);
    });

    test('la valoración no borra la nota', () {
      final e = fit.addRecovery(kind: 'cold', sec: 150, note: 'Lago');
      fit.setRecoveryFeel(e.id, 5);
      expect(fit.recovery.single.feel, 5);
      expect(fit.recovery.single.note, 'Lago');
    });

    testWidgets('antes del temporizador no pide la nota, al registrar sin él sí', (tester) async {
      await openSheet(tester, 'sauna');
      expect(find.text(t.recoveryStart), findsOneWidget);
      expect(find.text(t.recoveryNoteHint), findsNothing);
      await tester.ensureVisible(find.text(t.recoveryJustLog));
      await tester.tap(find.text(t.recoveryJustLog));
      await settle(tester);
      expect(find.text(t.recoveryNoteHint), findsOneWidget);
      await close(tester);
    });

    testWidgets('el resumen pide la nota y la guarda', (tester) async {
      liveAgo('sauna', recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2), 3600);
      await openSheet(tester, 'sauna');
      expect(find.text(t.breathDone), findsWidgets);
      expect(find.text(t.recoveryNoteHint), findsOneWidget);
      expect(find.text(t.recoveryTooShort), findsNothing);
      await tester.enterText(find.byType(TextField), 'Muy bien');
      await settle(tester, 6);
      expect(fit.recovery.single.note, 'Muy bien');
      await close(tester);
    });

    testWidgets('si la sesión fue demasiado corta para guardarse, lo dice y no pide nada', (tester) async {
      liveAgo('cold', recoveryPlan('cold', heat: 120), 5);
      await openSheet(tester, 'cold');
      await tester.tap(find.text(t.recoveryFinish));
      await settle(tester);
      expect(fit.recovery, isEmpty);
      expect(find.text(t.breathDone), findsWidgets);
      expect(find.text(t.recoveryNoteHint), findsNothing);
      expect(find.text(t.recoveryFeel), findsNothing);
      expect(find.text(t.recoveryTooShort), findsOneWidget);
      await close(tester);
    });
  });

  group('#607 editar no cambia el tiempo', () {
    setUp(() => ProgressReminder.instance.enabled = false);
    tearDown(() {
      ProgressReminder.instance.enabled = true;
      fit.setUnits('kg');
    });

    RecoveryEntry log(String kind, int sec,
            {int coldSec = 0, int restSec = 0, int rounds = 1, double? tempC}) =>
        fit.addRecovery(
          kind: kind,
          sec: sec,
          coldSec: coldSec,
          restSec: restSec,
          rounds: rounds,
          tempC: tempC,
          date: DateTime.now().subtract(const Duration(hours: 1)),
        );

    Future<void> save(WidgetTester tester) async {
      await tester.ensureVisible(find.text(titleCase(t.save)));
      await tester.tap(find.text(titleCase(t.save)));
      await settle(tester);
    }

    Future<RecoveryEntry> saveNote(WidgetTester tester, RecoveryEntry e) async {
      await openSheet(tester, e.kind, entry: e);
      await tester.enterText(find.byType(TextField).last, 'Bien');
      await save(tester);
      expect(fit.recovery.single.note, 'Bien');
      return fit.recovery.single;
    }

    Future<void> slide(WidgetTester tester, int ticks) async {
      await tester.drag(find.byType(RulerPicker), Offset(-11.0 * ticks - kDragSlopDefault, 0));
      await settle(tester);
    }

    testWidgets('cambiar solo la nota deja el frío como estaba', (tester) async {
      final back = await saveNote(tester, log('cold', 39));
      expect(back.sec, 39);
      await close(tester);
    });

    testWidgets('una sauna de segundos no pasa a un minuto', (tester) async {
      final back = await saveNote(tester, log('sauna', 14));
      expect(back.sec, 14);
      expect(back.restSec, 0);
      expect(back.rounds, 1);
      await close(tester);
    });

    testWidgets('varias rondas con medio minuto se guardan igual y se ven con segundos', (tester) async {
      final e = log('sauna', 990, restSec: 400, rounds: 3);
      await openSheet(tester, 'sauna', entry: e);
      expect(find.text('5:30'), findsOneWidget);
      expect(find.text('3:20'), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, 'Bien');
      await save(tester);
      final back = fit.recovery.single;
      expect(back.sec, 990);
      expect(back.restSec, 400);
      expect(back.rounds, 3);
      await close(tester);
    });

    testWidgets('un contraste que no se reparte exacto entre rondas no cambia', (tester) async {
      final back = await saveNote(tester, log('contrast', 500, coldSec: 200, rounds: 3));
      expect(back.sec, 500);
      expect(back.coldSec, 200);
      await close(tester);
    });

    testWidgets('más de 10 rondas de una copia de seguridad tampoco cambian', (tester) async {
      final back = await saveNote(tester, log('sauna', 1500, restSec: 700, rounds: 15));
      expect(back.rounds, 15);
      expect(back.sec, 1500);
      expect(back.restSec, 700);
      await close(tester);
    });

    testWidgets('los minutos enteros se ven como antes', (tester) async {
      await openSheet(tester, 'sauna', entry: log('sauna', 900));
      expect(find.text('15 min'), findsOneWidget);
      await close(tester);
    });

    testWidgets('el descanso parcial de una sola ronda no se pierde', (tester) async {
      final back = await saveNote(tester, log('sauna', 600, restSec: 70));
      expect(back.restSec, 70);
      await close(tester);
    });

    testWidgets('sin descanso guardado no aparece el de 5 minutos', (tester) async {
      final back = await saveNote(tester, log('sauna', 1200, rounds: 2));
      expect(back.restSec, 0);
      expect(back.sec, 1200);
      await close(tester);
    });

    testWidgets('la temperatura no se redondea al guardar, en °C ni en °F', (tester) async {
      final c = await saveNote(tester, log('sauna', 900, tempC: 82.2));
      expect(c.tempC, 82.2);
      await close(tester);
      fit.setUnits('lb');
      final f = await saveNote(tester, c);
      expect(f.tempC, 82.2);
      await close(tester);
    });

    testWidgets('mover la regla sí guarda el nuevo tiempo', (tester) async {
      await openSheet(tester, 'sauna', entry: log('sauna', 990, restSec: 400, rounds: 3));
      await slide(tester, 3);
      await save(tester);
      final back = fit.recovery.single;
      expect(back.sec % 180, 0);
      expect(back.sec, isNot(990));
      expect(back.restSec, 400);
      await close(tester);
    });

    testWidgets('cambiar solo las rondas cuenta con el tiempo exacto de cada una', (tester) async {
      await openSheet(tester, 'sauna', entry: log('sauna', 990, restSec: 400, rounds: 3));
      await tester.tap(find.text(t.recoveryRounds.toUpperCase()));
      await settle(tester, 4);
      await slide(tester, 1);
      await save(tester);
      final back = fit.recovery.single;
      expect(back.rounds, 4);
      expect(back.sec, 1320);
      expect(back.restSec, 600);
      await close(tester);
    });

    testWidgets('registrar sin el temporizador sigue partiendo de minutos redondos', (tester) async {
      log('sauna', 990, restSec: 400, rounds: 3);
      await openSheet(tester, 'sauna');
      await tester.ensureVisible(find.text(t.recoveryJustLog));
      await tester.tap(find.text(t.recoveryJustLog));
      await settle(tester);
      expect(find.text('6 min'), findsOneWidget);
      expect(find.text('5:30'), findsNothing);
      await close(tester);
    });
  });

  Future<void> still(WidgetTester tester) async {
    for (var i = 0; i < 16; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  Future<void> openScreen(WidgetTester tester, {Size size = const Size(392, 850), double text = 1, bool dark = true}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: dark ? AppTheme.dark : AppTheme.light,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
        child: child!,
      ),
      home: Scaffold(body: ListenableBuilder(listenable: fit, builder: (_, _) => RecoveryScreen())),
    ));
    await still(tester);
  }

  testWidgets('la pantalla enseña el cuerpo, las metas y la semana', (tester) async {
    fit.addRecovery(kind: 'sauna', sec: 14 * 60);
    await openScreen(tester);
    expect(find.text(t.recoveryReadyAll), findsOneWidget);
    expect(find.text(t.recoveryStateReady), findsNWidgets(3));
    expect(find.text(t.recoveryGoalDone(14, fit.heatGoalMin)), findsOneWidget);
    expect(find.text(t.recoveryGoalDone(0, fit.coldGoalMin)), findsOneWidget);
    await tester.ensureVisible(find.text(t.healthSeeAll));
    await still(tester);
    await tester.tap(find.text(t.healthSeeAll));
    await still(tester);
    expect(find.text('14 min'), findsWidgets);
    expect(find.text(t.recoveryOfGoal(fit.heatGoalMin)), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(t.delete).last);
    await still(tester);
    await tester.tap(find.text(t.delete).last);
    await still(tester);
    expect(fit.recovery, isEmpty);
    expect(find.text(t.recoveryEmpty), findsOneWidget);
  });

  testWidgets('el aro cambia la meta y sin meta desaparece', (tester) async {
    await openScreen(tester);
    await tester.tap(find.bySemanticsLabel(t.recoveryGoalHeat));
    await still(tester);
    expect(find.byType(TextField), findsOneWidget);
    await tester.enterText(find.byType(TextField), '90');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await still(tester);
    expect(fit.heatGoalMin, 90);
    fit.setRecoveryGoals(heat: 0);
    await still(tester);
    expect(find.bySemanticsLabel(t.recoveryGoalHeat), findsNothing);
    expect(find.text('0 min'), findsOneWidget);
  });

  for (final size in const [Size(320, 568), Size(568, 320), Size(1280, 800)]) {
    testWidgets('la pantalla cabe en ${size.width.round()} x ${size.height.round()} con letra grande', (tester) async {
      for (var i = 0; i < 40; i++) {
        fit.addRecovery(kind: kRecoveryKinds[i % 4], sec: 300, coldSec: i % 4 == 2 ? 60 : 0);
      }
      await openScreen(tester, size: size, text: 1.6, dark: false);
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text(t.healthSeeAll));
      await still(tester);
      await tester.tap(find.text(t.healthSeeAll));
      await still(tester);
      expect(tester.takeException(), isNull);
    });
  }

  for (final still in [false, true]) {
    testWidgets('la respiración sigue el ritmo en cualquier pantalla${still ? ', con movimiento reducido' : ''}', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still, textScaler: const TextScaler.linear(1.5)),
          child: child!,
        ),
        home: Scaffold(
          body: Builder(builder: (context) => TextButton(onPressed: () => showBreathSheet(context), child: const Text('go'))),
        ),
      ));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(t.breathStart));
      await tester.tap(find.text(t.breathStart));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(t.breathIn), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(t.breathHold), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text(t.breathOut), findsOneWidget);
      await tester.pump(const Duration(seconds: 30));
      await tester.ensureVisible(find.text(t.recoveryFinish));
      await tester.tap(find.text(t.recoveryFinish));
      await tester.pumpAndSettle();
      expect(find.text(t.breathDone), findsOneWidget);
      expect(fit.lastRecovery('breath')?.sec, greaterThanOrEqualTo(30));
      expect(tester.takeException(), isNull);
    });
  }
}
