import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/measure.dart';
import 'package:gymmane/models/progress_shot.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/measures_screen.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/screens/recovery_player.dart';
import 'package:gymmane/screens/timeline_screen.dart';
import 'package:gymmane/screens/trend_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/charts.dart';
import 'package:gymmane/widgets/check_in.dart';
import 'package:gymmane/widgets/health_cards.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit.resetAllData();
    fit.setUnits('kg');
  });

  const bench = 'EIeI8Vf';

  LoggedSession log(int ago, List<LoggedExercise> ex, {int sec = 2730}) {
    final s = LoggedSession(shiftDays(todayDate(), -ago).add(const Duration(hours: 13)), sec, ex);
    fit.sessions.add(s);
    fit.sessions.sort((a, b) => a.date.compareTo(b.date));
    return s;
  }

  LoggedExercise lift(String id, List<LoggedSet> sets) => LoggedExercise(id, id, 'chest', sets);

  Future<void> open(WidgetTester tester, Widget child, {double scale = 1, Size size = const Size(400, 900)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    fit.refreshAwards(silent: true);
    fit.pendingAwards.clear();
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: MediaQuery(
        data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
        child: Scaffold(body: child),
      ),
    ));
    await tester.pump(const Duration(seconds: 1));
  }

  test('los días de un informe cuentan igual aunque cambie la hora', () {
    for (var m = 1; m <= 12; m++) {
      final from = DateTime(2026, m, 1), to = DateTime(2026, m + 1, 0);
      expect(fit.rangeReport(from, to).days, to.day);
      for (var d = from; d.month == from.month; d = shiftDays(d, 1)) {
        expect(fit.rangeReport(d, shiftDays(d, 1)).days, 2, reason: '$d');
      }
    }
  });

  test('más ayuda en una máquina asistida no es récord en el informe', () {
    const id = 'kiJ4Z2K';
    expect(fit.isAssisted(id), isTrue);
    log(40, [lift(id, [LoggedSet(8, 20)])]);
    log(3, [lift(id, [LoggedSet(8, 35)])]);
    log(1, [lift(id, [LoggedSet(8, 40)])]);
    final r = fit.rangeReport(shiftDays(todayDate(), -6), todayDate());
    expect(r.records, isEmpty);
    expect(r.lifts.single.best, 0);
    expect(r.lifts.single.change, isNull);
  });

  test('el historial cuenta los mismos récords que el entreno abierto', () {
    log(9, [lift(bench, [LoggedSet(5, 60)])]);
    final s = log(2, [lift(bench, [LoggedSet(5, 65), LoggedSet(5, 70)])]);
    expect(fit.recordsIn(s), 2);
    expect(fit.recordsBySession()[s], fit.recordsIn(s));
  });

  test('la tarjeta de fuerza no ofrece ejercicios sin 1RM', () {
    for (final ago in [5, 3]) {
      log(ago, [lift('kiJ4Z2K', [LoggedSet(8, 30)]), lift(bench, [LoggedSet(5, 60)])]);
    }
    expect(fit.trackedExercises.map((e) => e.id), [bench]);
  });

  test('un ejercicio en libras se corrige y se lee en libras', () {
    final s = log(1, [lift(bench, [LoggedSet(5, 45.359237)])]);
    fit.setExerciseUnits(bench, 'lb');
    final e = s.exercises.single;
    fit.setLoggedWeightShown(e, 0, 110);
    expect(fit.weightValueFor(bench, e.sets.single.weight), '110');
    fit.bumpLoggedWeight(e, 0, 1);
    expect(fit.toShownFor(bench, e.sets.single.weight), closeTo(110 + fit.weightStepFor(bench), 0.05));
    final pr = fit.exerciseRecord(bench)!;
    expect(fit.recordLabel(pr), endsWith(' lb'));
  });

  test('los minutos se redondean igual en todas partes', () {
    final s = log(1, [lift(bench, [LoggedSet(5, 60)])], sec: 45 * 60 + 50);
    expect(fit.workoutText(s), contains('46 min'));
  });

  test('borrar la última foto quita su aviso', () async {
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    const channel = MethodChannel('dexterous.com/flutter/local_notifications');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final cancelled = <Object?>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'cancel' && (call.arguments as Map)['id'] == 1002) cancelled.add(1002);
      return null;
    });
    ProgressReminder.instance.enabled = true;
    addTearDown(() {
      ProgressReminder.instance.enabled = false;
      messenger.setMockMethodCallHandler(channel, null);
    });
    fit.shots.add(ProgressEntry(id: 'a', date: todayDate(), shots: const {'front': 'x.png'}));
    fit.removeShot('a', 'front');
    await pumpEventQueue();
    expect(cancelled, [1002]);
    fit.shots.add(ProgressEntry(id: 'b', date: todayDate(), shots: const {'front': 'x.png'}));
    fit.deleteEntry('b');
    await pumpEventQueue();
    expect(cancelled, [1002, 1002]);
  });

  test('las marcas del eje no se repiten con números enteros', () {
    String whole(double v) => '${v.round()}';
    for (final values in [
      [8.0, 10.0],
      [8.0, 8.0],
      [1.0, 2.0],
      [55.0, 58.0],
      [3.0, 12.0],
      [900.0, 5200.0],
    ]) {
      final labels = trendMarks(values, whole);
      expect(labels, isNotEmpty);
      expect(labels.toSet().length, labels.length, reason: '$values: $labels');
    }
  });

  test('miles con separador en salud', () {
    expect(healthNumber(HealthMetric.activeKcal, 12345), groupedInt(12345));
  });

  testWidgets('en pulgadas la gráfica de medidas va en pulgadas', (tester) async {
    fit.setUnits('lb');
    fit.measures.addAll([
      BodyMeasure(shiftDays(todayDate(), -9), 'waist', 81.28),
      BodyMeasure(shiftDays(todayDate(), -1), 'waist', 83.82),
    ]);
    await open(tester, const MeasuresScreen());
    final line = tester.widget<Sparkline>(find.byType(Sparkline).first);
    expect(line.values.first, closeTo(32, 0.01));
    expect(line.values.last, closeTo(33, 0.01));
  });

  testWidgets('quitar la única serie pregunta antes de borrar el entreno', (tester) async {
    final s = log(1, [lift(bench, [LoggedSet(5, 60)])]);
    await open(tester, Builder(
      builder: (context) => TextButton(
        onPressed: () => showEditLoggedSheet(context, s, s.exercises.single),
        child: const Text('abrir'),
      ),
    ));
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel(t.removeSet));
    await tester.pumpAndSettle();
    expect(fit.sessions, hasLength(1));
    expect(find.text(t.deleteWorkoutBody), findsOneWidget);
    await tester.tap(find.text(t.delete).last);
    await tester.pumpAndSettle();
    expect(fit.sessions, isEmpty);
  });

  group('letra grande en un móvil estrecho', () {
    const phone = Size(340, 620);

    testWidgets('línea de tiempo', (tester) async {
      fit.shots.add(ProgressEntry(id: 'a', date: shiftDays(todayDate(), -400), shots: const {'front': 'x.png'}, weightKg: 102.5));
      fit.shots.add(ProgressEntry(id: 'b', date: todayDate(), shots: const {'front': 'x.png'}, weightKg: 101.5));
      await open(tester, const TimelineScreen(), scale: 1.6, size: phone);
      await tester.drag(find.byType(ListView), const Offset(0, -900));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    });

    testWidgets('línea de tiempo del cuerpo', (tester) async {
      log(1, [lift(bench, [LoggedSet(5, 60)])]);
      fit.setBodyTimeline(true);
      await open(tester, const TimelineScreen(), scale: 1.6, size: phone);
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    });

    testWidgets('detalle de salud', (tester) async {
      await open(tester, Builder(
        builder: (c) => TextButton(onPressed: () => showHealthDetail(c, HealthMetric.restingHr), child: const Text('abrir')),
      ), scale: 1.6, size: phone);
      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('apuntar peso', (tester) async {
      await open(tester, Builder(
        builder: (c) => TextButton(onPressed: () => showLogBodyweightSheet(c), child: const Text('abrir')),
      ), scale: 1.6, size: const Size(340, 420));
      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('sueño, ánimo y sensación', (tester) async {
      final s = log(1, [lift(bench, [LoggedSet(5, 60)])]);
      s.sleep = 3;
      s.energy = 3;
      await open(tester, ListView(children: [
        CheckInCard(s),
        SessionFeelCard(s),
        FeelPicker(value: 2, onChanged: (_) {}),
      ]), scale: 1.6, size: const Size(320, 900));
      expect(tester.takeException(), isNull);
    });
  });
}
