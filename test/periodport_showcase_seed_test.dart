import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/period_workout_insights.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('showcase backup imports through the app state path', () async {
    SharedPreferences.setMockInitialValues({});
    fit.resetAllData();
    addTearDown(fit.resetAllData);

    final json = File('artifacts/period-port-showcase/gymmane-periodport-demo.json').readAsStringSync();

    expect(fit.importJson(json), isTrue);
    expect(fit.sessions, hasLength(39));
    expect(fit.periodEntries, hasLength(5));
    expect(fit.periodTrackingEnabled, isTrue);
    expect(fit.periodJson().keys.toSet(), {'on', 'log'});
    expect(fit.sessions.where((session) => session.energy != null), isNotEmpty);
    expect(fit.sessions.where((session) => session.sleep != null), isNotEmpty);

    final insights = PeriodWorkoutInsights.calculate(sessions: fit.sessions, isPeriodDay: fit.isPeriodDay);
    expect(insights.onLoggedPeriodDates.sessions, greaterThan(0));
    expect(insights.onOtherWorkoutDates.sessions, greaterThan(0));
  });
}
