import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('dayOf y atClock', () {
    tearDown(() => dayCutoffHour = 0);

    test('sin corte el día es el del calendario', () {
      dayCutoffHour = 0;
      expect(dayOf(DateTime(2026, 12, 14, 1, 30)), DateTime(2026, 12, 14));
      expect(dayOf(DateTime(2026, 12, 14, 23, 59)), DateTime(2026, 12, 14));
    });

    test('antes de la hora de corte cuenta el día anterior', () {
      dayCutoffHour = 4;
      expect(dayOf(DateTime(2026, 12, 14, 1, 30)), DateTime(2026, 12, 13));
      expect(dayOf(DateTime(2026, 12, 14, 3, 59, 59)), DateTime(2026, 12, 13));
      expect(dayOf(DateTime(2026, 12, 14, 4)), DateTime(2026, 12, 14));
      expect(dayOf(DateTime(2026, 1, 1, 2)), DateTime(2025, 12, 31));
      expect(dayOf(DateTime(2026, 3, 1, 2)), DateTime(2026, 2, 28));
    });

    test('un día que ya es día no se mueve', () {
      dayCutoffHour = 6;
      expect(dayOf(DateTime(2026, 12, 14)), DateTime(2026, 12, 14));
      expect(dayOf(DateTime(2026, 12, 14, 12)), DateTime(2026, 12, 14));
      expect(dayOf(dayOf(DateTime(2026, 12, 14, 2))), DateTime(2026, 12, 13));
    });

    test('atClock pone la hora dentro del día lógico', () {
      dayCutoffHour = 4;
      final late = atClock(DateTime(2026, 12, 13), 1, 30);
      expect(late, DateTime(2026, 12, 14, 1, 30));
      expect(dayOf(late), DateTime(2026, 12, 13));
      expect(atClock(DateTime(2026, 12, 13), 22, 0), DateTime(2026, 12, 13, 22));
      dayCutoffHour = 0;
      expect(atClock(DateTime(2026, 12, 13), 1, 30), DateTime(2026, 12, 13, 1, 30));
    });

    test('el cambio de hora no mueve el borde del día', () {
      dayCutoffHour = 4;
      for (final d in [DateTime(2026, 3, 29), DateTime(2026, 10, 25), DateTime(2026, 3, 8), DateTime(2026, 11, 1)]) {
        expect(dayOf(DateTime(d.year, d.month, d.day, 3, 30)), shiftDays(d, -1));
        expect(dayOf(DateTime(d.year, d.month, d.day, 4, 0)), d);
        expect(dayOf(atClock(d, 23, 0)), d);
        expect(dayOf(atClock(d, 2, 30)), d);
      }
    });

    test('hoy es el día lógico de ahora', () {
      dayCutoffHour = 6;
      expect(todayDate(), dayOf(DateTime.now()));
    });
  });

  group('#487 el día empieza más tarde', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.setUnits('kg');
      setAppLanguage('en');
    });

    tearDown(() {
      if (fit.session != null) fit.saveAndExit();
      fit.setDayCutoff(0);
    });

    String bench() => fit.matchExerciseByName('Bench Press')!.id;

    LoggedSession at(DateTime start) => LoggedSession(start.add(const Duration(hours: 1)), 3600, [
          LoggedExercise(bench(), 'Bench Press', 'chest', [LoggedSet(5, 80)]),
        ]);

    test('un entreno de madrugada cuenta para el día anterior y vuelve al quitarlo', () {
      fit.setDayCutoff(5);
      final yesterday = shiftDays(todayDate(), -1);
      final night = atClock(yesterday, 1, 0);
      fit.sessions.add(at(night));
      expect(fit.sessionsOn(yesterday), hasLength(1));
      expect(fit.sessionsOn(shiftDays(yesterday, 1)), isEmpty);
      expect(fit.sessions.single.dayKey, yesterday);
      fit.setDayCutoff(0);
      expect(fit.sessionsOn(yesterday), isEmpty);
      expect(fit.sessionsOn(shiftDays(yesterday, 1)), hasLength(1));
    });

    test('la racha no se rompe por entrenar pasada la medianoche', () {
      fit.setDayCutoff(5);
      final today = todayDate();
      fit.sessions
        ..add(at(atClock(shiftDays(today, -3), 19, 0)))
        ..add(at(atClock(shiftDays(today, -2), 1, 0)))
        ..add(at(atClock(shiftDays(today, -1), 2, 0)));
      fit.refreshAwards(silent: true);
      expect([for (var i = 3; i >= 1; i--) fit.sessionsOn(shiftDays(today, -i)).length], [1, 1, 1]);
      expect(fit.currentStreak, 3);
      fit.setDayCutoff(0);
      expect(fit.sessionsOn(shiftDays(today, -2)), isEmpty);
      expect(fit.currentStreak, lessThan(3));
    });

    test('las comidas y el agua de madrugada van al día anterior', () {
      fit.setDayCutoff(5);
      final yesterday = shiftDays(todayDate(), -1);
      final night = atClock(yesterday, 2, 15);
      fit.foodLog.add(FoodEntry(id: 'f1', at: night, meal: Meal.snacks, name: 'Toast', per: const Macros(kcal: 200)));
      fit.waterLog.add(WaterSip(night, 300));
      fit.notifyListeners();
      expect(fit.entriesOn(yesterday).map((e) => e.id), ['f1']);
      expect(fit.sipsOn(yesterday), 300);
      expect(fit.entriesOn(shiftDays(yesterday, 1)), isEmpty);
    });

    test('la semana empieza por el día lógico', () {
      fit.setWeekStart(DateTime.monday);
      fit.setDayCutoff(4);
      var monday = DateTime(2026, 12, 14);
      expect(monday.weekday, DateTime.monday);
      expect(fit.weekStartOf(DateTime(2026, 12, 14, 2)), DateTime(2026, 12, 7));
      expect(fit.weekStartOf(DateTime(2026, 12, 14, 9)), monday);
      monday = DateTime(2026, 12, 7);
      expect(fit.weekStartOf(monday), monday);
    });

    test('se guarda, vuelve a cargarse y se borra con todo lo demás', () {
      fit.setDayCutoff(3);
      expect(fit.toJson()['dayCutoff'], 3);
      fit.persistNow();
      dayCutoffHour = 0;
      fit.loadFromStore();
      expect(dayCutoffHour, 3);
      fit.setDayCutoff(99);
      expect(dayCutoffHour, kMaxDayCutoff);
      fit.resetAllData();
      expect(dayCutoffHour, 0);
      expect(fit.toJson().containsKey('dayCutoff'), isFalse);
    });

    test('al cambiarlo, la nutrición abierta en hoy sigue en hoy', () {
      fit.nutritionDay = todayDate();
      fit.setDayCutoff(6);
      expect(fit.nutritionDay, todayDate());
      fit.setDayCutoff(0);
      expect(fit.nutritionDay, todayDate());
    });

    test('al apuntar un día pasado, empezar a la una sigue siendo ese día', () {
      dayCutoffHour = 4;
      final day = todayDate().subtract(const Duration(days: 3));
      fit.session = WorkoutSession()
        ..manual = true
        ..exercises = [SessionExercise(bench(), 'Bench', 'chest', [SessionSet(8, 80, true)])]
        ..loggedAt = DateTime(day.year, day.month, day.day, 18);
      fit.setManualStart(60);
      expect(dayOf(fit.manualStart!), day);
      fit.saveAndExit();
    });
  });
}
