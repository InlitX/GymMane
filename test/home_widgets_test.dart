import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/home_widget_views.dart';
import 'package:gymmane/widgets/nutrition_art.dart';

void main() {
  Future<void> draw(WidgetTester tester, Widget view) async {
    await tester.pumpWidget(Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: view),
    ));
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  for (final (name, gc) in [('dark', GymColors.dark), ('light', GymColors.light)]) {
    testWidgets('the four home widgets draw in $name without overflowing', (tester) async {
      await draw(tester, HeatmapWidgetView(gc: gc, levels: List.filled(182, 2), streak: 12));
      await draw(tester,
          StatsWidgetView(gc: gc, streak: 12, sessionsThisWeek: 3, goalPct: 75));
      await draw(
          tester,
          BodyWidgetView(
            gc: gc,
            days: 7,
            intensity: const {'chest': 1.0, 'back': 0.5, 'quads': 0.1},
          ));
      await draw(tester, TodayWidgetView(gc: gc, done: true, planned: true, streak: 12));
      await draw(tester, TodayWidgetView(gc: gc, done: false, planned: true, streak: 0));
      await draw(tester, TodayWidgetView(gc: gc, done: false, planned: false, streak: 0));
      await draw(tester, TodayWidgetView(gc: gc, done: false, planned: true, streak: 0, label: 'Push'));
      await draw(tester,
          TodayWidgetView(gc: gc, done: true, planned: true, streak: 4, label: 'Oberkörper Hypertrophie Schwerpunkt Brust'));
      await draw(tester, TodayWidgetView(gc: gc, done: false, planned: false, rest: true, streak: 0, label: 'Legs'));
      expect(find.text('Legs'), findsNothing);
    });
  }

  testWidgets('the iOS sizes draw without a frame and without overflowing', (tester) async {
    const gc = GymColors.dark;
    await draw(tester,
        HeatmapWidgetView(gc: gc, levels: List.filled(182, 3), streak: 40, framed: false));
    await draw(tester,
        const StatsWidgetView(gc: gc, streak: 120, sessionsThisWeek: 5, goalPct: 100, framed: false));
    await draw(
        tester,
        const BodyWidgetView(
          gc: gc,
          days: 7,
          intensity: {'chest': 1.0, 'back': 0.5, 'quads': 0.1},
          size: Size(320, 336),
          framed: false,
        ));
    await draw(
        tester,
        const TodayWidgetView(
            gc: gc, done: false, planned: true, streak: 3, size: Size(155, 155), framed: false));
  });

  testWidgets('the sets per muscle widget draws full, empty and with a long list', (tester) async {
    for (final gc in [GymColors.dark, GymColors.light]) {
      await draw(tester, MusclesWidgetView(gc: gc, rows: const []));
      await draw(
          tester,
          MusclesWidgetView(gc: gc, rows: [
            for (final (i, id) in ['chest', 'back', 'quads', 'shoulders', 'biceps', 'triceps', 'abdomen', 'obliques',
                'glutes', 'hamstrings', 'calves', 'forearm', 'trapezius', 'lowerback', 'chest'].indexed)
              (id: id, sets: 22.5 - i * 1.5, target: i.isEven ? 12.0 : 0.0),
          ]));
    }
  });

  testWidgets('the muscle map widget survives an empty history', (tester) async {
    await draw(tester,
        const BodyWidgetView(gc: GymColors.dark, days: 7, intensity: {}));
  });

  testWidgets('con fondo translúcido en Android la imagen no pinta una segunda tarjeta', (tester) async {
    final before = fit.widgetGlass;
    addTearDown(() => fit.widgetGlass = before);
    fit.widgetGlass = true;
    final gc = glassWidgetColors(GymColors.dark).copyWith(bgRaised: const Color(0x00000000));
    for (final view in <Widget>[
      WeekWidgetView(gc: gc, done: List.filled(7, false), goal: 4),
      HeatmapWidgetView(gc: gc, levels: List.filled(182, 2), streak: 3),
      StatsWidgetView(gc: gc, streak: 3, sessionsThisWeek: 2, goalPct: 50),
      TodayWidgetView(gc: gc, done: true, planned: true, streak: 3),
      BodyWidgetView(gc: gc, days: 7, intensity: const {'chest': 1.0}),
      VesselWidgetView(gc: gc, title: 'Water', icon: Icons.water_drop, tone: gc.water, goal: '/ 2.5 L', pill: '+ 250 ml'),
      KcalWidgetView(
          gc: gc, kcal: 900, goal: 2300, protein: 60, carbs: 90, fat: 30, goals: const (150, 260, 70), unit: 'kcal'),
    ]) {
      await draw(tester, view);
      final cards = tester
          .widgetList<Container>(find.byType(Container))
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .where((d) => d.borderRadius != null && d.color != null);
      expect(cards, isNotEmpty);
      expect(cards.first.color!.a, 0);
    }
  });

  testWidgets('the water bar Android paints lands exactly on its track', (tester) async {
    const size = VesselWidgetGeometry.size;
    await draw(tester, VesselWidgetView(
        gc: GymColors.dark, title: 'Water', icon: Icons.water_drop, tone: Colors.blue, goal: '/ 2.5 L', pill: '+ 250 ml'));
    final card = tester.getRect(find.byType(VesselWidgetView));
    final track = tester.getRect(find.byWidgetPredicate((w) =>
        w is DecoratedBox &&
        w.decoration is BoxDecoration &&
        (w.decoration as BoxDecoration).borderRadius == BorderRadius.circular(VesselWidgetGeometry.barHeight)));
    final geo = VesselWidgetGeometry.fractions();
    expect(geo[3] * size.width, closeTo(track.left - card.left, 0.01));
    expect(geo[7] * size.height, closeTo(track.top - card.top, 0.01));
  });

  testWidgets('the streak widget fits with the real font', (tester) async {
    final font = FontLoader('Nunito');
    for (final weight in ['Medium', 'Bold', 'ExtraBold']) {
      font.addFont(rootBundle.load('assets/fonts/Nunito-$weight.ttf'));
    }
    await tester.runAsync(font.load);
    await draw(tester, const StatsWidgetView(gc: GymColors.dark, streak: 128, sessionsThisWeek: 5, goalPct: 100));
  });
}
