import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart' show PrimaryButton;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('widgets de nutrición', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
    });

    test('lo tocado en el widget se apunta con su hora, en su día, y lo muy viejo se ignora', () {
      final now = DateTime.now();
      final ms = now.subtract(const Duration(minutes: 5)).millisecondsSinceEpoch;
      final twoDays = now.subtract(const Duration(days: 2));
      final old = twoDays.millisecondsSinceEpoch;
      final stale = now.subtract(const Duration(days: 10)).millisecondsSinceEpoch;
      final food = fit.saveFood(name: 'Batido', macros: const Macros(kcal: 120, protein: 24));
      final before = fit.waterOn(now);
      final n = fit.takeWidgetLog('w,$ms,250;w,$old,250;w,$stale,250;s,$ms,${food.id};x,1,2;w,bad,3');
      expect(n, 3);
      expect(fit.waterOn(twoDays), 250);
      expect(fit.waterOn(now), before + 250);
      expect(fit.totalOn(now).protein.round(), 24);
      expect(fit.waterSipsOn(now).last.at.millisecondsSinceEpoch, ms);
    });
  });

  group('#226 batidos marcados', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
    });

    const whey = Macros(kcal: 120, protein: 24, carbs: 3, fat: 1.5);

    test('elegir un batido lo marca y solo los marcados salen en la lista', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      fit.saveFood(name: 'Avena', macros: const Macros(kcal: 380));
      fit.setShakeFood(a.id);
      expect(fit.isShakeFood(a.id), isTrue);
      expect(fit.shakeFoodItems.map((f) => f.id), [a.id]);
    });

    test('el batido va a la comida abierta arriba', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      expect(fit.openMeal, fit.defaultMeal);
      fit.pickMeal(Meal.dinner);
      expect(fit.logFood(a, meal: fit.openMeal).meal, Meal.dinner);
      fit.pickedMeal = null;
    });

    test('quitar la marca del elegido pasa al siguiente marcado', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      final b = fit.saveFood(name: 'Vegano', macros: whey);
      fit.setShakeFood(a.id);
      fit.setShakeTag(b.id, true);
      fit.setShakeTag(a.id, false);
      expect(fit.shakeFoodId, b.id);
      fit.setShakeTag(b.id, false);
      expect(fit.shakeFoodId, '');
      expect(fit.shakeFood, isNull);
    });

    test('marcar el primero lo deja elegido para el vaso', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      fit.setShakeTag(a.id, true);
      expect(fit.shakeFoodId, a.id);
    });

    test('borrar el alimento quita la marca', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      fit.setShakeTag(a.id, true);
      fit.deleteFood(a.id);
      expect(fit.shakeFoods, isEmpty);
    });

    test('las marcas sobreviven a guardar y cargar', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      final b = fit.saveFood(name: 'Vegano', macros: whey);
      fit.setShakeFood(a.id);
      fit.setShakeTag(b.id, true);
      final data = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      fit.applyBackup(data);
      expect(fit.shakeFoods.toSet(), {a.id, b.id});
      expect(fit.shakeFoodId, a.id);
    });

    test('una copia antigua sin marcas conserva su batido elegido', () {
      final a = fit.saveFood(name: 'Whey', macros: whey);
      fit.setShakeFood(a.id);
      final data = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      (data['nutrition'] as Map).remove('shakes');
      fit.applyBackup(data);
      expect(fit.shakeFoods, [a.id]);
      expect(fit.shakeFoodId, a.id);
    });
  });

  group('#247 completa tu día', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.setUnits('kg');
      setAppLanguage('en');
    });

    setUp(() {
      fit.nutritionBeta = true;
      fit.setAddBurned(false);
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000, protein: 150));
      fit.setTracker(Tracker.protein, true);
    });

    FoodItem chicken() =>
        fit.saveFood(name: 'Pollo', grams: 100, macros: const Macros(kcal: 120, protein: 25, carbs: 0, fat: 2));
    FoodItem rice() =>
        fit.saveFood(name: 'Arroz', grams: 100, macros: const Macros(kcal: 350, protein: 7, carbs: 78, fat: 1));

    test('un alimento proteico cierra la proteína sin pasarse de kcal', () {
      fit.logFood(fit.saveFood(name: 'Base', grams: 100, macros: const Macros(kcal: 1500, protein: 100, carbs: 150, fat: 50)));
      expect(fit.fillGrams(chicken()), closeTo(200, 0.01));
    });

    test('si las kcal se acaban antes, manda el tope de kcal', () {
      fit.logFood(fit.saveFood(name: 'Base', grams: 100, macros: const Macros(kcal: 1880, protein: 60, carbs: 200, fat: 60)));
      expect(fit.fillGrams(chicken()), closeTo(100, 0.01));
    });

    test('un alimento con poca proteína solo rellena las kcal', () {
      fit.logFood(fit.saveFood(name: 'Base', grams: 100, macros: const Macros(kcal: 1300, protein: 145, carbs: 100, fat: 40)));
      expect(fit.fillGrams(rice()), closeTo(200, 0.01));
    });

    test('sin kcal libres no propone nada', () {
      fit.logFood(fit.saveFood(name: 'Base', grams: 100, macros: const Macros(kcal: 2100, protein: 100, carbs: 200, fat: 60)));
      expect(fit.fillGrams(chicken()), isNull);
    });

    test('al editar una entrada, su propia ración no cuenta como comida', () {
      final e = fit.logFood(chicken(), servings: 2);
      expect(fit.fillGrams(chicken(), replacing: e.total), closeTo(600, 0.01));
    });

    test('te quedarán: resta lo que vas a apuntar', () {
      fit.logFood(fit.saveFood(name: 'Base', grams: 100, macros: const Macros(kcal: 1000, protein: 50, carbs: 100, fat: 30)));
      final left = fit.leftAfter(const Macros(kcal: 240, protein: 50, carbs: 0, fat: 4));
      expect(left.kcal, 760);
      expect(left.protein, 50);
    });
  });

  group('comidas propias y días futuros', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.setUnits('kg');
      fit.autoAdvance = false;
    });

    tearDown(() {
      if (fit.session != null) fit.saveAndExit();
    });

    group('#269 categoría en comidas propias', () {
      test('se guarda, sobrevive a la copia y filtra la búsqueda', () {
        final mine = fit.saveFood(name: 'Pollo marca X', grams: 100, macros: const Macros(kcal: 110), cat: FoodCat.meat);
        fit.saveFood(name: 'Yogur', grams: 125, macros: const Macros(kcal: 80), cat: FoodCat.dairy);
        fit.saveFood(name: 'Sin nada', macros: const Macros(kcal: 50));
        expect(FoodItem.fromJson(mine.toJson()).cat, FoodCat.meat);
        expect(fit.searchFoods('', cat: FoodCat.meat).map((f) => f.name), ['Pollo marca X']);
        expect(fit.searchFoods(''), hasLength(3));
      });

      test('editar puede cambiar o quitar la categoría', () {
        final f = fit.saveFood(name: 'Pan', cat: FoodCat.bakery);
        expect(fit.saveFood(id: f.id, name: 'Pan', cat: FoodCat.grain).cat, FoodCat.grain);
        expect(fit.saveFood(id: f.id, name: 'Pan').cat, isNull);
      });
    });

    group('#273 comidas al futuro', () {
      test('se puede mover una comida a mañana y ver ese día', () {
        final food = fit.saveFood(name: 'Cena', macros: const Macros(kcal: 600));
        final e = fit.logFood(food);
        final now = DateTime.now();
        final tomorrow = DateTime(now.year, now.month, now.day + 1);
        fit.moveEntryToDay(e.id, tomorrow);
        expect(fit.entriesOn(tomorrow).map((x) => x.id), [e.id]);
        fit.setNutritionDay(tomorrow);
        expect(fit.nutritionDay, tomorrow);
        fit.setNutritionDay(DateTime(now.year, now.month, now.day + 30));
        expect(fit.nutritionDay, DateTime(now.year, now.month, now.day + 7));
      });
    });
  });

  group('repaso de nutrición', () {
    final today = todayDate();

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setUnits('kg');
    });

    tearDown(() => dayCutoffHour = 0);

    test('pasar un suplemento a cada dos días no borra la racha de antes', () {
      final s = fit.addSupplement('Creatina')!;
      for (var i = 5; i >= 1; i--) {
        fit.takeSupplementsOn(shiftDays(today, -i), [s.id]);
      }
      expect(fit.suppStreak(id: s.id).current, 5);
      fit.updateSupplement(s.id, every: 2);
      expect(fit.suppStreak(id: s.id).current, 5);
      expect(fit.suppAdherence(id: s.id, days: 6), (due: 6, taken: 5));
    });

    test('un suplemento que aún no ha empezado no debe días pasados al cambiar su calendario', () {
      final s = fit.addSupplement('Zinc', from: shiftDays(today, 1))!;
      fit.updateSupplement(s.id, every: 2);
      expect(fit.supplements.single.dueOn(shiftDays(today, -1)), isFalse);
    });

    test('desmarcar sin existencias no inventa pastillas', () {
      final s = fit.addSupplement('Omega 3', amount: 2, stock: 1)!;
      fit.toggleSupplement(s.id);
      expect(fit.supplements.single.stock, 0);
      fit.toggleSupplement(s.id);
      expect(fit.supplements.single.stock, 1);
    });

    test('de madrugada, con el día que empieza más tarde, sigue siendo la cena', () {
      dayCutoffHour = 4;
      final food = fit.saveFood(name: 'Batido', macros: const Macros(kcal: 200));
      final at = DateTime(today.year, today.month, today.day, 1);
      expect(fit.takeWidgetLog('s,${at.millisecondsSinceEpoch},${food.id}'), 1);
      expect(fit.foodLog.single.meal, Meal.dinner);
    });

    test('un día futuro con rutina usa los objetivos de entreno', () {
      final day = shiftDays(today, 2);
      fit.routines.add(Routine('leg', 'Pierna', []));
      fit.assignRoutineToDay(day.weekday, 'leg');
      expect(fit.isTrainingDay(day), isTrue);
      expect(fit.isTrainingDay(shiftDays(day, -7)), isFalse);
    });

    test('lo que queda para la IA es lo mismo que enseña el anillo', () {
      fit.setNutritionGoals(const NutritionGoals(kcal: 2000));
      fit.setAddBurned(true);
      fit.sessions.add(LoggedSession(atClock(today, 12, 0), 3600, const []));
      final left = fit.mealAiTargets(Meal.lunch, day: false).leftKcal;
      expect(fit.burnedOn(today), greaterThan(0));
      expect(left, fit.kcalBudgetOn(today));
    });

    test('un lote no se puede quedar sin peso al editarlo', () {
      final rice = fit.saveFood(name: 'Arroz', grams: 100, macros: const Macros(kcal: 350));
      final egg = fit.saveFood(name: 'Huevo', macros: const Macros(kcal: 80));
      final b = fit.saveBatch(name: 'Arroz', items: [fit.entryFor(rice, servings: 5)])!;
      expect(fit.saveBatch(id: b.id, name: 'Arroz', items: [fit.entryFor(egg)]), isNull);
      expect(fit.activeBatches.single.totalGrams, 500);
    });

    test('deshacer el archivado de un alimento le devuelve su estrella', () {
      final a = fit.saveFood(name: 'A');
      final b = fit.saveFood(name: 'B');
      fit.toggleFavoriteFood(a.id);
      fit.toggleFavoriteFood(b.id);
      final star = fit.setFoodArchived(a.id, true);
      expect(fit.favoriteFoods, [b.id]);
      fit.setFoodArchived(a.id, false, star: star);
      expect(fit.favoriteFoods, [b.id, a.id]);
    });

    test('mover un plan salta los archivados, que no se ven', () {
      final a = fit.createMealPlan(name: 'A');
      final x = fit.createMealPlan(name: 'X');
      final b = fit.createMealPlan(name: 'B');
      fit.setPlanArchived(x.id, true);
      fit.moveMealPlan(b.id, -1);
      expect(fit.activeMealPlans.map((p) => p.id), [b.id, a.id]);
    });

    test('un plan importado no esconde comidas en una franja que no tienes', () {
      final food = fit.saveFood(name: 'Cena', macros: const Macros(kcal: 600));
      final plan = fit.createMealPlan(name: 'Plan');
      fit.addPlanItem(plan.id, fit.entryFor(food, meal: Meal.dinner));
      final json = fit.exportMealPlansJson([plan]);
      fit.deleteMealPlan(plan.id);
      fit.removeMealSlot(Meal.dinner);
      fit.removeMealSlot(Meal.snacks);
      expect(fit.importMealPlans(json), 1);
      final meal = fit.mealPlans.single.items.single.meal;
      expect(fit.mealSlots.map((s) => s.meal), contains(meal));
    });

    test('borrar un ayuno se puede deshacer con su objetivo', () {
      final now = DateTime.now();
      fit.setFastGoal(18);
      final r = fit.saveFast(now.subtract(const Duration(hours: 40)), now.subtract(const Duration(hours: 20)))!;
      fit.setFastGoal(16);
      fit.removeFast(r);
      fit.restoreFast(r);
      fit.restoreFast(r);
      expect(fit.fasts.single.goalHours, 18);
    });

    test('lo apuntado en otro día cae a las 12 también con cambio de hora', () {
      final food = fit.saveFood(name: 'Pan', macros: const Macros(kcal: 100));
      for (final day in [DateTime(2026, 3, 29), DateTime(2026, 10, 25)]) {
        fit.setNutritionDay(day);
        expect(fit.logFood(food).at.hour, 12);
      }
    });

    test('un suplemento cada dos días no se descuadra con el cambio de hora', () {
      for (final start in [DateTime(2026, 3, 28), DateTime(2026, 10, 24)]) {
        final s = Supplement(id: 's', name: 'Hierro', every: 2, from: start);
        expect([for (var i = 0; i < 6; i++) s.dueOn(shiftDays(start, i))], [true, false, true, false, true, false]);
      }
      expect(daysBetween(DateTime(2026, 3, 28), DateTime(2026, 4, 4)), 7);
    });

    test('mover a mañana algo ya enviado lo quita de Health Connect', () {
      final food = fit.saveFood(name: 'Cena', macros: const Macros(kcal: 600));
      final e = fit.logFood(food);
      fit.loadNutrition({...fit.nutritionJson(), 'hcFood': true});
      fit.moveEntryToDay(e.id, shiftDays(today, 2));
      final changes = fit.hcFoodChanges(DateTime.now());
      expect(changes.put, isEmpty);
      expect(changes.gone, [e.id]);
      fit.loadNutrition(null);
    });

    test('lo planeado para mañana se manda a Health Connect cuando llega, aunque se cierre la app', () {
      final food = fit.saveFood(name: 'Cena', macros: const Macros(kcal: 600));
      final e = fit.logFood(food);
      fit.moveEntryToDay(e.id, shiftDays(today, 2));
      fit.loadNutrition({...fit.nutritionJson(), 'hcFood': true});
      expect(fit.hcFoodChanges(DateTime.now()).put, isEmpty);
      expect(fit.hcFoodChanges(DateTime.now().add(const Duration(days: 4))).put.single.id, e.id);
      fit.loadNutrition(null);
    });

    Future<void> open(WidgetTester tester, void Function(BuildContext) show) async {
      tester.view.physicalSize = const Size(1080, 6000);
      tester.view.devicePixelRatio = 2.75;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Builder(
          builder: (context) =>
              Scaffold(body: TextButton(onPressed: () => show(context), child: const Text('abrir'))),
        ),
      ));
      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();
    }

    testWidgets('se puede escribir un cuarto de ración', (tester) async {
      final serving = fit.saveFood(name: 'Tarta', macros: const Macros(kcal: 400));
      await open(tester, (c) => showLogFoodSheet(c, serving, Meal.lunch));
      await tester.tap(find.byIcon(PhosphorIconsBold.pencilSimple).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '0,25');
      await tester.tap(find.text(t.set));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(PrimaryButton).last);
      await tester.pumpAndSettle();
      expect(fit.foodLog.single.servings, 0.25);
      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('un suplemento que empezaba mañana se puede adelantar a hoy', (tester) async {
      final s = fit.addSupplement('Hierro', from: shiftDays(today, 1))!;
      await open(tester, (c) => showSupplementEditor(c, supp: s));
      await tester.tap(find.text(t.nutritionToday));
      await tester.pump();
      await tester.tap(find.byType(PrimaryButton).last);
      await tester.pumpAndSettle();
      expect(fit.supplements.single.dueOn(today), isTrue);
    });

    testWidgets('con 3 g en la olla los botones no rompen', (tester) async {
      final rice = fit.saveFood(name: 'Arroz', grams: 100, macros: const Macros(kcal: 350));
      final b = fit.saveBatch(name: 'Arroz', items: [fit.entryFor(rice, servings: 5)])!;
      fit.setBatchLeft(b.id, 3);
      await open(tester, (c) => showBatchLogSheet(c, b, Meal.lunch));
      await tester.tap(find.text('g'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('–'));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });
}
