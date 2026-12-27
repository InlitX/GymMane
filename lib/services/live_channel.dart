import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'host.dart';

class LiveChannel {
  LiveChannel(String name) : _channel = MethodChannel(name);

  final MethodChannel _channel;
  bool _listening = false;
  String _lastKey = '';
  bool _busy = false;
  bool _dirty = false;
  bool _cleared = false;

  static Map<String, String> action(String id, String name) => {
        'id': id,
        'name': name,
        'label': switch (id) {
          'resume' => '▶  $name',
          'pause' => '❚❚  $name',
          'done' => '✓  $name',
          'skip' || 'next' => '$name  ›',
          _ => name,
        },
      };

  Future<bool> get supported async {
    if (onAndroid) return true;
    try {
      return await _channel.invokeMethod<bool>('supported') ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> listen(
    void Function(String id) onAction,
    void Function(Map<String, dynamic> pending) onPending,
  ) async {
    if (_listening) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'action') onAction(call.arguments as String? ?? '');
    });
    try {
      final pending = await _channel.invokeMapMethod<String, dynamic>('takePending');
      if (pending != null) onPending(pending);
    } catch (e) {
      debugPrint('LiveChannel.takePending falló: $e');
    }
  }

  Future<void> run(Future<void> Function() push) async {
    if (_busy) {
      _dirty = true;
      return;
    }
    _busy = true;
    try {
      do {
        _dirty = false;
        await push();
      } while (_dirty);
    } finally {
      _busy = false;
    }
  }

  bool changed(String key) {
    if (key == _lastKey) return false;
    _lastKey = key;
    return true;
  }

  bool forget() {
    final wasShown = _lastKey.isNotEmpty;
    _lastKey = '';
    return wasShown;
  }

  Future<void> update(Map<String, Object?> content) async {
    try {
      await _channel.invokeMethod<void>('update', content);
    } catch (e) {
      forget();
      debugPrint('LiveChannel no disponible: $e');
    }
  }

  Future<void> end([Future<void> Function()? clear]) async {
    final wasShown = forget();
    if (!wasShown && _cleared) return;
    try {
      await (clear ?? () => _channel.invokeMethod<void>('end'))();
      _cleared = true;
    } catch (e) {
      debugPrint('LiveChannel.end falló: $e');
    }
  }

  static List<({String id, DateTime? at})> taps(Map<String, dynamic> pending) {
    final ids = (pending['ids'] as List?)?.whereType<String>().toList() ?? const <String>[];
    final at = (pending['at'] as List?)?.whereType<num>().toList() ?? const <num>[];
    return [
      for (var i = 0; i < ids.length; i++)
        (id: ids[i], at: i < at.length ? DateTime.fromMillisecondsSinceEpoch(at[i].toInt()) : null),
    ];
  }
}
