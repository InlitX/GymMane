import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'health_metrics.dart';
import 'host.dart';

class LibrePodsHrm {
  LibrePodsHrm._();

  static const _channel = MethodChannel('gymmane/librepods');

  static const retryAfter = Duration(seconds: 60);

  @visibleForTesting
  static bool Function() isSupported = () => onAndroid;

  @visibleForTesting
  static DateTime Function() now = DateTime.now;

  static bool _wanted = false;
  static bool _held = false;
  static bool _unsure = true;
  static bool _busy = false;
  static bool _dirty = false;
  static bool _force = false;
  static DateTime? _retryAt;
  static Future<bool>? _installed;
  static DateTime? _installedAt;
  static bool _observing = false;
  static bool _foreground = true;

  static void init() {
    if (_observing || !isSupported()) return;
    _observing = true;
    WidgetsBinding.instance.addObserver(_Lifecycle());
  }

  static Future<bool> installed() {
    if (!isSupported()) return Future.value(false);
    final at = _installedAt;
    if (_installed == null || at == null || now().difference(at) > const Duration(seconds: 5)) {
      _installedAt = now();
      _installed = _call('installed');
    }
    return _installed!;
  }

  static Future<void> sync(bool wanted, {bool force = false}) async {
    if (!isSupported()) return;
    _wanted = wanted;
    if (force) _force = true;
    if (_busy) {
      _dirty = true;
      return;
    }
    _busy = true;
    try {
      do {
        _dirty = false;
        await _apply();
      } while (_dirty);
      _updatePolling();
    } finally {
      _busy = false;
    }
  }

  static void _setForeground(bool v) {
    _foreground = v;
    _updatePolling();
  }

  static void _updatePolling() => LiveHeartRate.setActive(isSupported() && _wanted && _held && _foreground);

  static Future<void> _apply() async {
    final want = _wanted;
    final forced = _force;
    _force = false;
    if (want) {
      if (_held && !forced) return;
      final due = _retryAt;
      if (!forced && due != null && now().isBefore(due)) return;
      final ok = await _call('request');
      _held = ok;
      _retryAt = ok ? null : now().add(retryAfter);
      if (ok) _unsure = false;
    } else {
      _retryAt = null;
      if (!_held && !_unsure) return;
      if (await _call('release')) {
        _held = false;
        _unsure = false;
      }
    }
  }

  static Future<bool> _call(String method) async {
    try {
      return await _channel.invokeMethod<bool>(method) ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @visibleForTesting
  static void setForegroundForTest(bool v) => _setForeground(v);

  @visibleForTesting
  static void resetForTest() {
    _wanted = false;
    _held = false;
    _unsure = true;
    _busy = false;
    _dirty = false;
    _force = false;
    _retryAt = null;
    _installed = null;
    _installedAt = null;
    _foreground = true;
    isSupported = () => onAndroid;
    now = DateTime.now;
    LiveHeartRate.resetForTest();
  }
}

class _Lifecycle with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      LibrePodsHrm._setForeground(true);
      unawaited(LibrePodsHrm.sync(LibrePodsHrm._wanted, force: true));
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      LibrePodsHrm._setForeground(false);
    }
  }
}

class LiveHeartRate {
  LiveHeartRate._();

  static final ValueNotifier<int?> bpm = ValueNotifier<int?>(null);

  static const interval = Duration(seconds: 1);
  static const window = Duration(seconds: 20);
  static const maxAge = Duration(seconds: 15);

  @visibleForTesting
  static Future<List<List<double>>?> Function(String, DateTime, DateTime) reader = HealthMetrics.readKey;

  static Timer? _timer;
  static bool _reading = false;
  static int _generation = 0;

  static bool get isPolling => _timer != null;

  static void setActive(bool on) {
    if (on) {
      if (_timer != null) return;
      _timer = Timer.periodic(interval, (_) => unawaited(pollOnce()));
      unawaited(pollOnce());
    } else {
      _timer?.cancel();
      _timer = null;
      _generation++;
      bpm.value = null;
    }
  }

  @visibleForTesting
  static Future<void> pollOnce() async {
    if (_reading) return;
    _reading = true;
    final generation = _generation;
    try {
      final to = LibrePodsHrm.now();
      final rows = await reader('workoutHr', to.subtract(window), to);
      if (generation != _generation) return;
      List<double>? latest;
      for (final r in rows ?? const <List<double>>[]) {
        if (latest == null || r[0] > latest[0]) latest = r;
      }
      final fresh = latest != null && to.millisecondsSinceEpoch - latest[0] <= maxAge.inMilliseconds;
      bpm.value = fresh ? latest![1].round() : null;
    } finally {
      _reading = false;
    }
  }

  @visibleForTesting
  static void resetForTest() {
    _timer?.cancel();
    _timer = null;
    _reading = false;
    _generation++;
    bpm.value = null;
    reader = HealthMetrics.readKey;
  }
}
