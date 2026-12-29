import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  int sum(List<int> s) => s.reduce((a, b) => a + b);

  test('el reparto suma siempre 100, se toque lo que se toque', () {
    for (final kcal in [800, 1234, 2649, 9000]) {
      for (var which = 0; which < 3; which++) {
        for (var v = -5; v <= 120; v += 5) {
          final g = const NutritionGoals(protein: 147, carbs: 369, fat: 65).copyWith(kcal: kcal).withShare(which, v);
          expect(sum(g.shares), 100);
          expect(g.shares.every((s) => s >= 1), isTrue);
          expect(g.shares[which], v.clamp(1, 98));
          expect(g.kcal, kcal);
        }
      }
    }
  });

  test('los gramos salen del reparto y siguen a las calorías', () {
    final g = const NutritionGoals().withShares(const [30, 45, 25], kcal: 2600);
    expect((g.protein, g.carbs, g.fat), (195, 293, 72));
    final more = g.withShares(g.shares, kcal: 3000);
    expect(more.shares, [30, 45, 25]);
    expect(more.protein, 225);
  });

  test('cambiar los gramos a mano olvida el reparto guardado', () {
    final g = const NutritionGoals().withShares(const [30, 45, 25]);
    expect(g.copyWith(fiber: 40).split, [30, 45, 25]);
    expect(g.copyWith(protein: 10).split, isNull);
    expect(sum(g.copyWith(protein: 10).shares), 100);
  });

  test('el reparto se guarda, y uno roto no se lee', () {
    final g = const NutritionGoals().withShares(const [30, 45, 25]);
    expect(NutritionGoals.fromJson(g.toJson()).split, [30, 45, 25]);
    expect(NutritionGoals.fromJson({...g.toJson(), 'pc': [30, 45, 40]}).split, isNull);
    expect(NutritionGoals.fromJson({...g.toJson(), 'pc': 'x'}).split, isNull);
    expect(const NutritionGoals().toJson().containsKey('pc'), isFalse);
  });

  Future<BuildContext> host(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: Builder(builder: (c) {
        context = c;
        return const SizedBox.expand();
      })),
    ));
    return context;
  }

  testWidgets('el calendario lleva al día tocado y no deja ir más allá del límite', (tester) async {
    setAppLanguage('es');
    addTearDown(() => setAppLanguage('en'));
    addTearDown(() => fit.setNutritionDay(todayDate()));
    final today = todayDate();
    fit.setNutritionDay(today);
    final context = await host(tester);
    showNutritionCalendar(context);
    await tester.pumpAndSettle();
    await tester.drag(find.text('15'), const Offset(300, 0));
    await tester.fling(find.text('15').last, const Offset(200, 0), 1200);
    await tester.pumpAndSettle();
    final shown = find.text('15');
    expect(shown, findsOneWidget);
    await tester.tap(shown);
    await tester.pumpAndSettle();
    expect(fit.nutritionDay.day, 15);
    expect(fit.nutritionDay.isBefore(DateTime(today.year, today.month)), isTrue);
    expect(find.text('15'), findsNothing);
  });

  testWidgets('en porcentaje subir uno mueve los gramos y el resto', (tester) async {
    setAppLanguage('es');
    final old = fit.nutritionGoals;
    addTearDown(() {
      setAppLanguage('en');
      fit.setGoalsPercent(false);
      fit.nutritionGoals = old;
      fit.nutritionGoalsSet = false;
    });
    fit.setNutritionGoals(const NutritionGoals().withShares(const [30, 45, 25], kcal: 2600));
    final context = await host(tester);
    showGoalsSheet(context);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.goalsInPercent));
    await tester.pumpAndSettle();
    expect(fit.activeGoals.protein, 195);
    final row = find.ancestor(of: find.textContaining('195 g'), matching: find.byType(Row)).first;
    await tester.tap(find.descendant(of: row, matching: find.text('+')));
    await tester.pumpAndSettle();
    expect(fit.activeGoals.shares.first, 35);
    expect(sum(fit.activeGoals.shares), 100);
    expect(fit.activeGoals.protein, 228);
    expect(find.byType(StepperControl), findsWidgets);
  });
}
