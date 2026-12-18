import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Steps and sensor distance during a workout. Spec: CARDIO_STEPS.md.
///
/// [instance] reads this device's step counter (channel `gymmane/motion`);
/// [peer] holds the watch's steps on the phone, fed by `PeerLink`.
class Motion {
  Motion._(String name) : _channel = MethodChannel(name) {
    // CONTRACT: handle 'counter' (int) and 'meters' (double) from native.
  }

  static final Motion instance = Motion._('gymmane/motion');
  static final Motion peer = Motion._('gymmane/peer_motion');

  // ignore: unused_field
  final MethodChannel _channel;

  /// Steps taken in the current workout on this device (null = unknown).
  final ValueNotifier<int?> steps = ValueNotifier(null);

  /// Latest sensor distance in meters since the workout started (null = none).
  final ValueNotifier<double?> meters = ValueNotifier(null);

  /// Starts or stops the step counter for [owner] (the live session).
  Future<void> sync({required Object? owner, required String? lid, required bool live, required bool allowed}) async {
    // CONTRACT: implemented by the state agent.
  }

  void own(Object? owner) {}

  void feedSteps(int value) => steps.value = value;

  void feedMeters(double value) => meters.value = value;

  @visibleForTesting
  void reset() {
    steps.value = null;
    meters.value = null;
  }
}
