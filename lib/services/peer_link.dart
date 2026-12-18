import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/heart_summary.dart';
import '../state/fit_state.dart';
import 'heart_rate.dart';
import 'motion.dart';

class PeerLink with WidgetsBindingObserver {
  PeerLink._();

  static final PeerLink instance = PeerLink._();

  static const _channel = MethodChannel('gymmane/peer');
  static const _msgPath = '/gm/peer';
  static const _livePath = '/gm/live';
  static const _devKey = 'gm_peer_dev';
  static const _staleMs = 6 * 60 * 60 * 1000;
  static const _loggedWindowMs = 2 * 60 * 1000;
  static const _hrLostMs = 15000;

  final ValueNotifier<bool> connected = ValueNotifier(false);

  bool _ready = false;
  bool _watch = false;
  bool _applying = false;
  String _dev = '';
  int _rev = 0;
  final Map<String, int> _highest = {};
  final Set<String> _seen = {};
  final Set<String> _endedLids = {};

  String? _lastKey;
  String? _openLid;
  Timer? _debounce;

  String? _loggedLid;
  String? _loggedKey;
  int _loggedUntil = 0;

  final List<List<int>> _hrBuffer = [];
  int _hrAt = 0;
  int? _stepsSent;

  @visibleForTesting
  static bool shouldApply({required int rev, required String dev, required int lastRev, required String ownDev}) {
    if (rev > lastRev) return true;
    return rev == lastRev && dev.compareTo(ownDev) > 0;
  }

  @visibleForTesting
  static Map<String, dynamic> rebase(Map<String, dynamic> snap, int lagMs) {
    final out = Map<String, dynamic>.from(snap);
    if (out['paused'] == true) return out;
    final lag = (lagMs / 1000).round().clamp(0, 6 * 60 * 60);
    final elapsed = out['elapsed'];
    if (elapsed is num) out['elapsed'] = elapsed.toInt() + lag;
    final rest = out['restLeft'];
    if (rest is num) {
      final left = rest.toInt() - lag;
      out['restLeft'] = left > 0 ? left : null;
    }
    return out;
  }

  @visibleForTesting
  static String outboundKey(Map<String, dynamic> snap) {
    final copy = Map<String, dynamic>.from(snap)..remove('elapsed');
    return jsonEncode(copy);
  }

  @visibleForTesting
  static int feedHeart(HeartRate target, Map<String, dynamic> message) {
    var count = 0;
    final samples = message['s'];
    if (samples is List) {
      for (final pair in samples) {
        if (pair is List && pair.length >= 2) {
          target.feed((pair[1] as num).toInt(), at: (pair[0] as num).toInt());
          count++;
        }
      }
    }
    final kcal = message['kcal'];
    if (kcal is num) target.setKcal(kcal.toDouble());
    return count;
  }

  /// Feeds the watch's `steps` of an `hr` [message] to [target].
  @visibleForTesting
  static bool feedMotion(Motion target, Map<String, dynamic> message) {
    final steps = message['steps'];
    if (steps is! num) return false;
    target.feedSteps(steps.toInt());
    return true;
  }

