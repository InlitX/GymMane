import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/session_screen.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/rolling_text.dart';

void main() {
  setUpAll(() async {
    final font = FontLoader('Nunito');
    for (final weight in ['Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
      font.addFont(rootBundle.load('assets/fonts/Nunito-$weight.ttf'));
    }
    await font.load();
  });

  Future<void> open(WidgetTester tester, double width, {double kg = 60, double scale = 1}) async {
    setAppLanguage('en');
    tester.view.physicalSize = Size(width * 3, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    fit.startCountdown = false;
    final id = fit.createRoutine('Numbers');
    fit.toggleRoutineExercise(id, fit.matchExerciseByName('Barbell Bench Press')!.id);
    fit.startRoutine(fit.routines.firstWhere((r) => r.id == id));
    for (final set in fit.session!.exercises.first.sets) {
      set
        ..reps = 10
        ..weight = kg;
    }
    await tester.pumpWidget(MediaQuery(
      data: MediaQueryData(size: Size(width, 800), textScaler: TextScaler.linear(scale)),
      child: MaterialApp(
        theme: AppTheme.dark,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: const Scaffold(body: SessionScreen()),
      ),
    ));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
  }

  void close() {
    fit.saveAndExit();
    fit.sessions.clear();
  }

  double shrink(WidgetTester tester, Finder number) {
    final box = tester.renderObject<RenderBox>(number);
    return tester.getSize(number).isEmpty ? 0 : tester.getRect(number).height / box.size.height;
  }

  Finder number(String value) =>
      find.byWidgetPredicate((w) => w is RollingText && w.text == value && (w.style.fontSize ?? 0) > 15);

  for (final width in [360.0, 412.0]) {
    testWidgets('#557 reps and weight read big at $width', (tester) async {
      await open(tester, width);
      for (final value in ['10', '60']) {
        expect(tester.widget<RollingText>(number(value).first).style.fontSize, 24);
        expect(24 * shrink(tester, number(value).first), greaterThan(19), reason: value);
      }
      close();
    });

    testWidgets('#557 a long weight never reads smaller than before at $width', (tester) async {
      await open(tester, width, kg: 102.5);
      final text = number('102.5').first;
      final read = tester.widget<RollingText>(text).style.fontSize! * shrink(tester, text);
      close();
      expect(read, greaterThan(width == 360 ? 14.5 : 18.5));
    });
  }

  testWidgets('#557 nothing overflows with large text', (tester) async {
    await open(tester, 360, kg: 102.5, scale: 1.3);
    close();
  });
}
