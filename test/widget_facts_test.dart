import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/nutrition_widgets.dart';
import 'package:gymmane/services/widget_facts.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Map<String, dynamic> facts() => jsonDecode(jsonEncode(WidgetFacts.build())) as Map<String, dynamic>;

  setUp(() => setAppLanguage('es'));
  tearDown(() {
    setAppLanguage('en');
    fit.nutritionBeta = true;
    fit.routines.clear();
    fit.weeklyPlan.clear();
  });

  test('manda el historial entero y las palabras que dibuja el widget', () {
    final f = facts();
    expect(f['end'], WidgetFacts.stamp(todayDate()));
    expect((f['levels'] as String).length, WidgetFacts.history);
    expect((f['states'] as String).length, WidgetFacts.history);
    expect(f['names'], hasLength(7));
    expect(f['months'], hasLength(12));
    expect(f['counts'], hasLength(32));
    final words = f['words'] as Map;
    expect(words.values.every((w) => (w as String).isNotEmpty), isTrue);
    expect(words['start'], 'Empezar');
  });

  test('el entreno de hoy lleva sus ejercicios con sus series', () {
    final id = fit.createRoutine('Empuje');
    final routine = fit.routineById(id)!;
    routine.exerciseIds.addAll([
      for (final n in ['Barbell Bench Press', 'Barbell Bent Over Row']) fit.matchExerciseByName(n)!.id,
    ]);
    fit.weeklyPlan[todayDate().weekday] = id;
    final before = NutritionWidgets.signature();
    final day = (facts()['plan'] as Map)[WidgetFacts.stamp(todayDate())] as Map;
    expect(day['title'], 'Empuje');
    expect(day['done'], isFalse);
    expect(day['items'], hasLength(2));
    expect(((day['items'] as List).first as Map)['name'], isNotEmpty);
    routine.name = 'Torso';
    expect(NutritionWidgets.signature(), isNot(before));
  });

  test('con Nutrición apagada solo manda el aviso', () {
    fit.nutritionBeta = false;
    expect((facts()['food'] as Map).keys, ['off']);
  });

  test('cada tema manda sus diecinueve colores', () {
    for (final gc in [GymColors.light, GymColors.dark, GymColors.amoled]) {
      final tones = WidgetFacts.tones(gc).split(',');
      expect(tones, hasLength(19));
      expect(tones.every(RegExp(r'^#[0-9A-F]{8}$').hasMatch), isTrue);
    }
  });

  testWidgets('el cuerpo sale entero, con aire a los cuatro lados y centrado', (tester) async {
    final sex = fit.profile.sex;
    addTearDown(() => fit.profile.sex = sex);
    await tester.runAsync(() async {
      for (final body in ['male', 'female']) {
        fit.profile.sex = body;
        for (final front in [true, false]) {
          final png = await WidgetFacts.drawBody(GymColors.dark, const {'chest': 1}, front: front);
          final image = (await (await ui.instantiateImageCodec(Uint8List.fromList(png))).getNextFrame()).image;
          final data = (await image.toByteData())!;
          bool clear(int x, int y) => data.getUint8((y * image.width + x) * 4 + 3) < 8;
          for (var x = 0; x < image.width; x++) {
            expect(clear(x, 0) && clear(x, image.height - 1), isTrue, reason: '$body $front');
          }
          for (var y = 0; y < image.height; y++) {
            expect(clear(0, y) && clear(image.width - 1, y), isTrue, reason: '$body $front');
          }
          final head = [for (var x = 0; x < image.width; x++) if (!clear(x, 40)) x];
          expect(((head.first + head.last) / 2 - image.width / 2).abs(), lessThan(image.width * 0.04), reason: '$body $front');
        }
      }
    });
  });
}
