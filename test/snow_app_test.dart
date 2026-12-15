import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/snow.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    seasonNow = () => DateTime(2026, 12, 12);
    final c = SnowLayerState.controller;
    c.flakes.clear();
    c.failures = 0;
  });

  tearDown(() => seasonNow = () => DateTime(2026, 6, 15));

  testWidgets('the snow keeps falling through a long day of use', (tester) async {
    setAppLanguage('es');
    final n = DateTime.now();
    for (var d = 1; d <= 6; d++) {
      fit.sessions.add(LoggedSession(DateTime(n.year, n.month, n.day - d, 12), 50 * 60, [
        LoggedExercise('x', 'x', 'chest', [LoggedSet(8, 60)]),
      ]));
    }
    fit.refreshAwards(silent: true);
    fit.pendingAwards.clear();
    fit.resetRoute('home');
    final c = SnowLayerState.controller;
    tester.view.devicePixelRatio = 2.625;
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(tester.view.reset);

    Future<void> run(double seconds) async {
      for (var i = 0; i < seconds * 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Future<void> falling(String where) async {
      await run(10);
      expect(c.failures, 0, reason: where);
      expect(c.flakes, isNotEmpty, reason: where);
      final low = c.flakes.where((f) => f.y > 200).length;
      expect(low, greaterThan(3), reason: '$where: flakes stuck at the top');
      final before = {for (final f in c.flakes) f: f.y};
      await run(0.5);
      final moved = before.entries.where((e) => c.flakes.contains(e.key) && e.key.y > e.value + 2).length;
      expect(moved, greaterThan(3), reason: '$where: snow frozen');
    }

    Future<void> calm(String where) async {
      await run(60);
      expect(c.failures, 0, reason: where);
      expect(c.flakes.where((f) => f.kind == 0), isEmpty, reason: '$where: snow should stop off the main tabs');
    }

    await tester.pumpWidget(const GymManeApp());
    await falling('home');
    expect(c.catchers, isNotEmpty);
    await run(90);
    await falling('home after the cards filled up');

    fit.goAbout();
    await calm('about');
    fit.popRoute();
    await falling('back from about');

    final id = fit.createRoutine('Push');
    fit.goRoutines();
    await run(2);
    fit.openRoutine(id);
    await calm('routine editor');
    fit.popRoute();
    fit.popRoute();
    await falling('back from the routine editor');

    for (final go in [fit.goExercises, fit.goProgress, fit.goSettings, fit.goHome]) {
      go();
      await falling('tab ${fit.route}');
    }

    fit.goExercises();
    await run(1);
    for (var k = 0; k < 6; k++) {
      await tester.dragFrom(const Offset(200, 600), const Offset(0, -500));
      await run(1);
    }
    for (var k = 0; k < 6; k++) {
      await tester.dragFrom(const Offset(200, 200), const Offset(0, 500));
      await run(1);
    }
    await falling('exercises after scrolling');

    fit.goHome();
    await run(1);
    for (final s in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await tester.pump(const Duration(minutes: 3));
    for (final s in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await falling('back into the app');

    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    nav.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: SizedBox())));
    await run(20);
    nav.pop();
    await falling('after a screen on top');

    tester.view.physicalSize = const Size(1080, 1250);
    await falling('split screen');
    tester.view.physicalSize = const Size(1080, 2400);
    await falling('back to full screen');

    fit.toggleFestive();
    await calm('festive off');
    fit.toggleFestive();
    await falling('festive back on');

    expect(c.failures, 0);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('with reduced motion the snow is already settled and still', (tester) async {
    setAppLanguage('es');
    fit.setCalmMotion(true);
    fit.resetRoute('home');
    final c = SnowLayerState.controller;
    tester.view.devicePixelRatio = 2.625;
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(tester.view.reset);

    Future<void> run(double seconds) async {
      for (var i = 0; i < seconds * 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    await tester.pumpWidget(const GymManeApp());
    await run(3);
    expect(c.still, isTrue);
    expect(c.flakes, isEmpty);
    expect(c.pile.where((h) => h > 2).length, greaterThan(20));
    final caps = [
      for (final k in c.catchers)
        if (k.catchRect case final r?) k.catchTop(r, r.center.dx) < r.top - 1
    ];
    expect(caps, isNotEmpty);
    expect(caps, everyElement(isTrue));

    await tester.dragFrom(Offset(200, c.bar!.top - 6), const Offset(120, 0));
    await run(2);
    expect(c.flakes, isEmpty);
    expect(c.pile.where((h) => h > 2).length, greaterThan(20));

    fit.setCalmMotion(false);
    await run(10);
    expect(c.still, isFalse);
    expect(c.flakes.where((f) => f.kind == 0), isNotEmpty);
    expect(c.failures, 0);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