  Future<void> init({required bool watch}) async {
    if (_ready) return;
    _watch = watch;
    try {
      if (await _channel.invokeMethod<bool>('available') != true) return;
    } catch (_) {
      return;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      var dev = prefs.getString(_devKey);
      if (dev == null || dev.isEmpty) {
        final rng = Random.secure();
        dev = List.generate(12, (_) => rng.nextInt(16).toRadixString(16)).join();
        await prefs.setString(_devKey, dev);
      }
      _dev = dev;
    } catch (_) {
      final rng = Random.secure();
      _dev = List.generate(12, (_) => rng.nextInt(16).toRadixString(16)).join();
    }
    _ready = true;
    _channel.setMethodCallHandler(_onCall);
    WidgetsBinding.instance.addObserver(this);
    fit.addListener(_onFit);

    if (_watch) {
      HeartRate.instance.onSample = _bufferSample;
      Timer.periodic(const Duration(seconds: 2), (_) => _flushHeart());
    } else {
      Timer.periodic(const Duration(seconds: 5), (_) => _checkHeartLost());
    }

    await _refreshPeers();
    await _readPending();
    await _readItems();
    _hello();
    _onFit();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_ready) return;
    unawaited(_resume());
  }

  Future<void> _resume() async {
    await _refreshPeers();
    _hello();
    await _readPending();
  }

  Future<void> _refreshPeers() async {
    try {
      final n = await _channel.invokeMethod<int>('peers');
      connected.value = (n ?? 0) > 0;
    } catch (_) {}
  }

  Future<void> _readPending() async {
    try {
      final list = await _channel.invokeMethod<List<Object?>>('pending');
      for (final entry in list ?? const <Object?>[]) {
        if (entry is Map) _raw(entry['data'] as String?, item: entry['path'] == _livePath);
      }
    } catch (_) {}
  }

  Future<void> _readItems() async {
    try {
      final list = await _channel.invokeMethod<List<Object?>>('items', {'path': _livePath});
      for (final data in list ?? const <Object?>[]) {
        if (data is String) _raw(data, item: true);
      }
    } catch (_) {}
  }

  Future<dynamic> _onCall(MethodCall call) async {
    final args = call.arguments;
    if (call.method == 'message' && args is Map) {
      _raw(args['data'] as String?, item: false);
    } else if (call.method == 'data' && args is Map) {
      _raw(args['data'] as String?, item: true);
    } else if (call.method == 'peers') {
      final was = connected.value;
      connected.value = ((args as num?) ?? 0) > 0;
      if (connected.value && !was) _hello();
    }
    return null;
  }

  int get _now => DateTime.now().millisecondsSinceEpoch;

  Map<String, dynamic> _base(String kind, String? lid, {bool bump = false}) {
    if (bump) _rev++;
    return {'v': 1, 'kind': kind, 'dev': _dev, 'rev': _rev, 'at': _now, if (lid != null) 'lid': lid};
  }

  void _post(String data) {
    unawaited(_invoke('send', {'path': _msgPath, 'data': data}));
  }

  void _store(String data) {
    unawaited(_invoke('put', {'path': _livePath, 'data': data}));
  }

  Future<void> _invoke(String method, Map<String, String> args) async {
    try {
      await _channel.invokeMethod<Object?>(method, args);
    } catch (_) {}
  }

  void _hello() {
    _post(jsonEncode(_base('hello', fit.session?.liveId)));
  }

  void _onFit() {
    if (!_ready) return;
    final s = fit.session;
    final lid = s?.liveId;
    final open = s != null && lid != null && !s.complete;
    final prev = _openLid;
    if (prev != null && (!open || prev != lid)) {
      final done = s != null && s.complete && s.liveId == prev;
      _openLid = null;
      _endedLids.add(prev);
      if (!_applying) _localEnd(prev, done);
    }
    if (open) _openLid = lid;
    _watchLogged();
    if (!open) {
      _lastKey = null;
      _debounce?.cancel();
      return;
    }
    final snap = fit.peerSnapshot();
    if (snap == null) return;
    final key = outboundKey(snap);
    if (_applying) {
      _lastKey = key;
      return;
    }
    if (key == _lastKey) return;
    _lastKey = key;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), _emitLive);
  }

  void _emitLive() {
    final snap = fit.peerSnapshot();
    if (snap == null) return;
    final lid = snap['lid'] as String?;
    final message = _base('live', lid, bump: true)..['snap'] = snap;
    if (lid != null) _highest[lid] = _rev;
    final data = jsonEncode(message);
    _post(data);
    _store(data);
  }

  void _localEnd(String lid, bool done) {
    final logged = done ? fit.filedSession?.toJson() : null;
    final message = _base('end', lid, bump: true);
    if (logged != null) message['logged'] = logged;
    final data = jsonEncode(message);
    _post(data);
    _store(data);
    if (done) {
      _loggedLid = lid;
      _loggedKey = jsonEncode(logged);
      _loggedUntil = _now + _loggedWindowMs;
    }
  }

  void _watchLogged() {
    if (_applying || _loggedLid == null || _now > _loggedUntil) return;
    final json = fit.filedSession?.toJson();
    if (json == null) return;
    final key = jsonEncode(json);
    if (key == _loggedKey) return;
    _loggedKey = key;
    final message = _base('logged', _loggedLid, bump: true)..['logged'] = json;
    _post(jsonEncode(message));
  }

  void _raw(String? data, {required bool item}) {
    if (data == null || data.isEmpty) return;
    try {
      final decoded = jsonDecode(data);
      if (decoded is Map) _handle(Map<String, dynamic>.from(decoded), item: item);
    } catch (e) {
      debugPrint('PeerLink mensaje invalido: $e');
    }
  }

  void _handle(Map<String, dynamic> m, {required bool item}) {
    final dev = m['dev'] as String?;
    if (dev == null || dev == _dev) return;
    final version = m['v'];
    if (version is num && version != 1) return;
    final rev = (m['rev'] as num?)?.toInt() ?? 0;
    final at = (m['at'] as num?)?.toInt() ?? 0;
    if (item && _now - at > _staleMs) return;
    if (rev > _rev) _rev = rev;
    final kind = m['kind'] as String?;
    final lid = m['lid'] as String?;
    if (kind == 'hr') {
      _onHeart(m);
    } else if (kind == 'hello') {
      if (fit.peerSnapshot() != null) _emitLive();
    } else if (kind == 'live' && lid != null) {
      _onLive(m, lid, rev, dev, at);
    } else if (kind == 'end' && lid != null) {
      _onEnd(m, lid);
    } else if (kind == 'logged') {
      final logged = m['logged'];
      if (logged is Map) _applyLogged(Map<String, dynamic>.from(logged));
    }
  }

  void _onLive(Map<String, dynamic> m, String lid, int rev, String dev, int at) {
    final snap = m['snap'];
    if (snap is! Map || _endedLids.contains(lid)) return;
    final id = '$dev:$rev';
    if (_seen.contains(id)) return;
    if (!shouldApply(rev: rev, dev: dev, lastRev: _highest[lid] ?? -1, ownDev: _dev)) return;
    _highest[lid] = rev;
    if (_seen.length > 500) _seen.clear();
    _seen.add(id);
    _applying = true;
    try {
      fit.applyPeerSnapshot(rebase(Map<String, dynamic>.from(snap), at > 0 ? _now - at : 0));
    } finally {
      _applying = false;
    }
    final now = fit.peerSnapshot();
    if (now != null) _lastKey = outboundKey(now);
    _onFit();
  }

  void _onEnd(Map<String, dynamic> m, String lid) {
    _endedLids.add(lid);
    _applying = true;
    try {
      fit.endPeerSession(lid);
      final logged = m['logged'];
      if (logged is Map) fit.upsertPeerLogged(Map<String, dynamic>.from(logged));
    } finally {
      _applying = false;
    }
    if (_openLid == lid) _openLid = null;
    _lastKey = null;
    _onFit();
  }

  void _applyLogged(Map<String, dynamic> logged) {
    _applying = true;
    try {
      fit.upsertPeerLogged(logged);
    } finally {
      _applying = false;
    }
  }

  void _bufferSample(HeartSample sample) {
    _hrBuffer.add([sample.at, sample.bpm]);
  }

  void _flushHeart() {
    final steps = Motion.instance.steps.value;
    final stepsChanged = steps != null && steps != _stepsSent;
    if (_hrBuffer.isEmpty && !stepsChanged) return;
    final lid = fit.session?.liveId;
    if (lid == null) {
      _hrBuffer.clear();
      return;
    }
    final message = _base('hr', lid)..['s'] = List<List<int>>.from(_hrBuffer);
    final kcal = HeartRate.instance.kcal;
    if (kcal != null) message['kcal'] = kcal;
    if (steps != null) {
      message['steps'] = steps;
      _stepsSent = steps;
    }
    _hrBuffer.clear();
    _post(jsonEncode(message));
  }

  void _onHeart(Map<String, dynamic> m) {
    if (_watch) return;
    final s = fit.session;
    final lid = m['lid'] as String?;
    if (s != null && s.liveId != null && lid != null && s.liveId != lid) return;
    if (s != null && !s.complete) {
      HeartRate.peer.own(s.liveKey);
      Motion.peer.own(s.liveKey);
    }
    if (feedHeart(HeartRate.peer, m) > 0) _hrAt = _now;
    if (s != null && Motion.peer.ownedBy(s.liveKey)) feedMotion(Motion.peer, m);
  }

  void _checkHeartLost() {
    if (_hrAt != 0 && _now - _hrAt > _hrLostMs) {
      _hrAt = 0;
      HeartRate.peer.bpm.value = null;
    }
  }
}
