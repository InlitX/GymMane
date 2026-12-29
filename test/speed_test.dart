import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/heavy_seed.dart';

const _screens = [
  'home', 'progress', 'train', 'exercises', 'exercise-detail', 'routines', 'routine-edit', 'history', 'workout',
  'nutrition', 'recovery', 'awards', 'measures', 'notes', 'timeline', 'settings', 'preferences', 'session',
];

const _slowerAtMost = 2.2;
const _always = 12.0;

Future<Map<String, double>> _measure(WidgetTester tester, int days) async {
  seedHeavy(days);
  fit.resetRoute('home');
  await tester.pumpWidget(const GymManeApp());
  await tester.pump(const Duration(seconds: 1));
  final out = <String, double>{};
  for (final screen in _screens) {
    fit.resetRoute('about');
    await tester.pump(const Duration(seconds: 1));
    switch (screen) {
      case 'exercise-detail':
        fit.openExercise(fit.sessions.last.exercises.first.id);
      case 'routine-edit':
        fit.openRoutine(fit.routines.first.id);
      case 'workout':
        fit.openWorkout(fit.sessions.last);
      case 'session':
        fit.startRoutine(fit.routines.first);
        fit.endCountdown();
      default:
        fit.resetRoute(screen);
    }
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    var best = double.infinity;
    for (var i = 0; i < 9; i++) {
      final w = Stopwatch()..start();
      fit.addWater(1);
      await tester.pump(const Duration(milliseconds: 1));
      best = math.min(best, w.elapsedMicroseconds / 1000);
    }
    out[screen] = best;
    if (fit.session != null) fit.discardSession();
  }
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
    fit.language = 'es';
  });

  test('apuntar comida o agua no recalcula las estadísticas de los entrenos', () {
    seedHeavy(200);
    void look() {
      fit.recordsBySession();
      fit.sessionsByMonth;
      fit.personalRecords;
      fit.yearRecap(DateTime.now().year);
      fit.volumeThisYearKg;
    }

    look();
    final before = fit.statsBuilt;
    fit.addWater(200);
    look();
    expect(fit.statsBuilt, before, reason: 'usa _persistFood en Nutrición');
    fit.persistNow();
    look();
    expect(fit.statsBuilt, greaterThan(before));
  });

  test('las consultas que se repiten en cada pantalla no recorren todo', () {
    seedHeavy(730);
    final last = fit.sessions.last.exercises.first.id;
    fit.entriesOn(DateTime.now());
    final w = Stopwatch()..start();
    for (var i = 0; i < 20000; i++) {
      fit.exerciseById(last);
      fit.sessions[i % fit.sessions.length].dayKey;
      fit.sipsOn(DateTime(2026));
    }
    expect(w.elapsedMilliseconds, lessThan(1500));
  });

  testWidgets('con dos años de datos ninguna pantalla va mucho más lenta que recién instalada', (tester) async {
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('gymmane/open'), (_) async => null);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await _measure(tester, 14);
    final fresh = await _measure(tester, 14);
    final old = await _measure(tester, 730);
    final slow = [
      for (final s in _screens)
        if (old[s]! > fresh[s]! * _slowerAtMost + _always)
          '$s: ${fresh[s]!.toStringAsFixed(1)} ms -> ${old[s]!.toStringAsFixed(1)} ms',
    ];
    for (final s in _screens) {
      printOnFailure('${s.padRight(16)} ${fresh[s]!.toStringAsFixed(1)} -> ${old[s]!.toStringAsFixed(1)}');
    }
    expect(slow, isEmpty, reason: 'Mira doc-personal/diseno/rendimiento.md');
  });
}
