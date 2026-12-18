import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gymmane/models/heart_summary.dart';

class HeartRate {
  HeartRate._(String name) : _channel = MethodChannel(name) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'bpm') feed((call.arguments as num).toInt());
      if (call.method == 'hrs') {
        for (final pair in (call.arguments as List).cast<List<Object?>>()) {
          feed((pair[1] as num).toInt(), at: (pair[0] as num).toInt());
        }
      }
      if (call.method == 'kcal' && _owner != null) _kcal = (call.arguments as num).toDouble();
      if (call.method == 'lost') bpm.value = null;
    });
  }

  static final HeartRate instance = HeartRate._('gymmane/heart');
  static final HeartRate strap = HeartRate._('gymmane/strap');
  static final HeartRate peer = HeartRate._('gymmane/peer_heart');

  final MethodChannel _channel;

  final ValueNotifier<int?> bpm = ValueNotifier(null);
  final List<HeartSample> _samples = [];
  double? _kcal;
  Object? _owner;
  bool _running = false;
  bool _asking = false;
  Object? _deniedFor;
  String? _kind;

  void Function(HeartSample sample)? onSample;

  double? get kcal => _kcal;

  bool ownedBy(Object? owner) => owner != null && owner == _owner;

  void own(Object? owner) {
    if (owner == _owner) return;
    if (owner != null) {
      _samples.clear();
      _kcal = null;
      _kind = null;
    }
    _owner = owner;
  }

  /// Switches the watch's Health Services exercise to [kind]
  /// (see CARDIO_STEPS.md). Only sent when the kind changed.
  Future<void> activity(String kind) async {
    if (kind == _kind) return;
    _kind = kind;
    try {
      await _channel.invokeMethod<bool>('activity', kind);
    } catch (e) {
      debugPrint('HeartRate activity no disponible: $e');
    }
  }

  void setKcal(double value) {
    if (_owner != null) _kcal = value;
  }

  @visibleForTesting
  void add(int value, {int? at}) => feed(value, at: at);

  /// A reading measured at [at] (epoch ms), or now. Readings outside
  /// 30–240 bpm are ignored.
  void feed(int value, {int? at}) {
    if (value < 30 || value > 240) return;
    bpm.value = value;
    if (_owner != null) {
      final sample = HeartSample(at ?? DateTime.now().millisecondsSinceEpoch, value);
      _samples.add(sample);
      onSample?.call(sample);
    }
  }

  ({int avg, int max})? get stats {
    if (_samples.length < 3) return null;
    final sum = _samples.fold<int>(0, (a, b) => a + b.bpm);
    return (avg: (sum / _samples.length).round(), max: _samples.fold<int>(0, (a, b) => a > b.bpm ? a : b.bpm));
  }

  HeartSummary? get summary {
    final s = stats;
    if (s == null) return null;
    return HeartSummary(avg: s.avg, max: s.max, samples: List.unmodifiable(_samples), watchKcal: _kcal);
  }

  @visibleForTesting
  void reset() {
    _samples.clear();
    _kcal = null;
    _owner = null;
    _running = false;
    _asking = false;
    _deniedFor = null;
    _kind = null;
    bpm.value = null;
  }

  Future<void> sync(
      {required Object? owner, required bool live, required bool allowed, Object? args, VoidCallback? onDenied}) async {
    if (owner != _owner) {
      if (owner != null) {
        _samples.clear();
        _kcal = null;
        _kind = null;
      }
      _owner = owner;
    }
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
          onDenied?.call();
          return;
        }
      }
      if (owner != _owner || _running) return;
      _running = await _channel.invokeMethod<bool>('start', args) == true;
    } catch (e) {
      _asking = false;
      debugPrint('HeartRate no disponible: $e');
    }
  }

  Future<void> _stop() async {
    bpm.value = null;
    _kind = null;
    if (!_running) return;
    _running = false;
    try {
      await _channel.invokeMethod<void>('stop');
    } catch (e) {
      debugPrint('HeartRate no disponible: $e');
    }
  }
}

class HeartStrap {
  HeartStrap._();

  static const _channel = MethodChannel('gymmane/strap');
  static bool _can = false;

  static bool get available => _can;

  static Future<void> init() async {
    try {
      _can = await _channel.invokeMethod<bool>('canPair') == true;
    } catch (_) {
      _can = false;
    }
  }

  static Future<({String id, String name})?> pair() async {
    try {
      if (await _channel.invokeMethod<bool>('permission') != true) return null;
      final r = await _channel.invokeMapMethod<String, dynamic>('pair');
      final id = r?['id'] as String?;
      if (id == null || id.isEmpty) return null;
      return (id: id, name: (r?['name'] as String?) ?? '');
    } catch (e) {
      debugPrint('HeartStrap no disponible: $e');
      return null;
    }
  }

  static Future<void> forget(String id) async {
    try {
      await _channel.invokeMethod<void>('forget', id);
    } catch (e) {
      debugPrint('HeartStrap no disponible: $e');
    }
  }
}
