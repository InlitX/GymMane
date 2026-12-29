import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/period.dart';
import 'package:gymmane/models/workout.dart';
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
    expect(tester.getRect(saveButton).bottom, lessThanOrEqualTo(tester.view.physicalSize.height));

    await tester.tap(find.byKey(const ValueKey('period-more-details')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('period-clots-choice-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-mucus-choice-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('period-product-choice-0')), findsOneWidget);

    final flowChoice = find.byKey(const ValueKey('period-flow-choice-3'));
    await tester.tap(flowChoice);
    await tester.tap(find.byKey(const ValueKey('period-clots-choice-2')));
    await tester.drag(find.byKey(const ValueKey('period-pain-ruler')), const Offset(-75, 0));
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
    expect(restored.localPeriodDayLog(DateTime.now())?.toJson(), saved?.toJson());
  });

  testWidgets('day-level ratings save independently of workout ratings', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    final session = LoggedSession(DateTime.now(), 0, [], sleep: 1, energy: 5);
    fit.sessions.add(session);
    fit.setPeriodTrackingEnabled(true);
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byKey(const ValueKey('period-open-day-log')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('${t.checkInSleep} ${t.checkInLevel4}'));
    await tester.tap(find.bySemanticsLabel('${t.checkInEnergy} ${t.checkInLevel2}'));
    await tester.tap(find.byKey(const ValueKey('period-save-day')));
    await tester.pump(const Duration(milliseconds: 500));

    var saved = fit.localPeriodDayLog(DateTime.now());
    expect(saved?.sleep, 4);
    expect(saved?.energy, 2);
    expect(session.sleep, 1);
    expect(session.energy, 5);
    final restored = FitState()..loadPeriod(fit.periodJson());
    expect(restored.localPeriodDayLog(DateTime.now())?.sleep, 4);
    expect(restored.localPeriodDayLog(DateTime.now())?.energy, 2);

    await tester.tap(find.byKey(const ValueKey('period-open-day-log')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('${t.checkInSleep} ${t.checkInLevel4}'));
    await tester.tap(find.byKey(const ValueKey('period-save-day')));
    await tester.pump(const Duration(milliseconds: 500));
    saved = fit.localPeriodDayLog(DateTime.now());
    expect(saved?.sleep, isNull);
    expect(saved?.energy, 2);
    expect(session.sleep, 1);
    expect(session.energy, 5);
  });

  testWidgets('product editor logs measurements and an explicit stop', (tester) async {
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
    await tester.tap(find.byKey(const ValueKey('period-open-day-log')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-more-details')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-product-choice-3')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-product-profile-add')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('period-product-profile-name')), 'Everyday cup');
    await tester.enterText(find.byKey(const ValueKey('period-product-profile-capacity')), '30');
    await tester.tap(find.byKey(const ValueKey('period-product-profile-save')));
    await tester.pumpAndSettle();

    for (final (actionKey, volume) in [
      (const ValueKey('period-product-check'), '10'),
      (const ValueKey('period-product-change'), '20'),
    ]) {
      await tester.ensureVisible(find.byKey(actionKey));
      await tester.tap(find.byKey(actionKey));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('period-product-reading-volume')), volume);
      await tester.tap(find.byKey(const ValueKey('period-product-reading-save')));
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(find.byKey(const ValueKey('period-product-stop')));
    await tester.tap(find.byKey(const ValueKey('period-product-stop')));
    await tester.tap(find.byKey(const ValueKey('period-save-day')));
    await tester.pump(const Duration(milliseconds: 500));

    final log = fit.localPeriodDayLog(DateTime.now());
    expect(fit.periodProductProfiles.single.capacityMl, 30);
    expect(log?.productEvents, hasLength(3));
    expect(log!.productEvents.map((event) => event.action), [
      PeriodProductAction.checked,
      PeriodProductAction.changed,
      PeriodProductAction.stopped,
    ]);
    expect(log.productEvents.first.measuredMl, 10);
    expect(log.productEvents.first.profileName, 'Everyday cup');
    expect(log.productEvents[1].measuredMl, 20);
    expect(log.productEvents.last.fullnessPercent, isNull);
  });

  testWidgets('product timer card exposes opt-in fallback settings', (tester) async {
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

    expect(find.byKey(const ValueKey('period-product-timer-card')), findsOneWidget);
    expect(find.text(t.periodProductTimerNone), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('period-product-reminder-toggle')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-product-lead-picker')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.periodProductLeadMinutes(60)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-product-fallback-picker')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.periodProductFallbackHours(4)));
    await tester.pumpAndSettle();

    expect(fit.periodProductRemindersEnabled, isTrue);
    expect(fit.periodProductReminderLeadMinutes, 60);
    expect(fit.periodProductFallbackIntervalHours, 4);
    expect(fit.periodJson()['productFallbackIntervalHours'], 4);
  });

  testWidgets('saturation readings require explicit user input', (tester) async {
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
    await tester.tap(find.byKey(const ValueKey('period-open-day-log')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-more-details')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-product-choice-1')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('period-product-check')));
    await tester.tap(find.byKey(const ValueKey('period-product-check')));
    await tester.pumpAndSettle();

    final halfFullness = tester.widget<ChoiceChip>(find.byKey(const ValueKey('period-product-fullness-50')));
    expect(halfFullness.selected, isFalse);
    await tester.tap(find.byKey(const ValueKey('period-product-reading-save')));
    await tester.pumpAndSettle();
    expect(find.text(t.periodProductRequiredValue), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('period-product-reading-skip')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('period-save-day')));
    await tester.pump(const Duration(milliseconds: 500));

    expect(fit.localPeriodDayLog(DateTime.now())?.productEvents.single.fullnessPercent, isNull);
  });

  testWidgets('calendar distinguishes wellbeing and product detail markers', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setPeriodTrackingEnabled(true);
    final today = DateTime.now();
    fit.periodDayLogs.add(
      PeriodDayLog(
        id: 'today-with-markers',
        date: today,
        energy: 3,
        productEvents: [
          PeriodProductEvent(
            id: 'today-product-event',
            at: today,
            product: PeriodProduct.pad,
            action: PeriodProductAction.checked,
          ),
        ],
      ),
    );
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final dayKey =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    expect(find.byKey(ValueKey('period-wellbeing-marker-$dayKey')), findsOneWidget);
    expect(find.byKey(ValueKey('period-product-marker-$dayKey')), findsOneWidget);
    expect(find.text(t.periodLegendWellbeing), findsOneWidget);
    expect(find.text(t.periodLegendProduct), findsOneWidget);
    final cell = find.byKey(ValueKey('period-day-$dayKey'));
    final tooltip = find.ancestor(of: cell, matching: find.byType(Tooltip)).first;
    final message = tester.widget<Tooltip>(tooltip).message!;
    expect(message, contains(t.periodLegendWellbeing));
    expect(message, contains(t.periodLegendProduct));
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
      fit.addPeriodEntry(startDate: start, endDate: start.add(const Duration(days: 4)));
    }
    fit.resetRoute('period');

    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));

    final projected = fit.projectedPeriod!;
    final monthDifference =
        (projected.start.year - todayDate.year) * 12 + projected.start.month - todayDate.month;
    for (var month = 0; month < monthDifference; month++) {
      await tester.tap(find.byKey(const ValueKey('period-month-next')));
      await tester.pump();
    }
    final projectedKey =
        '${projected.start.year}-${projected.start.month.toString().padLeft(2, '0')}-${projected.start.day.toString().padLeft(2, '0')}';
    expect(find.byKey(ValueKey('period-predicted-marker-$projectedKey')), findsOneWidget);
    expect(find.text(t.periodLegendProjected), findsOneWidget);
    expect(find.textContaining(t.periodNextExpected), findsOneWidget);

    await tester.tap(find.text(t.periodShowPeriodForecast));
    await tester.pump(const Duration(milliseconds: 500));
    expect(fit.periodForecastEnabled, isFalse);
    expect(find.byKey(ValueKey('period-predicted-marker-$projectedKey')), findsNothing);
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
    expect(find.byKey(ValueKey('period-predicted-marker-$unprojectedKey')), findsNothing);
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
        energy: 2,
        sleep: 4,
        symptoms: const ['cramps', 'fatigue'],
        cervicalMucus: PeriodCervicalMucus.creamy,
        product: PeriodProduct.cup,
        productEvents: [
          PeriodProductEvent(
            id: 'event-1',
            at: DateTime(2025, 2, 2, 12),
            product: PeriodProduct.cup,
            action: PeriodProductAction.changed,
            measuredMl: 15,
            fullnessPercent: 50,
            profileId: 'cup-profile-1',
            profileName: 'Everyday cup',
            profileCapacityMl: 30,
          ),
        ],
        notes: 'Optional note',
      );

      expect(PeriodDayLog.fromJson(log.toJson()).toJson(), log.toJson());
    });

    test('loads legacy daily logs without optional wellbeing fields', () {
      final log = PeriodDayLog.fromJson({
        'id': 'legacy-day',
        'date': '2025-02-02',
        'flow': 'light',
        'pain': 2,
        'symptoms': ['cramps'],
      });

      expect(log.energy, isNull);
      expect(log.sleep, isNull);
    });

    test('loads legacy product events without readings or snapshots', () {
      final event = PeriodProductEvent.fromJson({
        'id': 'legacy-event',
        'at': '2025-02-02T12:00:00.000',
        'product': 'pad',
        'action': 'checked',
      });

      expect(event.fullnessPercent, isNull);
      expect(event.measuredMl, isNull);
      expect(event.profileId, isNull);
      expect(event.profileName, isNull);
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
    final entry = PeriodEntry(id: 'cycle-1', startDate: DateTime(2025, 2, 1), endDate: DateTime(2025, 2, 5));

    expect(state.periodTrackingEnabled, isFalse);
    state.loadPeriod({
      'on': false,
      'log': [entry.toJson()],
    });

    expect(state.periodTrackingEnabled, isFalse);
    expect(state.periodEntries.single.id, entry.id);
    expect(state.periodJson(), {
      'log': [entry.toJson()],
    });
  });

  test('product reminder settings load legacy defaults and round-trip', () {
    final legacy = FitState()..loadPeriod({'on': true});
    expect(legacy.periodProductRemindersEnabled, isFalse);
    expect(legacy.periodProductReminderLeadMinutes, 30);
    expect(legacy.periodProductReminderTargetPercent, 80);
    expect(legacy.periodProductFallbackIntervalHours, isNull);

    final configured = FitState()
      ..loadPeriod({
        'on': true,
        'productReminderOn': true,
        'productReminderLeadMinutes': 45,
        'productReminderTargetPercent': 90,
        'productFallbackIntervalHours': 4,
      });
    final saved = configured.periodJson();
    expect(saved['productReminderOn'], isTrue);
    expect(saved['productReminderLeadMinutes'], 45);
    expect(saved['productReminderTargetPercent'], 90);
    expect(saved['productFallbackIntervalHours'], 4);
  });

  test('product profile snapshots survive edits and profile removal', () {
    final state = FitState();
    const profile = PeriodProductProfile(
      id: 'cup-profile-1',
      product: PeriodProduct.cup,
      name: 'Everyday cup',
      capacityMl: 30,
    );
    state.savePeriodProductProfile(profile);
    state.savePeriodDayLog(
      PeriodDayLog(
        id: 'day-with-reading',
        date: DateTime(2025, 2, 2),
        product: PeriodProduct.cup,
        productEvents: [
          PeriodProductEvent(
            id: 'event-with-snapshot',
            at: DateTime(2025, 2, 2, 12),
            product: PeriodProduct.cup,
            action: PeriodProductAction.checked,
            measuredMl: 15,
            fullnessPercent: 50,
            profileId: profile.id,
            profileName: profile.name,
            profileCapacityMl: profile.capacityMl,
          ),
        ],
      ),
    );
    state.savePeriodProductProfile(
      const PeriodProductProfile(
        id: 'cup-profile-1',
        product: PeriodProduct.cup,
        name: 'Edited cup',
        capacityMl: 25,
      ),
    );
    state.removePeriodProductProfile(profile.id);

    final restored = FitState()..loadPeriod(state.periodJson());
    final event = restored.periodDayLogs.single.productEvents.single;
    expect(restored.periodProductProfiles, isEmpty);
    expect(event.profileId, profile.id);
    expect(event.profileName, 'Everyday cup');
    expect(event.profileCapacityMl, 30);
    expect(event.measuredMl, 15);
    expect(event.fullnessPercent, 50);
  });

  test('imports Health Connect periods idempotently and skips overlaps', () {
    final state = FitState();
    final start = DateTime(2025, 2, 1);
    final end = DateTime(2025, 2, 5);
    final record = HealthPeriodRecord(id: 'hc-1', start: start.toUtc(), end: end.toUtc());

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
      HealthPeriodDetailRecord(id: 'flow-1', date: DateTime.utc(2025, 2, 1), kind: 'flow', value: 'heavy'),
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
