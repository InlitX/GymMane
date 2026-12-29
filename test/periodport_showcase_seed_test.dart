import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/period_product_timer.dart';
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
    expect(fit.periodDayLogs, hasLength(91));
    expect(fit.periodProductProfiles, hasLength(2));
    expect(
      fit.periodDayLogs.fold<int>(0, (count, log) => count + log.productEvents.length),
      greaterThan(0),
    );
    expect(fit.periodProductRemindersEnabled, isTrue);
    expect(fit.periodProductTimer.state, PeriodProductTimerState.active);
    expect(fit.periodProductTimer.dueAt!.isAfter(DateTime.now()), isTrue);
  });
}
