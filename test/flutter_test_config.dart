import 'dart:async';

import 'package:gymmane/state/fit_state.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  seasonNow = () => DateTime(2026, 6, 15);
  await testMain();
}
