import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.setUnits('kg');
  });

  testWidgets('a home-made ingredient stays in the dish, or in my foods too when asked', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    setAppLanguage('en');
    fit.onboarded = true;
    fit.resetRoute('home');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    Future<void> settle() async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    showDishEditor(tester.element(find.byType(Navigator).first));
    await settle();
    Future<void> create(String name, {required bool keep}) async {
      await tester.tap(find.text(t.prepAddIngredient).hitTestable());
      await settle();
      await tester.tap(find.text(t.ingredientNew));
      await settle();
      await tester.tap(find.text('100 g').hitTestable());
      await settle();
      final fields = find.byType(TextField).hitTestable();
      for (final (i, v) in [name, '120', '3', '9', '7', '80'].indexed) {
        await tester.enterText(fields.at(i), v);
      }
      if (keep) {
        await tester.tap(find.byType(TinySwitch).hitTestable());
        await settle();
      }
      await tester.tap(find.text(t.prepAddIngredient).hitTestable().last);
      await settle();
    }

    final before = fit.foods.length;
    await create('Sauce', keep: false);
    expect(fit.foods, hasLength(before));
    expect(find.text('80 g · 96 kcal'), findsOneWidget);
    await create('Dressing', keep: true);
    expect(fit.foods, hasLength(before + 1));
    expect(fit.foods.last.macros.kcal, 120);
    expect(find.text('80 g · 96 kcal'), findsNWidgets(2));
    await tester.tap(find.text('Sauce'));
    await settle();
    await tester.enterText(find.byType(TextField).hitTestable().last, '100');
    await tester.tap(find.text(titleCase(t.save)).hitTestable());
    await settle();
    expect(find.text('100 g · 120 kcal'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });
}
