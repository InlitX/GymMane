import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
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
    expect(fit.periodEntries.where((entry) => entry.endDate == null), hasLength(1));
    expect(fit.isPeriodDay(DateTime.now()), isTrue);
  });
}
