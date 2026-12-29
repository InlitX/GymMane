import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/heart_rate.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/health_cards.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    setAppLanguage('en');
  });

  double at(int daysAgo, int hour) {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day - daysAgo, hour).millisecondsSinceEpoch.toDouble();
  }

  String key(int daysAgo) {
    final n = DateTime.now();
    return HealthMetrics.dayKey(DateTime(n.year, n.month, n.day - daysAgo));
  }

  group('#281 datos de salud por día', () {
    test('las medidas sueltas se promedian por día', () {
      final days = HealthMetrics.byDay(HealthMetric.spo2, [
        [at(0, 8), 96],
        [at(0, 20), 98],
        [at(1, 9), 95],
      ]);
      expect(days[key(0)], [97]);
      expect(days[key(1)], [95]);
    });

    test('la tensión promedia la alta y la baja por separado', () {
      final days = HealthMetrics.byDay(HealthMetric.bloodPressure, [
        [at(0, 8), 120, 80],
        [at(0, 21), 130, 84],
      ]);
      expect(days[key(0)], [125, 82]);
    });

    test('el sueño de un día se suma y cuenta en el día en que acaba', () {
      final days = HealthMetrics.byDay(HealthMetric.sleep, [
        [at(0, 7), 420],
        [at(0, 16), 30],
      ]);
      expect(days[key(0)], [450]);
      expect(days.containsKey(key(1)), isFalse);
    });

    test('#426 la misma noche de dos fuentes no se suma dos veces', () {
      final days = HealthMetrics.byDay(HealthMetric.sleep, [
        [at(0, 7), 418],
        [at(0, 7), 418],
        [at(0, 6), 340],
        [at(0, 16), 30],
      ]);
      expect(days[key(0)], [448]);
    });

    test('los totales diarios se quedan tal cual', () {
      final days = HealthMetrics.byDay(HealthMetric.floors, [
        [at(1, 0), 12],
        [at(0, 0), 4],
      ]);
      expect(days[key(1)], [12]);
      expect(days[key(0)], [4]);
    });
  });

  group('#281 estado de salud', () {
    test('lo elegido y los datos se guardan y vuelven al reabrir', () {
      fit.healthShown.addAll({HealthMetric.sleep, HealthMetric.restingHr});
      fit.healthByDay[HealthMetric.restingHr] = {key(0): [58], key(2): [61]};
      fit.persistNow();
      fit.healthShown.clear();
      fit.healthByDay.clear();
      fit.loadFromStore();

      expect(fit.healthMetrics, [HealthMetric.restingHr, HealthMetric.sleep]);
      expect(fit.healthOnDay(HealthMetric.restingHr, DateTime.now()), [58]);
      expect(fit.healthLatest(HealthMetric.restingHr)!.values, [58]);
      final week = fit.healthSeries(HealthMetric.restingHr, 7);
      expect(week.length, 7);
      expect(week.last, 58);
      expect(week[4], 61);
      expect(week[5], isNull);
    });

    test('borrar todo deja la salud vacía', () {
      fit.healthShown.add(HealthMetric.hrv);
      fit.healthByDay[HealthMetric.hrv] = {key(0): [42]};
      fit.resetAllData();
      expect(fit.healthShown, isEmpty);
      expect(fit.healthByDay, isEmpty);
    });

    test('lo último es el día más reciente con datos', () {
      fit.healthByDay[HealthMetric.spo2] = {key(5): [95], key(1): [97], key(3): [96]};
      final last = fit.healthLatest(HealthMetric.spo2)!;
      expect(last.values, [97]);
      expect(HealthMetrics.dayKey(last.day), key(1));
    });
    test('con 3 en la tarjeta, tocar otra cambia la más antigua', () {
      fit.healthShown
        ..clear()
        ..addAll([HealthMetric.restingHr, HealthMetric.sleep, HealthMetric.activeKcal, HealthMetric.spo2]);
      fit.healthPinned.clear();
      fit.toggleHealthPin(HealthMetric.restingHr);
      expect(fit.healthTop, [HealthMetric.sleep, HealthMetric.activeKcal]);
      fit.toggleHealthPin(HealthMetric.restingHr);
      expect(fit.healthTop, [HealthMetric.sleep, HealthMetric.activeKcal, HealthMetric.restingHr]);
      fit.toggleHealthPin(HealthMetric.spo2);
      expect(fit.healthTop, [HealthMetric.activeKcal, HealthMetric.restingHr, HealthMetric.spo2]);
    });
  });

  group('#281 cómo se enseñan', () {
    test('sueño en horas y minutos, tensión alta/baja', () {
      expect(healthValue(HealthMetric.sleep, [452]), '7:32');
      expect(healthValue(HealthMetric.bloodPressure, [121.4, 79.6]), '121/80');
      expect(healthValue(HealthMetric.restingHr, [57.6]), '58');
    });

    test('distancia, desnivel y temperatura siguen las unidades', () {
      fit.setUnits('kg');
      expect(healthValue(HealthMetric.distance, [5230]), '5.23');
      expect(healthUnit(HealthMetric.distance), 'km');
      expect(healthValue(HealthMetric.temperature, [36.64]), '36.6');
      expect(healthUnit(HealthMetric.temperature), '°C');
      fit.setUnits('lb');
      expect(healthUnit(HealthMetric.distance), 'mi');
      expect(healthValue(HealthMetric.temperature, [37]), '98.6');
      expect(healthUnit(HealthMetric.elevation), 'ft');
      expect(healthValue(HealthMetric.elevation, [100]), '328');
    });
  });

  group('Health Connect con tus entrenos', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
    });

    test('los pesajes de otras apps entran una vez y no pisan los tuyos', () {
      final n = DateTime(2026, 10, 20, 8);
      fit.bodyweight.add(BodyweightEntry(n, 80));
      final rows = <List<double>>[
        [n.add(const Duration(minutes: 30)).millisecondsSinceEpoch.toDouble(), 80.02],
        [n.add(const Duration(days: 1)).millisecondsSinceEpoch.toDouble(), 79.6],
        [n.add(const Duration(days: 2)).millisecondsSinceEpoch.toDouble(), 900.0],
      ];
      expect(fit.importWeighIns(rows), isTrue);
      expect(fit.bodyweight.map((b) => b.kg), [80, 79.6]);
      fit.bodyweight.removeLast();
      expect(fit.importWeighIns(rows), isFalse, reason: 'uno que borraste no vuelve');
      expect(fit.bodyweight.length, 1);
    });

    test('los entrenos del reloj entran como sesiones, sin repetir ni pisar los tuyos #591', () {
      double at(int day, int hour) => DateTime(2026, 10, day, hour).millisecondsSinceEpoch.toDouble();
      final run = HealthState.hcWorkoutKinds.indexOf('outdoor-run').toDouble();
      final bike = HealthState.hcWorkoutKinds.indexOf('outdoor-cycling').toDouble();
      fit.sessions.add(LoggedSession(DateTime(2026, 10, 12, 19), 3600, const []));
      final rows = <List<double>>[
        [at(10, 8), at(10, 9), run],
        [at(11, 8), at(11, 8) + 60000, bike],
        [at(12, 18), at(12, 19), bike],
        [at(13, 8), at(13, 9), 999],
      ];
      expect(fit.importWatchWorkouts(rows), 1);
      final s = fit.sessions.firstWhere((s) => s.exercises.isNotEmpty);
      expect(s.exercises.single.id, 'outdoor-run');
      expect(s.durationSec, 3600);
      expect(s.exercises.single.sets.single.sec, 3600);
      expect(fit.isWatchImport(s), isTrue);
      expect(fit.isWatchImport(fit.sessions.firstWhere((x) => x.exercises.isEmpty)), isFalse);
      fit.sessions.remove(s);
      expect(fit.importWatchWorkouts(rows), 0, reason: 'uno que borraste no vuelve');
    });

    test('un entreno de fuerza del reloj entra con su hora, sin series, y no se dobla #591', () {
      double at(int day, int hour) => DateTime(2026, 9, day, hour).millisecondsSinceEpoch.toDouble();
      const strength = 32.0;
      expect(HealthState.hcStrengthKind, strength);
      fit.sessions.clear();
      expect(fit.importWatchWorkouts([[at(1, 17), at(1, 19), strength, 0]]), 1);
      final s = fit.sessions.single;
      expect(s.exercises, isEmpty);
      expect(s.durationSec, 7200);
      expect(s.volume, 0);
      expect(fit.sessionTitle(s), t.kindStrength);
      expect(fit.sessionHeading(s), t.kindStrength);
      expect(fit.workoutText(s).split('\n'), hasLength(2), reason: 'copiado, sin 0 series ni 0 reps');
      expect(fit.isWatchImport(s), isTrue);
      expect(fit.sessionsOn(DateTime(2026, 9, 1)), hasLength(1));
      expect(fit.daySummary(DateTime(2026, 9, 1))!.exercises, 0);
      final back = LoggedSession.fromJson(jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>);
      expect(back.exercises, isEmpty);
      expect(back.durationSec, 7200);

      s.hrAvg = 120;
      final mine = LoggedSession(DateTime(2026, 9, 1, 19), 6600, [
        LoggedExercise('x', 'X', 'chest', [LoggedSet(10, 50)]),
      ]);
      fit.dropWatchTwin(mine);
      expect(fit.sessions, isEmpty);
      expect(mine.hrAvg, 120);
      fit.sessions.add(mine);
      expect(fit.importWatchWorkouts([[at(1, 17), at(1, 19), strength, 0]]), 0);

      final other = LoggedSession(DateTime(2026, 9, 2, 10), 3600, const []);
      fit.sessions.add(other);
      fit.dropWatchTwin(LoggedSession(DateTime(2026, 9, 2, 10), 3600, const []));
      expect(fit.sessions, contains(other), reason: 'solo quita lo que vino del reloj');
      fit.sessions.clear();
    });

    test('un entreno sin nombre pregunta una vez y se acuerda #591', () async {
      double at(int day, int hour) => DateTime(2026, 11, day, hour).millisecondsSinceEpoch.toDouble();
      final other = HealthState.hcOtherKind.toDouble();
      expect(HealthState.hcWorkoutKinds.indexOf('jump-rope'), HealthState.hcOtherKind - 1);
      fit.hcOther = '';
      expect(fit.importWatchWorkouts([[at(1, 8), at(1, 9), other, 0]]), 0);
      expect(fit.hcUnnamed, hasLength(1));
      await fit.setHcOther('jump-rope');
      expect(fit.hcUnnamed, isEmpty);
      expect(fit.sessions.where((s) => s.exercises.any((e) => e.id == 'jump-rope')), hasLength(1));
      expect(fit.importWatchWorkouts([[at(2, 8), at(2, 9), other, 0]]), 1);
      final j = fit.healthJson();
      fit.loadHealth(j);
      expect(fit.hcOther, 'jump-rope');
      fit.hcOther = 'skip';
      expect(fit.importWatchWorkouts([[at(3, 8), at(3, 9), other, 0]]), 0);
      expect(fit.hcUnnamed, isEmpty);
      fit.hcOther = '';
    });

    test('la ruta del reloj entra en su entreno #591', () {
      final start = DateTime(2026, 11, 10, 8);
      double at(int m) => start.add(Duration(minutes: m)).millisecondsSinceEpoch.toDouble();
      final run = HealthState.hcWorkoutKinds.indexOf('outdoor-run').toDouble();
      fit.hcWorkouts = true;
      expect(fit.importWatchWorkouts([[at(0), at(30), run, 1]]), 1);
      final s = fit.sessions.firstWhere((s) => s.day == start);
      expect(fit.hasWatchRoute(s), isTrue);
      expect(fit.applyWatchRoute(s, const []), isFalse);
      expect(
          fit.applyWatchRoute(s, [for (var i = 0; i <= 30; i++) [at(i), 10 + i * 0.001, 20.0, double.nan]]), isTrue);
      expect(s.route, isNotNull);
      expect(s.exercises.single.sets.single.km, closeTo(3.3, 0.1));
      expect(fit.hasWatchRoute(s), isFalse);
      final j = fit.healthJson();
      fit.loadHealth(j);
      expect(fit.hcRoutes, hasLength(1));
      fit.hcWorkouts = false;
      fit.hcRoutes.clear();
    });

    test('el pulso del entreno sale de las muestras de su hora', () {
      final end = DateTime(2026, 10, 20, 19);
      final s = LoggedSession(end, 3600, const []);
      final inside = end.subtract(const Duration(minutes: 30)).millisecondsSinceEpoch.toDouble();
      final rows = <List<double>>[
        [inside, 120.0],
        [inside + 60000, 150.0],
        [inside + 120000, 165.0],
        [end.add(const Duration(hours: 1)).millisecondsSinceEpoch.toDouble(), 70.0],
      ];
      expect(fit.applyWorkoutHeart(s, rows), isTrue);
      expect((s.hrAvg, s.hrMax), (145, 165));
      final back = LoggedSession.fromJson(s.toJson());
      expect((back.hrAvg, back.hrMax), (145, 165));
      expect(fit.applyWorkoutHeart(LoggedSession(end, 60, const []), rows.take(1).toList()), isFalse);
    });

    test('los interruptores se guardan', () {
      fit.hcHeart = true;
      fit.hcSeenWeights.add(42);
      final j = fit.healthJson();
      fit.loadHealth(null);
      expect(fit.hcHeart, isFalse);
      fit.loadHealth(j);
      expect((fit.hcHeart, fit.hcWeights), (true, false));
      expect(fit.hcSeenWeights, {42});
    });
  
    test('un entreno guardado en Salud lleva un id fijo y el tipo que toca', () {
      final end = DateTime(2026, 11, 2, 19);
      LoggedExercise ex(String id) => LoggedExercise(id, id, 'legs', [LoggedSet(0, 0, sec: 1200, km: 3)]);
      final lift = LoggedSession(end, 3600, [ex('barbell-squat'), ex('running')]);
      final run = LoggedSession(end, 1800, [ex('running')]);
      final walk = LoggedSession(end, 1800, [ex('treadmill-incline-walk')]);
      expect(fit.healthWorkoutType(lift), 'strength');
      expect(fit.healthWorkoutType(run), 'running');
      expect(fit.healthWorkoutType(walk), 'treadmill');
      expect(fit.healthWorkoutType(LoggedSession(end, 60, const [])), 'strength');
      expect(HealthState.healthWorkoutId(lift), 'gymmane-${end.millisecondsSinceEpoch}');
      expect(HealthState.healthWorkoutId(lift), HealthState.healthWorkoutId(run),
          reason: 'mismo final, mismo registro: al reanudarlo se actualiza en vez de duplicarse');
      expect(fit.healthWorkoutNotes(lift), contains(' · '));
    });

    test('#595 cada ejercicio va a Salud como un tramo con su tipo y sus repeticiones', () {
      final end = DateTime(2026, 12, 14, 20);
      LoggedSet set(int reps) => LoggedSet(reps, 100);
      final legs = LoggedSession(end, 3000, [
        LoggedExercise('a', 'Leg Press', 'quads', [set(10), set(10), set(8)]),
        LoggedExercise('b', 'Barbell Front Squat', 'quads', [set(5), set(5)]),
        LoggedExercise('c', 'Lying Leg Curl', 'hamstrings', [set(12)]),
        LoggedExercise('d', 'Romanian Deadlift', 'hamstrings', [set(8), set(8)]),
        LoggedExercise('e', 'Hip Adduction Machine', 'adductors', const []),
        LoggedExercise('f', 'Barbell Seated Calf Raise', 'calves', [LoggedSet(0, 0, left: 12, right: 12)]),
      ]);
      final parts = fit.healthWorkoutSegments(legs);
      expect(parts.map((p) => p['type']), ['legPress', 'squat', 'legCurl', 'deadlift', 'weightlifting']);
      expect(parts.map((p) => p['reps']), [28, 10, 12, 16, 24]);
      expect(parts.first['start'], legs.day.millisecondsSinceEpoch);
      expect(parts.last['end'], end.millisecondsSinceEpoch);
      for (var i = 1; i < parts.length; i++) {
        expect(parts[i]['start'], parts[i - 1]['end'], reason: 'tramos seguidos, sin solaparse');
      }
      expect((parts[0]['end'] as int) - (parts[0]['start'] as int), 3000 * 1000 * 3 ~/ 9);
      final run = LoggedSession(end, 1800, [LoggedExercise('running', 'Running', 'cardio', [LoggedSet(0, 0, sec: 1800)])]);
      expect(fit.healthWorkoutSegments(run), isEmpty, reason: 'una carrera no lleva tramos de fuerza');
      expect(fit.healthWorkoutSegments(LoggedSession(end, 60, const [])), isEmpty);
      expect(HealthState.healthSegmentKind('Seated Dumbbell Curl'), 'armCurl');
      expect(HealthState.healthSegmentKind('Bulgarian Split Squat'), 'lunge');
      expect(HealthState.healthSegmentKind('Wide-Grip Lat Pulldown'), 'latPullDown');
      expect(HealthState.healthSegmentKind('Rope Tricep Pushdown'), 'doubleArmTricepsExtension');
      expect(HealthState.healthSegmentKind('Barbell Overhead Press'), 'barbellShoulderPress');
      expect(HealthState.healthSegmentKind('Hamstring Stretch'), 'unknown');
    });

    test('guardar en Salud se recuerda al reabrir', () {
      fit.hcWrite = true;
      final j = fit.healthJson();
      fit.loadHealth(null);
      expect(fit.hcWrite, isFalse);
      fit.loadHealth(j);
      expect(fit.hcWrite, isTrue);
    });
  });

  group('#452 pulsómetro Bluetooth', () {
    test('el pulsómetro elegido se recuerda y se olvida', () {
      expect(fit.strapId, isEmpty);
      fit.setStrap('AA:BB:CC:DD:EE:FF', 'HRM-Pro');
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.strapId, 'AA:BB:CC:DD:EE:FF');
      expect(fit.strapName, 'HRM-Pro');
      fit.setStrap('', '');
      expect(fit.toJson().containsKey('strapId'), isFalse);
      fit.setStrap('AA:BB:CC:DD:EE:FF', 'HRM-Pro');
      fit.resetAllData();
      expect(fit.strapId, isEmpty);
    });

    test('se conecta al pulsómetro guardado, pide permiso una vez por entreno y limpia el pulso si se pierde',
        () async {
      const channel = MethodChannel('gymmane/strap');
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      var allow = false;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return switch (call.method) {
          'available' => true,
          'granted' => allow,
          'permission' => allow,
          'start' => true,
          _ => null,
        };
      });
      final heart = HeartRate.strap..reset();
      final workout = Object();

      await heart.sync(owner: workout, live: true, allowed: true, args: 'AA:BB');
      await heart.sync(owner: workout, live: true, allowed: true, args: 'AA:BB');
      expect(calls.where((c) => c.method == 'permission').length, 1, reason: 'si dice que no, no se insiste');
      expect(calls.any((c) => c.method == 'start'), isFalse);

      allow = true;
      calls.clear();
      final next = Object();
      await heart.sync(owner: next, live: true, allowed: true, args: 'AA:BB');
      expect(calls.lastWhere((c) => c.method == 'start').arguments, 'AA:BB');

      heart.add(128);
      expect(heart.bpm.value, 128);
      await messenger.handlePlatformMessage(
          'gymmane/strap', const StandardMethodCodec().encodeMethodCall(const MethodCall('lost')), (_) {});
      expect(heart.bpm.value, isNull);

      await heart.sync(owner: next, live: false, allowed: true);
      expect(calls.last.method, 'stop');
      messenger.setMockMethodCallHandler(channel, null);
      heart.reset();
    });
  });
}
