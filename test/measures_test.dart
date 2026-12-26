import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/screens/measures_screen.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/screens/pressure_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.setUnits('kg');
  });

  test('a reading is kept and read back with its unit', () {
    fit.addMeasure('waist', 82.5);
    expect(fit.latestMeasure('waist')!.value, closeTo(82.5, 0.001));
    expect(fit.measureLabel('waist', 82.5), '82.5 cm');
    expect(fit.measureUnit('bodyfat'), '%');
  });

  test('two readings the same day replace each other instead of piling up', () {
    fit.addMeasure('chest', 100);
    fit.addMeasure('chest', 101);
    expect(fit.measureHistory('chest'), hasLength(1));
    expect(fit.latestMeasure('chest')!.value, closeTo(101, 0.001));
  });

  test('the change compares the last two readings', () {
    fit.addMeasure('arm', 38, date: DateTime.now().subtract(const Duration(days: 30)));
    fit.addMeasure('arm', 39.5);
    expect(fit.measureChange('arm'), closeTo(1.5, 0.001));
    expect(fit.measureChange('calf'), isNull);
  });

  test('inches go in and come back out as inches, stored as cm', () {
    fit.setUnits('lb');
    fit.addMeasure('waist', 32);
    expect(fit.lengthUnit, 'in');
    expect(fit.latestMeasure('waist')!.value, closeTo(81.3, 0.05));
    expect(fit.measureValue('waist', fit.latestMeasure('waist')!.value), '32');

    fit.setUnits('kg');
    expect(fit.measureValue('waist', fit.latestMeasure('waist')!.value), '81.3');
  });

  test('body fat is a percentage and never gets converted', () {
    fit.setUnits('lb');
    fit.addMeasure('bodyfat', 14.2);
    expect(fit.latestMeasure('bodyfat')!.value, closeTo(14.2, 0.001));
    expect(fit.measureLabel('bodyfat', 14.2), '14.2 %');
  });

  test('junk readings are turned away', () {
    fit.addMeasure('waist', 0);
    fit.addMeasure('waist', -5);
    fit.addMeasure('nose', 10);
    expect(fit.measures, isEmpty);
  });

  test('readings survive a save and a reload', () {
    fit.addMeasure('thigh', 60);
    fit.addMeasure('bodyfat', 15);
    fit.persistNow();

    fit.measures.clear();
    fit.loadFromStore();

    expect(fit.trackedMeasures, ['thigh', 'bodyfat']);
    expect(fit.latestMeasure('thigh')!.value, closeTo(60, 0.001));
  });

  test('a reading can be dropped again', () {
    fit.addMeasure('neck', 40);
    fit.deleteMeasure(fit.latestMeasure('neck')!);
    expect(fit.hasMeasures, false);
  });

  test('reset takes the readings with it', () {
    fit.addMeasure('hips', 95);
    fit.resetAllData();
    expect(fit.measures, isEmpty);
  });

  test('a custom length follows the unit setting like the built-in ones', () {
    final id = fit.addCustomMeasure('Wrist');
    fit.addMeasure(id, 17);
    expect(fit.measureTitle(id), 'Wrist');
    expect(fit.measureLabel(id, 17), '17 cm');
    fit.setUnits('lb');
    expect(fit.measureUnit(id), 'in');
    expect(fit.latestMeasure(id)!.value, closeTo(17, 0.001));
  });

  test('a custom measure with its own unit is never converted', () {
    final id = fit.addCustomMeasure('Resting pulse', unit: 'bpm', length: false);
    fit.setUnits('lb');
    fit.addMeasure(id, 58);
    expect(fit.latestMeasure(id)!.value, 58);
    expect(fit.measureLabel(id, 58), '58 bpm');
    expect(fit.trackedMeasures, contains(id));
  });

  test('a blank name makes nothing and a deleted measure takes its values with it', () {
    expect(fit.addCustomMeasure('   '), isEmpty);
    expect(fit.customMeasures, isEmpty);
    final id = fit.addCustomMeasure('Wrist');
    fit.addMeasure(id, 17);
    fit.addMeasure('waist', 80);
    fit.deleteCustomMeasure(id);
    expect(fit.customMeasures, isEmpty);
    expect(fit.measures.map((m) => m.key), ['waist']);
  });

  test('custom measures and the reminder survive a reload', () {
    final id = fit.addCustomMeasure('Body water', unit: '%', length: false);
    fit.addMeasure(id, 55.5);
    fit.setMeasureEvery(14);
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.measureTitle(id), 'Body water');
    expect(fit.isFreeMeasure(id), isTrue);
    expect(fit.latestMeasure(id)!.value, closeTo(55.5, 0.001));
    expect(fit.measureEveryDays, 14);
  });

  test('the reminder counts from the last reading of any measure', () {
    expect(fit.nextMeasureDue, isNull);
    fit.setMeasureEvery(7);
    expect(fit.nextMeasureDue, isNull, reason: 'sin medidas no hay desde cuándo contar');
    fit.addMeasure('waist', 80, date: DateTime.now().subtract(const Duration(days: 3)));
    expect(fit.daysUntilMeasure, 4);
    fit.setMeasureEvery(0);
    expect(fit.nextMeasureDue, isNull);
  });
  test('a note and both sides are kept, and the average drives the trend (#410)', () {
    fit.toggleSidedMeasure('arm');
    expect(fit.isSidedMeasure('arm'), isTrue);
    expect(fit.canSide('waist'), isFalse);
    fit.addMeasure('arm', 0, left: 36, right: 37, note: 'morning, pumped');
    final m = fit.latestMeasure('arm')!;
    expect(m.left, 36);
    expect(m.right, 37);
    expect(m.value, closeTo(36.5, 0.001));
    expect(m.note, 'morning, pumped');
    expect(fit.measureEntryLabel(m), contains('36'));
    expect(fit.measureEntryLabel(m), contains('37'));
  });

  test('blood pressure keeps the whole reading, the pulse and several a day', () {
    final morning = DateTime.now().subtract(const Duration(hours: 3));
    fit.addPressure(128, 84, pulse: 66, note: 'after coffee', date: morning);
    fit.addPressure(118, 76);
    expect(fit.measureHistory('bp'), hasLength(2));
    final first = fit.measureHistory('bp').last;
    expect(fit.measureHeadline(first), '128/84');
    expect(fit.measureEntryLabel(first), contains('66'));
    expect(fit.measureUnit('bp'), 'mmHg');
    expect(fit.measureChange('bp'), isNull);
    fit.setUnits('lb');
    expect(fit.measureHeadline(fit.latestMeasure('bp')!), '118/76');
  });

  test('notes, sides and blood pressure survive a reload', () {
    fit.toggleSidedMeasure('thigh');
    fit.addMeasure('thigh', 0, left: 58, right: 57.5, note: 'n');
    fit.addPressure(120, 80, pulse: 70);
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.isSidedMeasure('thigh'), isTrue);
    final th = fit.latestMeasure('thigh')!;
    expect(th.right, 57.5);
    expect(th.note, 'n');
    final bp = fit.latestMeasure('bp')!;
    expect(bp.low, 80);
    expect(bp.pulse, 70);
  });

  test('blood pressure levels follow the AHA bands', () {
    expect(bpLevel(118, 76), BpLevel.normal);
    expect(bpLevel(124, 78), BpLevel.elevated);
    expect(bpLevel(118, 82), BpLevel.stage1);
    expect(bpLevel(134, 70), BpLevel.stage1);
    expect(bpLevel(142, 85), BpLevel.stage2);
    expect(bpLevel(120, 92), BpLevel.stage2);
    expect(bpLevel(185, 100), BpLevel.crisis);
  });

  test('the pressure page joins your readings and Health Connect in time order', () {
    final now = DateTime.now();
    fit.addPressure(128, 84, pulse: 66, note: 'after coffee', date: now.subtract(const Duration(days: 1)));
    fit.addPressure(118, 76, date: now);
    fit.healthByDay[HealthMetric.bloodPressure] = {
      HealthMetrics.dayKey(now.subtract(const Duration(days: 3))): [130, 85],
      HealthMetrics.dayKey(now.subtract(const Duration(days: 2))): [125],
    };
    final all = bpReadings();
    expect(all.map((r) => '${r.sys}/${r.dia}').toList(), ['130/85', '128/84', '118/76']);
    expect(all.first.synced, isTrue);
    expect(all[1].pulse, 66);
    expect(all[1].note, 'after coffee');
    expect(all.last.own, isNotNull);
    fit.healthByDay.clear();
  });

  testWidgets('the weight sheet shows the last 10 weigh-ins, body fat beside them and a way to see all', (tester) async {
    setAppLanguage('en');
    final now = DateTime.now();
    for (var d = 0; d < 14; d++) {
      fit.bodyweight.add(BodyweightEntry(now.subtract(Duration(days: d * 3)), 80 + d * 0.1));
    }
    fit.addMeasure('bodyfat', 18, date: now);
    await tester.binding.setSurfaceSize(const Size(700, 4000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: Builder(builder: (c) => TextButton(onPressed: () => showBodyweightSheet(c), child: const Text('open')))),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(BodyweightRow), findsNWidgets(10));
    expect(find.textContaining(t.measureName('bodyfat')), findsOneWidget);
    expect(find.text(sentenceCase(t.logBodyweight)), findsOneWidget);
    expect(find.text('${t.healthSeeAll} · 14'), findsOneWidget);
    await tester.ensureVisible(find.text('${t.healthSeeAll} · 14'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('${t.healthSeeAll} · 14'));
    await tester.pumpAndSettle();
    expect(find.byType(BodyweightRow), findsNWidgets(24));
    fit.bodyweight.clear();
    fit.measures.clear();
  });

  test('the change over a range goes from its first reading to its last', () {
    DateTime ago(int d) => DateTime.now().subtract(Duration(days: d));
    fit.addMeasure('waist', 90, date: ago(200));
    fit.addMeasure('waist', 84, date: ago(20));
    fit.addMeasure('waist', 83, date: ago(10));
    fit.addMeasure('waist', 82);
    expect(fit.measureChange('waist', days: 30), closeTo(-2, 0.001));
    expect(fit.measureChange('waist'), closeTo(-8, 0.001));
    expect(fit.measureSeries('waist', days: 30), hasLength(3));
  });

  testWidgets('the sheet moves in tenths and opens the whole history', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    setAppLanguage('en');
    fit.onboarded = true;
    for (var d = 1; d <= 9; d++) {
      fit.addMeasure('bodyfat', 14.6, date: DateTime.now().subtract(Duration(days: d * 5)));
    }
    fit.resetRoute('home');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    showMeasureSheet(tester.element(find.byType(Navigator).first), 'bodyfat');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(titleCase(t.seeAllCount(9))));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('14.6'), findsAtLeastNWidgets(9));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });
}
