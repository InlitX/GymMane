import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/progression.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('descarga automática', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
    });

    DateTime ago(int days, [int hour = 18]) {
      final n = DateTime.now();
      return DateTime(n.year, n.month, n.day - days, hour);
    }

    void logged(String id, int days, List<LoggedSet> sets) =>
        fit.sessions.add(LoggedSession(ago(days), 1200, [LoggedExercise(id, id, 'back', sets)]));

    String bench() => fit.matchExerciseByName('Bench Press')!.id;

    test('sin «subir el peso solo» no hay descarga', () {
      final id = bench();
      for (final d in [9, 6, 3]) {
        logged(id, d, [LoggedSet(8, 80), LoggedSet(6, 80)]);
      }
      expect(fit.stallStreak(id), 3);
      expect(fit.needsDeload(id), isFalse);
    });

    test('una sesión ligera no corta la racha ni cambia el objetivo', () {
      final id = bench();
      for (final d in [9, 6, 3]) {
        logged(id, d, [LoggedSet(8, 80), LoggedSet(6, 80)]);
      }
      fit.sessions.add(LoggedSession(ago(1), 900, [
        LoggedExercise(id, id, 'back', [LoggedSet(8, 72)])
      ], deload: true));
      expect(fit.stallStreak(id), 3);
      expect(fit.lastSetsFor(id).first.weight, 80);
      expect(fit.exerciseHistory(id).length, 4);
    });

    test('tres entrenos al mismo peso sin cumplir bajan al 90 %', () {
      final id = bench();
      fit.progressStep[id] = 2.5;
      for (final d in [9, 6, 3]) {
        logged(id, d, [LoggedSet(8, 80), LoggedSet(6, 80)]);
      }
      final next = fit.nextTarget(id)!;
      expect(next.deload, isTrue);
      expect(next.up, isFalse);
      expect(next.weightKg, 72.5);
      final r = fit.createRoutine('Pecho');
      fit.toggleRoutineExercise(r, id);
      fit.startRoutine(fit.routines.single);
      expect(fit.session!.exercises.single.sets.where((s) => s.kind != SetKind.warmup).first.weight, 72.5);
      fit.saveAndExit();
    });

    test('dos fallos no bastan y cambiar de peso empieza la cuenta de cero', () {
      final id = bench();
      fit.progressStep[id] = 2.5;
      logged(id, 12, [LoggedSet(8, 80), LoggedSet(6, 80)]);
      logged(id, 9, [LoggedSet(8, 80), LoggedSet(6, 80)]);
      expect(fit.needsDeload(id), isFalse);
      logged(id, 6, [LoggedSet(8, 72.5), LoggedSet(6, 72.5)]);
      expect(fit.stallStreak(id), 1);
      logged(id, 3, [LoggedSet(8, 72.5), LoggedSet(8, 72.5)]);
      expect(fit.stallStreak(id), 0);
      expect(fit.nextTarget(id)!.up, isTrue);
    });

    test('en una asistida la descarga da más ayuda', () {
      const pull = 'kiJ4Z2K';
      fit.progressStep[pull] = 2.5;
      for (final d in [9, 6, 3]) {
        logged(pull, d, [LoggedSet(8, 30), LoggedSet(5, 30)]);
      }
      final next = fit.nextTarget(pull)!;
      expect(next.deload, isTrue);
      expect(next.weightKg, 32.5);
    });

    test('con poco peso baja al menos un escalón', () {
      final id = bench();
      fit.progressStep[id] = 2.5;
      for (final d in [9, 6, 3]) {
        logged(id, d, [LoggedSet(8, 5), LoggedSet(6, 5)]);
      }
      expect(fit.nextTarget(id)!.weightKg, 2.5);
    });
  });

  group('#253 tipos de progresión', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.setUnits('kg');
      setAppLanguage('en');
    });

    String bench() => fit.matchExerciseByName('Bench Press')!.id;
    DateTime ago(int d) => DateTime.now().subtract(Duration(days: d));
    void logged(String id, int days, List<LoggedSet> sets) =>
        fit.sessions.add(LoggedSession(ago(days), 1200, [LoggedExercise(id, id, 'chest', sets)]));
    List<(int, double)> opening(String id) {
      final r = fit.createRoutine('R');
      fit.toggleRoutineExercise(r, id);
      fit.startRoutine(fit.routines.firstWhere((x) => x.id == r));
      final out = [
        for (final s in fit.session!.exercises.single.sets.where((s) => s.kind != SetKind.warmup)) (s.reps, s.weight)
      ];
      fit.saveAndExit();
      return out;
    }

    void use(String id, ProgressRule r) => fit.setProgressRule(id, r);

    test('por defecto sigue siendo lineal y solo sugiere', () {
      final id = bench();
      expect(fit.progressRule(id).kind, ProgressKind.linear);
      expect(fit.hasProgress(id), isFalse);
      logged(id, 2, [LoggedSet(8, 60), LoggedSet(8, 60)]);
      expect(fit.nextTarget(id)!.weightKg, 62.5);
      expect(opening(id).first, (8, 60.0));
    });

    test('elegir una estrategia la deja aplicándose sola', () {
      final id = bench();
      use(id, const ProgressRule(kind: ProgressKind.double));
      expect(fit.hasProgress(id), isTrue);
      expect(fit.progressFor(id), 2.5);
    });

    test('manual: sin sugerencia y el peso tal cual', () {
      final id = bench();
      fit.toggleProgress(id);
      use(id, const ProgressRule(kind: ProgressKind.manual));
      logged(id, 2, [LoggedSet(8, 60), LoggedSet(8, 60)]);
      expect(fit.hasProgress(id), isFalse);
      expect(fit.nextTarget(id), isNull);
      expect(opening(id).first, (8, 60.0));
    });

    group('doble progresión 8–12', () {
      setUp(() => use(bench(), const ProgressRule(kind: ProgressKind.double, low: 8, high: 12)));

      test('sin llegar al tope: mismo peso y una repe más en cada serie', () {
        final id = bench();
        logged(id, 2, [LoggedSet(10, 26), LoggedSet(9, 26), LoggedSet(8, 26)]);
        final next = fit.nextTarget(id)!;
        expect(next.move, NextMove.reps);
        expect(next.weightKg, 26);
        expect(opening(id), [(11, 26.0), (10, 26.0), (9, 26.0)]);
        expect(fit.nextWhy(id), t.nextMoreReps);
        expect(fit.nextTargetLabel(id), '26 kg × 11/10/9');
      });

      test('las tres series a 12: sube el peso y vuelve a 8', () {
        final id = bench();
        logged(id, 2, [LoggedSet(12, 26), LoggedSet(12, 26), LoggedSet(12, 26)]);
        expect(fit.nextTarget(id)!.move, NextMove.up);
        expect(fit.nextTargetLabel(id), '28.5 kg × 8');
        expect(opening(id), [(8, 28.5), (8, 28.5), (8, 28.5)]);
      });

      test('nunca pide más del tope del rango', () {
        final id = bench();
        logged(id, 2, [LoggedSet(12, 26), LoggedSet(11, 26)]);
        expect(opening(id).take(2), [(12, 26.0), (12, 26.0)]);
      });

      test('#528 tope de esfuerzo: al tope del rango pero pasado de RPE, mismo peso', () {
        final id = bench();
        use(id, const ProgressRule(kind: ProgressKind.double, low: 8, high: 12, maxRpe: 8.5));
        logged(id, 2, [LoggedSet(12, 26, rpe: 8), LoggedSet(12, 26, rpe: 9.5)]);
        expect(fit.nextTarget(id)!.move, NextMove.tough);
        expect(opening(id).take(2), [(12, 26.0), (12, 26.0)]);
        expect(fit.nextWhy(id), t.nextTough(fit.effortLabel(8.5)));
      });

      test('#528 tope de esfuerzo: dentro del tope o sin RPE apuntado, sube', () {
        final id = bench();
        use(id, const ProgressRule(kind: ProgressKind.double, low: 8, high: 12, maxRpe: 8.5));
        logged(id, 2, [LoggedSet(12, 26, rpe: 8.5), LoggedSet(12, 26)]);
        expect(fit.nextTarget(id)!.move, NextMove.up);
        expect(const ProgressRule().copyWith(maxRpe: 6.5).maxRpe, 0);
        expect(ProgressRule.fromJson(const ProgressRule(maxRpe: 9).toJson()).maxRpe, 9);
      });

      test('estancado: sin sumar repes 3 veces seguidas, descarga', () {
        final id = bench();
        logged(id, 12, [LoggedSet(9, 60), LoggedSet(8, 60)]);
        for (final d in [9, 6, 3]) {
          logged(id, d, [LoggedSet(9, 60), LoggedSet(8, 60)]);
        }
        expect(fit.stallStreak(id), 3);
        final next = fit.nextTarget(id)!;
        expect(next.deload, isTrue);
        expect(next.weightKg, 55);
        expect(next.reps, 8);
      });

      test('si sumas repes no cuenta como estancado', () {
        final id = bench();
        logged(id, 9, [LoggedSet(8, 60), LoggedSet(8, 60)]);
        logged(id, 6, [LoggedSet(9, 60), LoggedSet(8, 60)]);
        logged(id, 3, [LoggedSet(9, 60), LoggedSet(9, 60)]);
        expect(fit.stallStreak(id), 0);
      });
    });

    group('repes, series y peso', () {
      setUp(() => use(bench(), const ProgressRule(kind: ProgressKind.volume, low: 8, high: 12, sets: 2, maxSets: 3)));

      test('al tope con menos series del máximo: una serie más, vuelta a 8', () {
        final id = bench();
        logged(id, 2, [LoggedSet(12, 40), LoggedSet(12, 40)]);
        expect(fit.nextTarget(id)!.move, NextMove.addSet);
        expect(fit.nextTargetLabel(id), '3 × 40 kg × 8');
        expect(opening(id), [(8, 40.0), (8, 40.0), (8, 40.0)]);
      });

      test('al tope con todas las series: más peso y vuelta a las series de partida', () {
        final id = bench();
        logged(id, 2, [LoggedSet(12, 40), LoggedSet(12, 40), LoggedSet(12, 40)]);
        expect(fit.nextTarget(id)!.move, NextMove.up);
        expect(opening(id), [(8, 42.5), (8, 42.5)]);
      });
    });

    group('última serie a tope', () {
      setUp(() => use(bench(), const ProgressRule(kind: ProgressKind.amrap)));

      test('elegirla descarga al primer fallo', () {
        expect(fit.progressRule(bench()).fails, 1);
      });

      test('cumplir sube un salto', () {
        final id = bench();
        logged(id, 2, [LoggedSet(5, 60), LoggedSet(5, 60), LoggedSet(7, 60)]);
        expect(fit.nextTarget(id)!.weightKg, 62.5);
        expect(opening(id), [(5, 62.5), (5, 62.5), (5, 62.5)]);
        expect(fit.nextWhy(id), t.nextAmrap);
      });

      test('doblar el objetivo en la última sube dos saltos', () {
        final id = bench();
        logged(id, 2, [LoggedSet(5, 60), LoggedSet(5, 60), LoggedSet(10, 60)]);
        expect(fit.nextTarget(id)!.weightKg, 65);
      });

      test('fallar descarga un 10 %', () {
        final id = bench();
        logged(id, 2, [LoggedSet(5, 60), LoggedSet(5, 60), LoggedSet(3, 60)]);
        final next = fit.nextTarget(id)!;
        expect(next.deload, isTrue);
        expect(next.weightKg, 55);
      });
    });

    test('la descarga usa el porcentaje y los fallos elegidos', () {
      final id = bench();
      fit.toggleProgress(id);
      use(id, fit.progressRule(id).copyWith(fails: 2, deloadPct: 20));
      logged(id, 6, [LoggedSet(8, 100), LoggedSet(6, 100)]);
      logged(id, 3, [LoggedSet(8, 100), LoggedSet(6, 100)]);
      expect(fit.nextTarget(id)!.weightKg, 80);
    });

    test('el rango no se cruza', () {
      const r = ProgressRule(kind: ProgressKind.double, low: 8, high: 12);
      expect(r.copyWith(low: 15).high, 16);
      expect(r.copyWith(high: 3).high, 9);
      expect(const ProgressRule(sets: 3, maxSets: 5).copyWith(sets: 6).maxSets, 7);
    });

    test('se guarda en la copia y se borra con los datos', () async {
      final id = bench();
      use(id, const ProgressRule(kind: ProgressKind.volume, low: 6, high: 10, sets: 2, maxSets: 4));
      fit.persistNow();
      await pumpEventQueue();
      fit.loadFromStore();
      final r = fit.progressRule(id);
      expect((r.kind, r.low, r.high, r.sets, r.maxSets), (ProgressKind.volume, 6, 10, 2, 4));
      fit.resetAllData();
      expect(fit.progressRule(id).kind, ProgressKind.linear);
    });

    group('5/3/1 sobre un máximo de entreno', () {
      void wave(String id, {double tm = 100, int extra = 0}) {
        use(id, ProgressRule(kind: ProgressKind.wave, tm: tm, extra: extra, since: ago(30).millisecondsSinceEpoch));
        if (!fit.hasProgress(id)) fit.toggleProgress(id);
        fit.progressStep[id] = 2.5;
      }

      List<LoggedSet> week(int w, {int last = 0}) => [
            for (var i = 0; i < 3; i++)
              LoggedSet(i == 2 && last > 0 ? last : kWaveReps[w][i], 100.0 * kWavePct[w][i] / 100),
          ];

      test('la semana 1 sale de los porcentajes y la última serie pide todas las que puedas', () {
        final id = bench();
        wave(id);
        expect(opening(id), [(5, 65.0), (5, 75.0), (5, 85.0)]);
        final r = fit.createRoutine('G');
        fit.toggleRoutineExercise(r, id);
        fit.startRoutine(fit.routines.firstWhere((x) => x.id == r));
        expect(fit.session!.exercises.single.sets.last.goal, '5+');
        fit.saveAndExit();
        expect(fit.nextTargetLabel(id), contains('5+'));
        expect(fit.nextWhy(id), t.nextWave(1));
      });

      test('cada entreno avanza una semana y la cuarta es suave', () {
        final id = bench();
        wave(id);
        logged(id, 9, week(0));
        expect(opening(id), [(3, 70.0), (3, 80.0), (3, 90.0)]);
        logged(id, 6, week(1));
        expect(opening(id), [(5, 75.0), (3, 85.0), (1, 95.0)]);
        logged(id, 3, week(2));
        expect(opening(id), [(5, 40.0), (5, 50.0), (5, 60.0)]);
        expect(fit.nextWhy(id), t.nextWaveLight);
        expect(fit.needsDeload(id), isFalse);
      });

      test('al cerrar el ciclo cumpliendo, el máximo sube; si fallas, baja un 10 %', () {
        final id = bench();
        wave(id);
        for (final (i, d) in [12, 9, 6, 3].indexed) {
          logged(id, d, week(i));
        }
        expect(fit.waveState(id), (tm: 102.5, week: 0));

        final other = fit.matchExerciseByName('Squat')!.id;
        wave(other);
        for (final (i, d) in [12, 9, 6, 3].indexed) {
          logged(other, d, week(i, last: i == 1 ? 2 : 0));
        }
        expect(fit.waveState(other), (tm: 90.0, week: 0));
      });

      test('series extra ligeras y cambiar el máximo no pierde la semana', () {
        final id = bench();
        wave(id, extra: 2);
        logged(id, 5, week(0));
        expect(opening(id), [(3, 70.0), (3, 80.0), (3, 90.0), (3, 70.0), (3, 70.0)]);
        fit.bumpWaveTm(id, 1);
        expect(fit.waveState(id), (tm: 102.5, week: 1));
      });

      test('elegirlo propone el máximo desde lo que ya levantas', () {
        final id = bench();
        logged(id, 3, [LoggedSet(5, 100)]);
        if (!fit.hasProgress(id)) fit.toggleProgress(id);
        fit.startWave(id);
        final st = fit.waveState(id)!;
        expect(st.week, 0);
        expect(st.tm, closeTo(105, 0.01));
      });
    });

    group('#374 esquemas de series', () {
      void on(String id, ProgressRule r) {
        use(id, r);
        if (!fit.hasProgress(id)) fit.toggleProgress(id);
      }

      test('serie top y descargas: sale de unas series iguales y solo la top manda', () {
        final id = bench();
        on(id, const ProgressRule(kind: ProgressKind.double, low: 6, high: 10, scheme: SetScheme.topSet));
        logged(id, 3, [LoggedSet(8, 100), LoggedSet(8, 100), LoggedSet(8, 100)]);
        expect(opening(id), [(9, 100.0), (9, 90.0), (9, 90.0)]);

        logged(id, 1, [LoggedSet(10, 100), LoggedSet(10, 90), LoggedSet(6, 90)]);
        expect(opening(id), [(6, 102.5), (6, 92.5), (6, 92.5)],
            reason: 'una descarga floja no frena la subida de la top');
        expect(fit.nextTargetLabel(id), contains('× 6'));
      });

      test('pirámide inversa lineal: cada serie baja un 10 % y sube 2 repes', () {
        final id = bench();
        on(id, const ProgressRule(kind: ProgressKind.linear, scheme: SetScheme.pyramid));
        logged(id, 5, [LoggedSet(6, 100), LoggedSet(8, 90), LoggedSet(10, 80)]);
        logged(id, 2, [LoggedSet(6, 100), LoggedSet(7, 90), LoggedSet(9, 80)]);
        expect(opening(id), [(6, 102.5), (8, 92.5), (10, 82.5)]);
      });

      test('lineal: si la top se queda corta, repite y cuenta para descargar', () {
        final id = bench();
        on(id, const ProgressRule(kind: ProgressKind.linear, scheme: SetScheme.topSet, fails: 2));
        logged(id, 5, [LoggedSet(6, 100), LoggedSet(6, 90)]);
        logged(id, 2, [LoggedSet(5, 100), LoggedSet(6, 90)]);
        expect(opening(id), [(5, 100.0), (5, 90.0), (5, 90.0)], reason: 'la rutina trae 3 series');
        expect(fit.stallStreak(id), 1);
      });

      test('la bajada se elige y una rutina con más series las rellena siguiendo el esquema', () {
        final id = bench();
        on(id, const ProgressRule(kind: ProgressKind.double, low: 6, high: 10, scheme: SetScheme.pyramid, dropPct: 5));
        logged(id, 2, [LoggedSet(8, 100), LoggedSet(8, 100)]);
        final r = fit.createRoutine('R4');
        fit.toggleRoutineExercise(r, id);
        fit.setRoutineSetCount(r, id, 4);
        fit.startRoutine(fit.routines.firstWhere((x) => x.id == r));
        final sets = [for (final s in fit.session!.exercises.single.sets.where((s) => s.kind != SetKind.warmup)) (s.reps, s.weight)];
        fit.saveAndExit();
        expect(sets, [(9, 100.0), (11, 95.0), (13, 90.0), (15, 85.0)]);
      });

      test('solo vale con lineal y doble, y se guarda', () {
        const r = ProgressRule(kind: ProgressKind.double, scheme: SetScheme.pyramid, dropPct: 15);
        final back = ProgressRule.fromJson(r.toJson());
        expect((back.scheme, back.dropPct), (SetScheme.pyramid, 15));
        expect(const ProgressRule().toJson().containsKey('sc'), isFalse);
        expect(r.copyWith(kind: ProgressKind.volume).activeScheme, SetScheme.straight);
        expect(r.copyWith(kind: ProgressKind.amrap).activeScheme, SetScheme.straight);
        expect(r.copyWith(dropPct: 90).dropPct, 25);
      });

      test('sin progresión aplicada respeta lo que hiciste', () {
        final id = bench();
        use(id, const ProgressRule(kind: ProgressKind.linear, scheme: SetScheme.topSet));
        if (fit.hasProgress(id)) fit.toggleProgress(id);
        logged(id, 2, [LoggedSet(8, 60), LoggedSet(8, 60)]);
        expect(opening(id), [(8, 60.0), (8, 60.0), (8, 60.0)]);
        expect(fit.schemePreview(id), isNotNull, reason: 'la hoja enseña igual cómo quedaría');
      });
    });
  });

  group('progresión automática', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    String bench() => fit.matchExerciseByName('Barbell Bench Press')!.id;

    Routine routineWith(List<String> ids) {
      final id = fit.createRoutine('Push');
      for (final ex in ids) {
        fit.toggleRoutineExercise(id, ex);
      }
      return fit.routines.firstWhere((r) => r.id == id);
    }

    group('progresión automática', () {
      void logBench(int reps, double kg, int sets) {
        final r = routineWith([bench()]);
        fit.startRoutine(r);
        final session = fit.session!;
        while (session.exercises.first.sets.length > sets) {
          session.exercises.first.sets.removeLast();
        }
        for (var i = 0; i < sets; i++) {
          fit.setSessionReps(0, i, reps);
          fit.setSessionWeight(0, i, kg);
          fit.toggleSet(0, i);
        }
        fit.finishSession();
        fit.saveAndExit();
      }

      test('sube el peso cuando cumpliste todas las repes', () {
        fit.toggleProgress(bench());
        logBench(5, 60, 3);

        final r = fit.routines.first;
        fit.startRoutine(r);
        expect(fit.session!.exercises.first.sets.first.weight, 62.5);
      });

      test('no sube si se te cayeron las repes', () {
        fit.toggleProgress(bench());
        final r = routineWith([bench()]);
        fit.startRoutine(r);
        final sets = fit.session!.exercises.first.sets;
        while (sets.length > 2) {
          sets.removeLast();
        }
        fit.setSessionReps(0, 0, 5);
        fit.setSessionWeight(0, 0, 60);
        fit.toggleSet(0, 0);
        fit.setSessionReps(0, 1, 3);
        fit.setSessionWeight(0, 1, 60);
        fit.toggleSet(0, 1);
        fit.finishSession();
        fit.saveAndExit();

        fit.startRoutine(fit.routines.first);
        expect(fit.session!.exercises.first.sets.first.weight, 60);
      });

      test('sin progresión el peso se queda como estaba', () {
        logBench(5, 60, 2);
        fit.startRoutine(fit.routines.first);
        expect(fit.session!.exercises.first.sets.first.weight, 60);
      });
    });

    group('recomendación para la próxima (issue #12)', () {
      void logBenchSets(List<(int, double)> sets) {
        final r = routineWith([bench()]);
        fit.startRoutine(r);
        final live = fit.session!.exercises.first.sets;
        while (live.length > sets.length) {
          live.removeLast();
        }
        while (live.length < sets.length) {
          fit.addSet(0);
        }
        for (var i = 0; i < sets.length; i++) {
          fit.setSessionReps(0, i, sets[i].$1);
          fit.setSessionWeight(0, i, sets[i].$2);
          fit.toggleSet(0, i);
        }
        fit.finishSession();
        fit.saveAndExit();
      }

      test('sin historial no propone nada', () {
        expect(fit.nextTarget(bench()), isNull);
        expect(fit.nextTargetLabel(bench()), isNull);
      });

      test('si cumpliste todas las repes propone subir', () {
        fit.toggleProgress(bench());
        logBenchSets([(10, 60), (10, 60), (10, 60)]);
        final next = fit.nextTarget(bench())!;
        expect(next.up, isTrue);
        expect(next.weightKg, 62.5);
        expect(next.reps, 10);
        expect(fit.nextTargetLabel(bench()), '62.5 kg × 10');
      });

      test('si se te cayeron las repes propone repetir el peso', () {
        logBenchSets([(10, 60), (8, 60)]);
        final next = fit.nextTarget(bench())!;
        expect(next.up, isFalse);
        expect(next.weightKg, 60);
      });

      test('respeta el incremento que hayas puesto en el ejercicio', () {
        fit.toggleProgress(bench());
        fit.bumpProgressStep(bench(), 1);
        fit.bumpProgressStep(bench(), 1);
        expect(fit.progressFor(bench()), 5);
        logBenchSets([(5, 100), (5, 100)]);
        expect(fit.nextTarget(bench())!.weightKg, 105);
      });

      test('en un ejercicio sin peso propone una repe más', () {
        final pushUp = fit.matchExerciseByName('Push-Up')!.id;
        expect(fit.isRepsOnly(pushUp), isTrue);
        final r = routineWith([pushUp]);
        fit.startRoutine(r);
        final live = fit.session!.exercises.first.sets;
        while (live.length > 1) {
          live.removeLast();
        }
        fit.setSessionReps(0, 0, 12);
        fit.setSessionWeight(0, 0, 0);
        fit.toggleSet(0, 0);
        fit.finishSession();
        fit.saveAndExit();

        final next = fit.nextTarget(pushUp)!;
        expect(next.up, isTrue);
        expect(next.reps, 13);
        expect(fit.nextTargetLabel(pushUp), isNull);
        expect(fit.lastSummaryFor(pushUp), '12 reps');
        fit.toggleProgress(pushUp);
        expect(fit.nextTargetLabel(pushUp), '13 reps');
      });

      test('#554 con la progresión apagada no enseña la próxima', () {
        logBenchSets([(10, 60), (10, 60)]);
        expect(fit.hasProgress(bench()), isFalse);
        expect(fit.nextTargetLabel(bench()), isNull);
        expect(fit.lastSummaryFor(bench()), '60×10 · 60×10');
      });
    });
  });

  group('#309 progresión por defecto', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    DateTime ago(int days) {
      final n = DateTime.now();
      return DateTime(n.year, n.month, n.day - days, 18);
    }

    String bench() => fit.matchExerciseByName('Barbell Bench Press')!.id;

    test('apagada no propone nada en un ejercicio sin configurar', () {
      final id = bench();
      fit.sessions.add(LoggedSession(ago(3), 1200, [LoggedExercise(id, id, 'chest', [LoggedSet(10, 60), LoggedSet(10, 60)])]));
      expect(fit.hasProgress(id), isFalse);
    });

    test('subir repeticiones suma una por serie y al llegar a 12 sube el peso', () {
      final id = bench();
      fit.setAutoProgress('reps');
      fit.sessions.add(LoggedSession(ago(6), 1200, [LoggedExercise(id, id, 'chest', [LoggedSet(10, 60), LoggedSet(10, 60)])]));
      var next = fit.nextTarget(id)!;
      expect(next.move, NextMove.reps);
      expect(next.reps, 11);
      expect(next.weightKg, 60);

      fit.sessions.add(LoggedSession(ago(3), 1200, [LoggedExercise(id, id, 'chest', [LoggedSet(12, 60), LoggedSet(12, 60)])]));
      next = fit.nextTarget(id)!;
      expect(next.move, NextMove.up);
      expect(next.reps, 8);
      expect(next.weightKg, greaterThan(60));
    });

    test('un ejercicio apagado a mano sigue apagado con la progresión por defecto', () {
      final id = bench();
      fit.setAutoProgress('weight');
      expect(fit.hasProgress(id), isTrue);
      fit.toggleProgress(id);
      expect(fit.hasProgress(id), isFalse);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.autoProgress, 'weight');
      expect(fit.hasProgress(id), isFalse);
      fit.toggleProgress(id);
      expect(fit.hasProgress(id), isTrue);
    });
  });

  group('semana de descarga', () {
    tearDown(() {
      fit.setDeloadEvery(0);
      fit.saveAndExit();
    });

    test('toca la última semana del ciclo y la siguiente se cuenta bien', () {
      fit.setDeloadEvery(4);
      fit.deloadFrom = DateTime.now().subtract(const Duration(days: 21));
      expect(fit.deloadWeek, isTrue);
      fit.deloadFrom = DateTime.now();
      expect(fit.deloadWeek, isFalse);
      expect(fit.weeksToDeload, 3);
    });

    test('cualquier sesión se puede marcar como ligera sin tocar las series', () {
      final id = fit.createRoutine('Ligera');
      fit.toggleRoutineExercise(id, 'EIeI8Vf');
      final r = fit.routines.firstWhere((x) => x.id == id);
      fit.startRoutine(r);
      final s = fit.session!;
      final before = s.exercises.first.sets.length;
      expect(s.deload, isFalse);
      fit.toggleLightSession();
      expect(s.deload, isTrue);
      expect(s.lightened, isFalse);
      expect(s.exercises.first.sets.length, before);
      expect(WorkoutSession.fromJson(s.toJson()).deload, isTrue);
      fit.toggleLightSession();
      expect(s.deload, isFalse);
    });

    test('en descarga la sesión lleva la mitad de series, y entrenar normal las devuelve', () {
      final id = fit.createRoutine('Descarga');
      fit.toggleRoutineExercise(id, 'EIeI8Vf');
      final r = fit.routines.firstWhere((x) => x.id == id);
      fit.startRoutine(r);
      final normal = fit.session!.exercises.first.sets.where((s) => s.kind != SetKind.warmup).length;
      fit.saveAndExit();
      fit.setDeloadEvery(4);
      fit.deloadFrom = DateTime.now().subtract(const Duration(days: 21));
      fit.startRoutine(r);
      final s = fit.session!;
      expect(s.deload, isTrue);
      expect(s.exercises.first.sets.where((x) => x.kind != SetKind.warmup).length, (normal / 2).ceil());
      expect(fit.canSkipDeload, isTrue);
      fit.skipDeload();
      expect(s.deload, isFalse);
      expect(s.exercises.first.sets.where((x) => x.kind != SetKind.warmup).length, normal);
    });

    test('en los asistidos la descarga da más ayuda, no menos', () {
      final id = fit.allExercises.firstWhere((e) => fit.isAssisted(e.id)).id;
      fit.sessions.add(LoggedSession(DateTime.now().subtract(const Duration(days: 3)), 1800, [
        LoggedExercise(id, id, 'back', [LoggedSet(8, 40), LoggedSet(8, 40)]),
      ]));
      addTearDown(fit.sessions.clear);
      fit.setDeloadEvery(4);
      fit.deloadFrom = DateTime.now().subtract(const Duration(days: 21));
      final r = fit.createRoutine('Asistida');
      fit.toggleRoutineExercise(r, id);
      fit.startRoutine(fit.routineById(r)!);
      expect(fit.session!.exercises.first.sets.last.weight, greaterThan(40));
    });

    test('con placas la descarga cae en una placa que existe', () {
      final id = fit.matchExerciseByName('Leg Extension')!.id;
      fit.sessions.add(LoggedSession(DateTime.now().subtract(const Duration(days: 3)), 1800, [
        LoggedExercise(id, id, 'quads', [LoggedSet(10, 52), LoggedSet(10, 52)]),
      ]));
      addTearDown(fit.sessions.clear);
      fit.setWeightStack(id, [38, 45, 52, 59]);
      addTearDown(() => fit.setWeightStack(id, const []));
      fit.setDeloadEvery(4);
      fit.deloadFrom = DateTime.now().subtract(const Duration(days: 21));
      final r = fit.createRoutine('Placas');
      fit.toggleRoutineExercise(r, id);
      fit.startRoutine(fit.routineById(r)!);
      expect(fit.session!.exercises.first.sets.last.weight, 52);
    });
  });

  group('cada lado', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
    });

    tearDown(() => fit.saveAndExit());

    test('una serie con dos lados guarda el más flojo y los dos números', () {
      final st = SessionSet(10, 40, true, repsR: 8);
      expect(st.weakReps, 8);
      final logged = st.logged;
      expect(logged.reps, 8);
      expect(logged.left, 10);
      expect(logged.right, 8);
      expect(logged.sided, isTrue);
      final back = LoggedSet.fromJson(logged.toJson());
      expect(back.left, 10);
      expect(back.right, 8);
      expect(back.reps, 8);
      expect(SessionSet.fromJson(st.toJson()).repsR, 8);
    });

    test('una serie antigua sin lados se lee igual', () {
      final old = LoggedSet.fromJson({'r': 9, 'w': 30.0});
      expect(old.sided, isFalse);
      expect(old.reps, 9);
      expect(old.toJson().containsKey('rl'), isFalse);
    });

    test('al activar «cada lado» las series abren con los dos lados y siguen al lado flojo', () {
      final id = fit.createRoutine('Lados');
      fit.toggleRoutineExercise(id, 'EIeI8Vf');
      final r = fit.routines.firstWhere((x) => x.id == id);
      fit.toggleSidedReps('EIeI8Vf');
      expect(fit.isSidedReps('EIeI8Vf'), isTrue);
      fit.startRoutine(r);
      final sets = fit.session!.exercises.first.sets;
      expect(sets.every((st) => st.repsR == st.reps), isTrue);
      fit.setSessionRepsRight(0, 0, 6);
      expect(sets.first.repsR, 6);
      expect(sets.first.weakReps, 6);
      expect(sets.first.logged.reps, 6);
      fit.toggleSidedReps('EIeI8Vf');
      expect(sets.every((st) => st.repsR == null), isTrue);
    });

    test('cada lado se guarda en la rutina y no en el ejercicio #599', () {
      const id = 'EIeI8Vf';
      final both = fit.createRoutine('Dos brazos');
      fit.toggleRoutineExercise(both, id);
      final one = fit.createRoutine('Un brazo');
      fit.toggleRoutineExercise(one, id);
      fit.toggleRoutineSides(one, id);
      expect(fit.sidesInRoutine(one, id), isTrue);
      expect(fit.sidesInRoutine(both, id), isFalse);
      expect(fit.isSidedReps(id), isFalse);

      final n = DateTime.now();
      fit.sessions.add(LoggedSession(DateTime(n.year, n.month, n.day - 3, 18), 1200,
          [LoggedExercise(id, id, 'chest', [LoggedSet(8, 60), LoggedSet(8, 60)])]));
      fit.sessions.add(LoggedSession(DateTime(n.year, n.month, n.day - 2, 18), 1200,
          [LoggedExercise(id, id, 'chest', [LoggedSet(10, 25, left: 10, right: 10)])]));

      fit.startRoutine(fit.routines.firstWhere((r) => r.id == one));
      final single = fit.session!.exercises.first;
      expect(fit.sidedRepsIn(single), isTrue);
      expect(single.sets.where((st) => st.counts).every((st) => st.repsR != null && st.weight == 25), isTrue);
      fit.saveAndExit();

      fit.startRoutine(fit.routines.firstWhere((r) => r.id == both));
      final pair = fit.session!.exercises.first;
      expect(fit.sidedRepsIn(pair), isFalse);
      expect(pair.sets.where((st) => st.counts).every((st) => st.repsR == null && st.weight == 60), isTrue);
    });
  });
}
