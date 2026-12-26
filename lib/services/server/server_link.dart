import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:sync/sync.dart';

import '../../state/fit_state.dart';
import 'transport.dart';
import 'transport_stub.dart' if (dart.library.js_interop) 'transport_web.dart' as net;

class ServerLink extends ChangeNotifier {
  ServerLink._();
  static final ServerLink instance = ServerLink._();

  bool available = false;
  bool online = true;
  int rev = 0;
  String? remoteText;
  DateTime? savedAt;

  @visibleForTesting
  Future<Reply> Function(String method, String path, {Uint8List? body, Map<String, String> headers}) send = net.send;

  String? _seen;
  bool _fromPhone = false;
  String? _pending;
  bool _sending = false;
  Timer? _poll;
  bool _started = false;

  void Function(String text, {required bool conflict, required bool fromPhone})? onRemote;

  bool get busy => _sending || _pending != null;

  static String? get person => kIsWeb ? net.personName : null;

  void signOut() => net.signOut();

  Future<void> connect() async {
    if (!kIsWeb || !net.transportAvailable) return;
    final r = await send('GET', 'api/state');
    if (r.status == 204 || (r.ok && (r.headers['content-type'] ?? '').contains('json'))) {
      available = true;
      rev = int.tryParse(r.headers['x-gymmane-rev'] ?? '') ?? 0;
      remoteText = r.status == 204 ? null : utf8.decode(r.bytes ?? Uint8List(0));
      _seen = remoteText;
    }
  }

  void start() {
    if (!available || _started) return;
    _started = true;
    _poll = Timer.periodic(const Duration(seconds: 20), (_) => check());
    net.onPageVisible(check);
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  void push(String text) {
    if (!available || (text == _seen && !busy)) return;
    _pending = text;
    if (!_sending) unawaited(_drain());
  }

  void _setOnline(bool v) {
    if (online == v) return;
    online = v;
    notifyListeners();
  }

  Future<void> _drain() async {
    _sending = true;
    var wait = 2;
    try {
      while (_pending != null) {
        final text = _pending!;
        _pending = null;
        final body = _merged(text);
        final r = await send('PUT', 'api/state',
            body: Uint8List.fromList(utf8.encode(body)),
            headers: {'content-type': 'application/json', 'x-gymmane-base-rev': '$rev'});
        if (r.ok) {
          _setOnline(true);
          wait = 2;
          try {
            rev = (jsonDecode(utf8.decode(r.bytes!))['rev'] as num).toInt();
          } catch (_) {}
          remoteText = body;
          _seen = text;
          savedAt = DateTime.now();
          continue;
        }
        if (r.status == 409) {
          _setOnline(true);
          if (await _fetch()) {
            _pending ??= text;
            continue;
          }
        }
        _setOnline(false);
        _pending ??= text;
        await Future<void>.delayed(Duration(seconds: wait));
        wait = wait >= 30 ? 30 : wait * 2;
      }
    } finally {
      _sending = false;
    }
    _deliver();
  }

  String _merged(String text) {
    final server = remoteText;
    if (server == null || server == _seen) return text;
    Map<String, dynamic> read(String? raw) =>
        raw == null || raw.isEmpty ? {} : jsonDecode(raw) as Map<String, dynamic>;
    try {
      return jsonEncode(mergeEdits(base: read(_seen), local: read(text), remote: read(server)));
    } catch (_) {
      return text;
    }
  }

  void _deliver() {
    final apply = onRemote;
    if (apply == null || remoteText == null || remoteText == _seen || busy || fit.isSessionActive) return;
    fit.persistNow();
    if (busy) return;
    final text = remoteText!;
    _seen = text;
    apply(text, conflict: false, fromPhone: _fromPhone);
  }

  Future<void> check() async {
    if (!available || busy) return;
    final r = await send('GET', 'api/rev');
    if (!r.ok) {
      _setOnline(false);
      return;
    }
    _setOnline(true);
    try {
      final remote = (jsonDecode(utf8.decode(r.bytes!))['rev'] as num).toInt();
      if (remote != rev && !busy) await _fetch();
    } catch (_) {}
    _deliver();
  }

  Future<bool> _fetch() async {
    final r = await send('GET', 'api/state');
    if (!r.ok || r.bytes == null) return false;
    rev = int.tryParse(r.headers['x-gymmane-rev'] ?? '') ?? rev;
    if (r.bytes!.isEmpty) return true;
    remoteText = utf8.decode(r.bytes!);
    _fromPhone = r.headers['x-gymmane-source'] == 'phone';
    return true;
  }

  Future<Map<String, dynamic>?> _json(String method, String path) async {
    final r = await send(method, path);
    if (!r.ok || r.bytes == null) return null;
    try {
      final v = jsonDecode(utf8.decode(r.bytes!));
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> info() => available ? _json('GET', 'api/info') : Future.value(null);

  Future<Map<String, dynamic>?> scanPhone() async {
    if (!available) return null;
    final r = await _json('POST', 'api/sync/scan');
    if (r?['imported'] == true) await check();
    return r;
  }

  Future<Map<String, dynamic>?> exportForPhone() => available ? _json('POST', 'api/sync/export') : Future.value(null);

  String mediaUrl(String name) => net.mediaUrl(name);

  Future<bool> putMedia(String name, Uint8List bytes) async {
    if (!available) return false;
    final r = await send('PUT', 'api/media/${Uri.encodeComponent(name)}',
        body: bytes, headers: {'content-type': 'application/octet-stream'});
    return r.ok;
  }

  Future<Uint8List?> getMedia(String name) async {
    if (!available) return null;
    final r = await send('GET', 'api/media/${Uri.encodeComponent(name)}');
    return r.ok ? r.bytes : null;
  }

  Future<Uint8List?> fetchBytes(String url) async {
    final r = await send('GET', url);
    return r.ok ? r.bytes : null;
  }

  Future<void> deleteMedia(String name) async {
    if (!available) return;
    await send('DELETE', 'api/media/${Uri.encodeComponent(name)}');
  }
}
