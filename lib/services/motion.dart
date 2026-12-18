import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Steps and sensor distance during a workout. Spec: CARDIO_STEPS.md.
///
/// [instance] reads this device's step counter (channel `gymmane/motion`);
/// [peer] holds the watch's steps on the phone, fed by `PeerLink`.
class Motion {
  Motion._(String name, {required bool native}) : _channel = MethodChannel(name) {
    if (!native) return;
    _channel.setMethodCallHandler((call) async {
      if (!_running) return;
      if (call.method == 'counter') _onCounter((call.arguments as num).toInt());
      if (call.method == 'meters') feedMeters((call.arguments as num).toDouble());
    });
  }

  static final Motion instance = Motion._('gymmane/motion', native: true);
  static final Motion peer = Motion._('gymmane/peer_motion', native: false);

  static const _prefsKey = 'gm_motion';
  static const _saveEverySteps = 10;
  static const _saveEveryMs = 15000;

  final MethodChannel _channel;

  /// Steps taken in the current workout on this device (null = unknown).
  final ValueNotifier<int?> steps = ValueNotifier(null);

  /// Latest sensor distance in meters since the workout started (null = none).
  final ValueNotifier<double?> meters = ValueNotifier(null);

  Object? _owner;
  String? _lid;
  int? _base;
  bool _running = false;
  bool _asking = false;
  Object? _deniedFor;
  int _savedSteps = 0;
  int _savedAt = 0;

  bool ownedBy(Object? owner) => owner != null && owner == _owner;

  /// Starts or stops the step counter for [owner] (the live session).
  Future<void> sync({required Object? owner, required String? lid, required bool live, required bool allowed}) async {
    own(owner);
    _lid = lid;
    if (!live || !allowed) {
      await _stop();
      return;
    }
    if (_running || _asking || owner == _deniedFor) return;
    try {
      if (await _channel.invokeMethod<bool>('available') != true) return;
      if (await _channel.invokeMethod<bool>('granted') != true) {
        _asking = true;
        final ok = await _channel.invokeMethod<bool>('permission') == true;
        _asking = false;
        if (!ok) {
          _deniedFor = owner;
          return;
        }
      }
      if (owner != _owner || _running) return;
      await _restore();
      if (owner != _owner || _running) return;
      _running = true;
      final ok = await _channel.invokeMethod<bool>('start') == true;
      if (!ok) _running = false;
    } catch (e) {
      _asking = false;
      _running = false;
      debugPrint('Motion no disponible: $e');
    }
  }

  /// Takes the workout [owner]; a new owner starts from an unknown count.
  void own(Object? owner) {
    if (owner == _owner) return;
    if (owner != null) {
      steps.value = null;
      meters.value = null;
      _base = null;
      _savedSteps = 0;
      _savedAt = 0;
    }
    _owner = owner;
  }

  void feedSteps(int value) => steps.value = value;

  void feedMeters(double value) => meters.value = value;

  /// A raw `TYPE_STEP_COUNTER` value (steps since boot).
  void _onCounter(int counter) {
    final base = _base;
    if (base == null) {
      _base = counter;
      feedSteps(0);
    } else if (counter < base) {
      // The device rebooted: keep the steps already counted.
      _base = counter - (steps.value ?? 0);
      feedSteps(counter - _base!);
    } else {
      feedSteps(counter - base);
    }
    _save();
  }

  @visibleForTesting
  void counter(int value) => _onCounter(value);

  /// Loads the saved base when it belongs to the same workout.
  Future<void> _restore() async {
    final lid = _lid;
    if (lid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw == null) return;
      final j = jsonDecode(raw);
      if (j is! Map || j['lid'] != lid) return;
      final base = (j['base'] as num?)?.toInt();
      final saved = (j['steps'] as num?)?.toInt();
      if (base == null || saved == null) return;
      _base = base;
      steps.value = saved;
      _savedSteps = saved;
    } catch (e) {
      debugPrint('Motion no pudo leer: $e');
    }
  }

  void _save({bool force = false}) {
    final lid = _lid;
    final base = _base;
    final n = steps.value;
    if (lid == null || base == null || n == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (!force && n - _savedSteps < _saveEverySteps && now - _savedAt < _saveEveryMs) return;
    _savedSteps = n;
    _savedAt = now;
    _write(jsonEncode({'lid': lid, 'base': base, 'steps': n}));
  }

  Future<void> _write(String data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, data);
    } catch (e) {
      debugPrint('Motion no pudo guardar: $e');
    }
  }

  /// Stops the sensor; [steps] stays until a new owner starts.
  Future<void> _stop() async {
    if (!_running) return;
    _running = false;
    _save(force: true);
    try {
      await _channel.invokeMethod<void>('stop');
    } catch (e) {
      debugPrint('Motion no disponible: $e');
    }
  }

  @visibleForTesting
  void reset() {
    steps.value = null;
    meters.value = null;
    _owner = null;
    _lid = null;
    _base = null;
    _running = false;
    _asking = false;
    _deniedFor = null;
    _savedSteps = 0;
    _savedAt = 0;
  }
}
