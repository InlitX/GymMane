import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('period day details use direct optional choices', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byKey(const ValueKey('period-summary')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-month-previous')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-start')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-open-day-log')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-recent-entries')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-flow-choice-0')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('period-open-day-log')));
    await tester.pumpAndSettle();

    expect(find.byWidgetPredicate((widget) => widget is DropdownButton), findsNothing);
    expect(find.byType(FilterChip), findsNothing);
    expect(find.byKey(const ValueKey('period-flow-choice-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-pain-ruler')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-more-details')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-clots-choice-0')), findsNothing);
    final saveButton = find.byKey(const ValueKey('period-save-day'));
    expect(tester.getRect(saveButton).top, greaterThanOrEqualTo(0));
    expect(
      tester.getRect(saveButton).bottom,
      lessThanOrEqualTo(tester.view.physicalSize.height),
    );

    await tester.tap(find.byKey(const ValueKey('period-more-details')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-clots-choice-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-mucus-choice-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-product-choice-0')), findsOneWidget);

    final flowChoice = find.byKey(const ValueKey('period-flow-choice-3'));
    await tester.tap(flowChoice);
    await tester.tap(find.byKey(const ValueKey('period-clots-choice-2')));
    await tester.drag(
      find.byKey(const ValueKey('period-pain-ruler')),
      const Offset(-75, 0),
    );
    await tester.pumpAndSettle();
    final crampsChoice = find.byKey(const ValueKey('period-symptom-cramps'));
    await tester.tap(crampsChoice);
    await tester.tap(find.byKey(const ValueKey('period-mucus-choice-3')));
    await tester.tap(find.byKey(const ValueKey('period-product-choice-3')));
    await tester.tap(saveButton);
    await tester.pump(const Duration(milliseconds: 500));

    final saved = fit.localPeriodDayLog(DateTime.now());
    expect(saved?.flow, PeriodFlow.medium);
    expect(saved?.clotLevel, PeriodClotLevel.small);
    expect(saved?.painLevel, 5);
    expect(saved?.symptoms, ['cramps']);
    expect(saved?.cervicalMucus, PeriodCervicalMucus.creamy);
    expect(saved?.product, PeriodProduct.cup);
    expect(
      find.byKey(
        ValueKey(
          'period-recent-day-${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}',
        ),
      ),
      findsOneWidget,
    );

    final restored = FitState()..loadPeriod(fit.periodJson());
    expect(
      restored.localPeriodDayLog(DateTime.now())?.toJson(),
      saved?.toJson(),
    );
  });

  testWidgets('period dashboard keeps focused cycle actions available', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.byKey(const ValueKey('period-start')));
    await tester.pump(const Duration(milliseconds: 500));
    expect(fit.periodEntries, hasLength(1));
    expect(find.byKey(const ValueKey('period-end')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('period-end')));
    await tester.pump(const Duration(milliseconds: 500));
    expect(fit.periodEntries.single.endDate, isNotNull);
  });

  testWidgets('calendar marks and explains projected dates when enabled', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    fit.setPeriodForecastEnabled(true);
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    for (final daysAgo in [63, 35, 7]) {
      final start = todayDate.subtract(Duration(days: daysAgo));
      fit.addPeriodEntry(
        startDate: start,
        endDate: start.add(const Duration(days: 4)),
      );
    }
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final projected = fit.projectedPeriod!;
    final monthDifference =
        (projected.start.year - todayDate.year) * 12 +
        projected.start.month - todayDate.month;
    for (var month = 0; month < monthDifference; month++) {
      await tester.tap(find.byKey(const ValueKey('period-month-next')));
      await tester.pump();
    }
    final projectedKey =
        '${projected.start.year}-${projected.start.month.toString().padLeft(2, '0')}-${projected.start.day.toString().padLeft(2, '0')}';
    expect(
      find.byKey(ValueKey('period-predicted-marker-$projectedKey')),
      findsOneWidget,
    );
    expect(find.text(t.periodLegendProjected), findsOneWidget);
    expect(find.textContaining(t.periodNextExpected), findsOneWidget);

    await tester.tap(find.text(t.periodShowPeriodForecast));
    await tester.pump(const Duration(milliseconds: 500));
    expect(fit.periodForecastEnabled, isFalse);
    expect(
      find.byKey(ValueKey('period-predicted-marker-$projectedKey')),
      findsNothing,
    );
    expect(find.text(t.periodLegendProjected), findsNothing);
    expect(find.textContaining(t.periodNextExpected), findsNothing);
  });

  testWidgets('calendar leaves unprojected dates unmarked without enough history', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    fit.setPeriodForecastEnabled(true);
    fit.addPeriodEntry(startDate: DateTime.now().subtract(const Duration(days: 7)));
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final unprojected = DateTime.now().add(const Duration(days: 21));
    final unprojectedKey =
        '${unprojected.year}-${unprojected.month.toString().padLeft(2, '0')}-${unprojected.day.toString().padLeft(2, '0')}';
    expect(fit.projectedPeriod, isNull);
    expect(
      find.byKey(ValueKey('period-predicted-marker-$unprojectedKey')),
      findsNothing,
    );
    expect(find.text(t.periodLegendProjected), findsNothing);
  });

  group('period record serialization', () {
    test('keeps the existing compact cycle schema', () {
      final entry = PeriodEntry(
        id: 'cycle-1',
        startDate: DateTime(2025, 2, 1, 15),
        endDate: DateTime(2025, 2, 5, 10),
        cycleLength: 28,
        notes: 'Notes',
        symptoms: const ['cramps'],
      );

      final json = entry.toJson();
      expect(json, {
        'id': 'cycle-1',
        's': '2025-02-01',
        'e': '2025-02-05',
        'c': 28,
        'n': 'Notes',
        'sy': ['cramps'],
      });
      expect(PeriodEntry.fromJson(json).toJson(), json);
    });

    test('round trips detailed daily logs and product events', () {
      final log = PeriodDayLog(
        id: 'day-1',
        date: DateTime(2025, 2, 2, 9),
        flow: PeriodFlow.medium,
        clotLevel: PeriodClotLevel.small,
        painLevel: 3,
        symptoms: const ['cramps', 'fatigue'],
        cervicalMucus: PeriodCervicalMucus.creamy,
        product: PeriodProduct.cup,
        productEvents: [
          PeriodProductEvent(
            id: 'event-1',
            at: DateTime(2025, 2, 2, 12),
            product: PeriodProduct.cup,
            action: PeriodProductAction.changed,
          ),
        ],
        notes: 'Optional note',
      );

      expect(PeriodDayLog.fromJson(log.toJson()).toJson(), log.toJson());
    });
  });

  test('estimates cycle phases using the supplied cycle and period lengths', () {
    expect(phaseForDay(1), PeriodPhase.menstrual);
    expect(phaseForDay(7), PeriodPhase.follicular);
    expect(phaseForDay(14), PeriodPhase.ovulatory);
    expect(phaseForDay(20), PeriodPhase.luteal);
    expect(phaseForDay(6, periodLength: 6), PeriodPhase.menstrual);
  });

  test('keeps records while tracking is off and defaults to opt-in', () {
    final state = FitState();
    final entry = PeriodEntry(
      id: 'cycle-1',
      startDate: DateTime(2025, 2, 1),
      endDate: DateTime(2025, 2, 5),
    );

    expect(state.periodTrackingEnabled, isFalse);
    state.loadPeriod({
      'on': false,
      'log': [entry.toJson()],
    });

    expect(state.periodTrackingEnabled, isFalse);
    expect(state.periodEntries.single.id, entry.id);
    expect(state.periodJson(), {'log': [entry.toJson()]});
  });

  test('imports Health Connect periods idempotently and skips overlaps', () {
    final state = FitState();
    final start = DateTime(2025, 2, 1);
    final end = DateTime(2025, 2, 5);
    final record = HealthPeriodRecord(
      id: 'hc-1',
      start: start.toUtc(),
      end: end.toUtc(),
    );

    expect(state.importHealthConnectPeriods([record]), isTrue);
    expect(state.periodEntries, hasLength(1));
    expect(state.periodEntries.single.id, 'hc-period-hc-1');
    expect(state.periodEntries.single.startDate, start);
    expect(state.periodEntries.single.endDate, end.subtract(const Duration(days: 1)));
    expect(state.importHealthConnectPeriods([record]), isFalse);
    expect(
      state.importHealthConnectPeriods([
        HealthPeriodRecord(
          id: 'hc-overlap',
          start: DateTime(2025, 2, 3).toUtc(),
          end: DateTime(2025, 2, 7).toUtc(),
        ),
      ]),
      isFalse,
    );
    expect(state.periodEntries, hasLength(1));
  });

  test('imports Health Connect daily details idempotently', () {
    final state = FitState();
    final details = [
      HealthPeriodDetailRecord(
        id: 'flow-1',
        date: DateTime.utc(2025, 2, 1),
        kind: 'flow',
        value: 'heavy',
      ),
      HealthPeriodDetailRecord(
        id: 'mucus-1',
        date: DateTime.utc(2025, 2, 1),
        kind: 'cervicalMucus',
        value: 'watery',
      ),
    ];

    expect(state.importHealthConnectPeriodDetails(details), isTrue);
    expect(state.periodDayLogs, hasLength(2));
    expect(state.importHealthConnectPeriodDetails(details), isFalse);
    expect(state.periodDayLogs, hasLength(2));
  });
}