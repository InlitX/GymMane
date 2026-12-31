import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/entrance.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.startCountdown = false;
    setAppLanguage('en');
  });

  Future<void> frames(WidgetTester tester, [int n = 14]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  Future<void> train(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    final id = fit.createRoutine('Push');
    fit.toggleRoutineExercise(id, 'EIeI8Vf');
    fit.resetRoute('home');
    await tester.pumpWidget(const GymManeApp());
    await frames(tester);
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
    await frames(tester);
  }

  Future<void> leave(WidgetTester tester) async {
    fit.saveAndExit();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  }

  testWidgets('a block that scrolls away does not play its entrance again', (tester) async {
    final scroll = ScrollController();
    addTearDown(scroll.dispose);
    await tester.pumpWidget(MaterialApp(
      home: RiseScope(
        id: 'test-again',
        once: false,
        child: ListView(controller: scroll, children: riseAll([
          for (var i = 0; i < 12; i++) SizedBox(height: 400, child: Text('row $i')),
        ])),
      ),
    ));
    double opacity() => tester
        .widgetList<FadeTransition>(find.ancestor(of: find.text('row 0'), matching: find.byType(FadeTransition)))
        .fold(1.0, (v, f) => v * f.opacity.value);
    expect(opacity(), lessThan(0.1));
    await frames(tester, 20);
    expect(opacity(), 1);
    scroll.jumpTo(3000);
    await tester.pump();
    expect(find.text('row 0', skipOffstage: false), findsNothing);
    scroll.jumpTo(0);
    await tester.pump();
    expect(opacity(), 1);
    await frames(tester, 20);
  });

  testWidgets('the bar of a workout left open pauses and goes on without opening it', (tester) async {
    await train(tester);
    fit.stepOutOfSession();
    await frames(tester);
    expect(fit.sessionPaused, isFalse);
    await tester.tap(find.byIcon(PhosphorIconsFill.pause));
    await frames(tester);
    expect(fit.sessionPaused, isTrue);
    expect(fit.route, 'home');
    expect(find.byIcon(PhosphorIconsFill.pause), findsNothing);
    expect(find.text(t.paused), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(t.resumeWorkout).last);
    await frames(tester);
    expect(fit.sessionPaused, isFalse);
    expect(fit.route, 'home');
    expect(find.byIcon(PhosphorIconsFill.pause), findsOneWidget);
    await leave(tester);
  });

  testWidgets('a new set opens its space and a warm-up closes it before going', (tester) async {
    await train(tester);
    double tall() => tester.getSize(find.byType(ReorderableListView).first).height;
    final before = tall();
    final sets = fit.session!.exercises.first.sets.length;
    fit.addSet(0);
    await tester.pump();
    expect(tall(), closeTo(before, 1));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tall(), greaterThan(before + 5));
    await frames(tester);
    final row = tall() / (sets + 1);
    expect(tall(), closeTo(before + row, 1));
    for (final st in fit.session!.exercises.first.sets) {
      st.weight = 80;
    }
    fit.addWarmupSets(0);
    await frames(tester);
    expect(fit.hasWarmup(0), isTrue);
    final warm = tall();
    await tester.ensureVisible(find.text(t.removeWarmup));
    await frames(tester);
    await tester.tap(find.text(t.removeWarmup));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(tall(), lessThan(warm));
    await frames(tester);
    expect(fit.hasWarmup(0), isFalse);
    expect(tall(), closeTo(before + row, 1));
    await leave(tester);
  });
}
