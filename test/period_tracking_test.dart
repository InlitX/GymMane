import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/period_date_screen.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/screens/settings_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/period_workout_insights_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('en');
  });

  setUp(() => fit.loadPeriod(null));

  test('period tracking defaults off and legacy extras are ignored on load and export', () {
    expect(fit.periodTrackingEnabled, isFalse);
    fit.loadPeriod({
      'on': true,
      'log': [
        {
          'id': 'legacy-period',
          's': '2025-03-01',
          'e': '2025-03-05',
          'c': 28,
          'n': 'legacy note',
          'sy': ['cramps'],
        },
      ],
      'daily': [
        {'id': 'old-day-rating', 'date': '2025-03-02', 'energy': 1, 'sleep': 2},
      ],
      'productProfiles': [
        {'id': 'old-profile', 'product': 'pad', 'name': 'old'},
      ],
      'hcWrite': true,
      'showFertilityForecast': true,
    });

    expect(fit.periodEntries, hasLength(1));
    expect(fit.periodEntries.single.startDate, DateTime(2025, 3, 1));
    expect(fit.periodEntries.single.endDate, DateTime(2025, 3, 5));
    expect(fit.periodJson().keys, {'on', 'log'});
    expect(fit.periodJson()['log'], [
      {'id': 'legacy-period', 's': '2025-03-01', 'e': '2025-03-05'},
    ]);
  });

  test('new period strings fall back to English for existing locales', () {
    setAppLanguage('ar');
    addTearDown(() => setAppLanguage('en'));

    expect(t.periodInsightsTitle, 'Workouts on period dates');
    expect(
      t.periodHealthReadOnly,
      'Import dates only. GymMane will not write period data to Health Connect.',
    );
  });

  test('Health Connect date-span import is idempotent and keeps no daily details', () {
    final record = HealthPeriodRecord(id: 'record-1', start: DateTime(2025, 1, 2), end: DateTime(2025, 1, 5));

    expect(fit.importHealthConnectPeriods([record]), isTrue);
    expect(fit.importHealthConnectPeriods([record]), isFalse);
    expect(fit.periodEntries.single.id, 'hc-period-record-1');
    expect(fit.periodEntries.single.startDate, DateTime(2025, 1, 2));
    expect(fit.periodEntries.single.endDate, DateTime(2025, 1, 4));
    expect(fit.periodJson().containsKey('daily'), isFalse);
    expect(fit.periodJson().containsKey('productProfiles'), isFalse);
  });

  test('future period estimates default off and persist only after opt-in', () {
    expect(fit.periodForecastEnabled, isFalse);
    fit.setPeriodForecastEnabled(true);
    expect(fit.periodJson()['cycleForecastsOn'], isTrue);

    fit.loadPeriod(fit.periodJson());
    expect(fit.periodForecastEnabled, isTrue);
  });

  test('period-day training advice defaults on and persists its opt-out', () {
    expect(fit.periodAdviceEnabled, isTrue);

    fit.setPeriodAdviceEnabled(false);
    expect(fit.periodJson()['trainingAdviceOn'], isFalse);

    fit.loadPeriod(fit.periodJson());
    expect(fit.periodAdviceEnabled, isFalse);

    fit.setPeriodAdviceEnabled(true);
    expect(fit.periodJson().containsKey('trainingAdviceOn'), isFalse);
  });

  test('disabling period tracking clears an active Period Log route without deleting dates', () {
    fit.loadPeriod({
      'on': true,
      'log': [
        {'id': 'saved-period', 's': '2025-03-01', 'e': '2025-03-05'},
      ],
    });
    fit.resetRoute('period');

    fit.setPeriodTrackingEnabled(false);

    expect(fit.route, 'home');
    expect(fit.periodEntries, hasLength(1));
    expect(fit.periodTrackingEnabled, isFalse);
  });

  testWidgets('General settings exposes an independent period opt-in', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Widget settings(String section) => MaterialApp(
      theme: AppTheme.dark,
      home: AnimatedBuilder(
        animation: fit,
        builder: (context, _) => SettingsScreen(section: section, showGeneralShowcase: false),
      ),
    );

    await tester.pumpWidget(settings('home'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-tracking-setting')), findsNothing);
    expect(find.byKey(const ValueKey('period-log-setting-link')), findsNothing);

    await tester.pumpWidget(settings('general'));
    await tester.pumpAndSettle();

    expect(fit.periodTrackingEnabled, isFalse);
    expect(find.byKey(const ValueKey('period-log-setting-link')), findsNothing);
    final toggle = find.byKey(const ValueKey('period-tracking-setting'));
    await tester.ensureVisible(toggle);
    expect(tester.getTopLeft(toggle).dy, greaterThan(tester.getTopLeft(find.text(t.aiSetting)).dy));
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    expect(fit.periodTrackingEnabled, isTrue);
    expect(find.byKey(const ValueKey('period-log-setting-link')), findsOneWidget);

    await tester.pumpWidget(settings('home'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-tracking-setting')), findsNothing);
    expect(find.byKey(const ValueKey('period-log-setting-link')), findsNothing);
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('manual start and end record a date range and mark logged days', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    fit.setPeriodTrackingEnabled(true);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final start = find.byKey(const ValueKey('period-start'));
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(fit.periodEntries, hasLength(1));
    expect(find.byKey(const ValueKey('period-end')), findsOneWidget);

    final end = find.byKey(const ValueKey('period-end'));
    await tester.ensureVisible(end);
    await tester.tap(end);
    await tester.pumpAndSettle();
    final entry = fit.periodEntries.single;
    expect(entry.endDate, isNotNull);
    expect(entry.endDate, entry.startDate);
    expect(fit.isPeriodDay(entry.startDate), isTrue);
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('Period Log has an optional future estimate switch', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    fit.setPeriodTrackingEnabled(true);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final forecastSwitch = find.byKey(const ValueKey('period-forecast-setting'));
    expect(fit.periodForecastEnabled, isFalse);
    expect(forecastSwitch, findsOneWidget);
    await tester.ensureVisible(forecastSwitch);
    await tester.tap(forecastSwitch);
    await tester.pumpAndSettle();

    expect(fit.periodForecastEnabled, isTrue);
    expect(find.text(t.periodForecastNoHistory), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('Period Log has an independent Home training advice switch', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    fit.setPeriodTrackingEnabled(true);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: PeriodDateScreen()),
      ),
    );
    await tester.pumpAndSettle();

    final adviceSwitch = find.byKey(const ValueKey('period-advice-setting'));
    expect(fit.periodAdviceEnabled, isTrue);
    expect(adviceSwitch, findsOneWidget);
    await tester.ensureVisible(adviceSwitch);
    await tester.tap(adviceSwitch);
    await tester.pumpAndSettle();

    expect(fit.periodAdviceEnabled, isFalse);
    await tester.pump(const Duration(milliseconds: 500));
  });

  testWidgets('Progress period comparisons follow the main tracking opt-in', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    fit.loadPeriod(null);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: AnimatedBuilder(
          animation: fit,
          builder: (context, _) => Scaffold(body: ProgressScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(PeriodWorkoutInsightsCard), findsNothing);
    fit.setPeriodTrackingEnabled(true);
    await tester.pumpAndSettle();
    expect(find.byType(PeriodWorkoutInsightsCard), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
  });

  test('Health Connect setting remains off when read permission is unavailable', () async {
    final granted = await fit.setHcPeriodsRead(true);
    expect(HealthMetrics.supportsPeriodSync, isFalse);
    expect(granted, isFalse);
    expect(fit.hcPeriodsRead, isFalse);
  });
}
