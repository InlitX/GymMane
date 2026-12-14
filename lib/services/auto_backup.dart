import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:sync/sync.dart';
import 'package:path_provider/path_provider.dart';

import '../state/fit_state.dart';
import 'backup_zip.dart';
import 'local_store.dart';

enum AutoBackupMode { off, workout, daily, weekly, sync }

class AutoBackup extends ChangeNotifier {
  AutoBackup._();
  static final AutoBackup instance = AutoBackup._();

  static const _channel = MethodChannel('gymmane/backup');
  static const _key = 'autoBackup';
  static const _ledgerKey = 'syncLedger';
  static const _settle = Duration(seconds: 15);
  static const _every = Duration(minutes: 2);
  static const prefix = syncPrefix;
  static const keepOptions = [1, 3, 5, 10, 20];

  bool get supported => !kIsWeb && Platform.isAndroid;

  AutoBackupMode mode = AutoBackupMode.off;
  String folderUri = '';
  String folderName = '';
  int keep = 5;
  DateTime? lastAt;
  int _lastCrc = 0;
  bool failed = false;
  bool running = false;
  int _seenSessions = -1;
  String device = '';
  final Map<String, int> _pulled = {};
  DateTime? pulledAt;
  int pulledCount = 0;
  bool pulling = false;
  Timer? _afterWorkout;
  SyncLedger ledger = SyncLedger();
  String _ledgerSaved = '';
  Timer? _soon;
  Timer? _ticker;
  bool _dirty = false;
  bool _busy = false;
  bool _again = false;
  bool _away = false;

  bool get hasFolder => folderUri.isNotEmpty;

  bool get keepsInSync => supported && hasFolder && mode == AutoBackupMode.sync;

  bool get _liveBusy {
    final live = fit.session;
    return (live != null && !live.complete && !fit.sessionPaused) || fit.recoveryLive != null;
  }

  void init() {
    _load();
    if (!supported) return;
    _seenSessions = fit.sessions.length;
    fit.addListener(_onFit);
    _dirty = true;
    unawaited(_checkFolder().then((_) async {
      if (!keepsInSync) {
        await pull();
        return;
      }
      _startTicker();
      await syncNow();
    }));
    Timer(const Duration(seconds: 8), () {
      if (!keepsInSync) onLeave();
    });
  }

  void _loadLedger() {
    final raw = Store.instance.note(_ledgerKey);
    if (raw == null || raw.isEmpty) return;
    try {
      ledger = SyncLedger.fromJson(jsonDecode(raw)) ?? SyncLedger();
      _ledgerSaved = raw;
    } catch (_) {
      ledger = SyncLedger();
    }
  }

  void _saveLedger() {
    final raw = jsonEncode(ledger.toJson());
    if (raw == _ledgerSaved) return;
    _ledgerSaved = raw;
    Store.instance.setNote(_ledgerKey, raw);
  }

  void forgetHistory() {
    ledger.forget();
    _saveLedger();
    _pulled.clear();
    _lastCrc = 0;
    _save();
    if (keepsInSync) unawaited(syncNow());
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = null;
    if (!keepsInSync || _away) return;
    _ticker = Timer.periodic(_every, (_) => unawaited(syncNow()));
  }

  void onBack() {
    _away = false;
    if (!keepsInSync) return;
    _startTicker();
    unawaited(syncNow());
  }

  Future<void> syncNow() async {
    if (!keepsInSync) return;
    if (_busy) {
      _again = true;
      return;
    }
    _busy = true;
    try {
      if (!_liveBusy) await pull();
      if (_dirty) {
        _dirty = false;
        if (!await run()) _dirty = true;
      }
    } catch (e) {
      debugPrint('Folder sync failed: $e');
    } finally {
      _busy = false;
      if (_again) {
        _again = false;
        unawaited(syncNow());
      }
    }
  }

  void _load() {
    _loadLedger();
    final raw = Store.instance.note(_key);
    try {
      final j = raw == null || raw.isEmpty ? const <String, dynamic>{} : jsonDecode(raw) as Map<String, dynamic>;
      mode = AutoBackupMode.values.asNameMap()[j['mode']] ?? AutoBackupMode.off;
      folderUri = j['uri'] as String? ?? '';
      folderName = j['name'] as String? ?? '';
      final k = (j['keep'] as num?)?.toInt() ?? 5;
      keep = keepOptions.contains(k) ? k : 5;
      final at = (j['at'] as num?)?.toInt();
      lastAt = at == null ? null : DateTime.fromMillisecondsSinceEpoch(at);
      _lastCrc = (j['crc'] as num?)?.toInt() ?? 0;
      failed = j['failed'] as bool? ?? false;
      device = j['device'] as String? ?? '';
      ((j['pulled'] as Map?) ?? const {}).forEach((k, v) {
        if (k is String && v is num) _pulled[k] = v.toInt();
      });
      final pa = (j['pulledAt'] as num?)?.toInt();
      pulledAt = pa == null ? null : DateTime.fromMillisecondsSinceEpoch(pa);
      pulledCount = (j['pulledCount'] as num?)?.toInt() ?? 0;
    } catch (_) {}
    if (device.isEmpty) {
      final r = math.Random.secure();
      device = String.fromCharCodes([for (var i = 0; i < 6; i++) 97 + r.nextInt(26)]);
      if (device == 'server') device = 'serves';
      _save();
    }
  }

  void _save() {
    Store.instance.setNote(
        _key,
        jsonEncode({
          'mode': mode.name,
          'uri': folderUri,
          'name': folderName,
          'keep': keep,
          if (lastAt != null) 'at': lastAt!.millisecondsSinceEpoch,
          'crc': _lastCrc,
          if (failed) 'failed': true,
          'device': device,
          'pulled': _pulled,
          if (pulledAt != null) 'pulledAt': pulledAt!.millisecondsSinceEpoch,
          'pulledCount': pulledCount,
        }));
    notifyListeners();
  }

  Future<void> _checkFolder() async {
    if (!hasFolder) return;
    try {
      final ok = await _channel.invokeMethod<bool>('check', {'uri': folderUri}) ?? false;
      if (!ok && !failed) {
        failed = true;
        _save();
      }
    } catch (_) {}
  }

  Future<bool> pickFolder() async {
    try {
      final picked = await _channel.invokeMapMethod<String, dynamic>('pick');
      if (picked == null) return false;
      folderUri = picked['uri'] as String? ?? '';
      folderName = picked['name'] as String? ?? '';
      failed = false;
      _lastCrc = 0;
      _save();
      _startTicker();
      if (keepsInSync) {
        _dirty = true;
        unawaited(syncNow());
      }
      return hasFolder;
    } catch (_) {
      return false;
    }
  }

  void setMode(AutoBackupMode m) {
    mode = m;
    _save();
    _startTicker();
    if (keepsInSync) {
      _dirty = true;
      unawaited(syncNow());
    }
  }

  void setKeep(int k) {
    if (!keepOptions.contains(k)) return;
    keep = k;
    _save();
  }

  void _onFit() {
    final count = fit.sessions.length;
    final grew = _seenSessions >= 0 && count > _seenSessions;
    _seenSessions = count;
    if (keepsInSync) {
      _dirty = true;
      _soon?.cancel();
      _soon = Timer(_settle, () => unawaited(syncNow()));
      return;
    }
    if (!grew || mode != AutoBackupMode.workout) return;
    _afterWorkout?.cancel();
    _afterWorkout = Timer(const Duration(seconds: 3), () => unawaited(run()));
  }

  bool get due {
    if (!hasFolder) return false;
    final last = lastAt;
    final now = DateTime.now();
    return switch (mode) {
      AutoBackupMode.off || AutoBackupMode.workout || AutoBackupMode.sync => false,
      AutoBackupMode.daily => last == null || DateTime(last.year, last.month, last.day) != DateTime(now.year, now.month, now.day),
      AutoBackupMode.weekly => last == null || now.difference(last) >= const Duration(days: 7),
    };
  }

  void onLeave() {
    if (keepsInSync) {
      _away = true;
      _ticker?.cancel();
      _ticker = null;
      _soon?.cancel();
      if (_dirty) unawaited(syncNow());
      return;
    }
    if (supported && due) unawaited(run());
  }

  Future<bool> run({bool force = false}) async {
    if (!supported || !hasFolder || running) return false;
    running = true;
    notifyListeners();
    var ok = false;
    try {
      ok = await _write(force);
    } catch (e) {
      debugPrint('AutoBackup failed: $e');
    }
    running = false;
    failed = !ok;
    _save();
    return ok;
  }

  Future<bool> _write(bool force) async {
    fit.persistNow();
    final state = localSyncState();
    final crc = getCrc32(utf8.encode(jsonEncode({
      for (final e in state.entries)
        if (!syncLocalOnly(e.key)) e.key: e.value,
    })));
    if (!force && crc == _lastCrc && lastAt != null) {
      lastAt = DateTime.now();
      return true;
    }
    ledger.observe(state, DateTime.now().millisecondsSinceEpoch);
    _saveLedger();
    final zip = await buildBackupZip(ledger: ledger.exportJson());
    if (!isValidBackupZip(zip)) return false;
    final now = DateTime.now();
    final name = syncName(device, now);
    final tmp = File('${(await getTemporaryDirectory()).path}/$name');
    await tmp.writeAsBytes(zip, flush: true);
    try {
      final saved = await _channel.invokeMethod<bool>('write', {
            'uri': folderUri,
            'path': tmp.path,
            'name': name,
            'prefix': '$prefix$device-',
            'keep': keep,
          }) ??
          false;
      if (!saved) return false;
    } finally {
      try {
        await tmp.delete();
      } catch (_) {}
    }
    lastAt = now;
    _lastCrc = crc;
    return true;
  }

  Future<int> pull() async {
    if (!supported || !hasFolder || pulling || _liveBusy) return 0;
    pulling = true;
    notifyListeners();
    var merged = 0;
    try {
      final names = await _channel.invokeListMethod<String>('list', {'uri': folderUri, 'prefix': prefix}) ?? const [];
      final newest = newestByDevice(names, self: device);
      for (final f in newest.values) {
        final seen = _pulled[f.device] ?? 0;
        if (f.at.millisecondsSinceEpoch <= seen) continue;
        final tmp = File('${(await getTemporaryDirectory()).path}/pull-${f.name}');
        try {
          final ok = await _channel.invokeMethod<bool>('read', {'uri': folderUri, 'name': f.name, 'path': tmp.path}) ?? false;
          if (!ok) continue;
          final last = lastAt;
          final result = await mergeBackupZip(await tmp.readAsBytes(),
              incomingNewer: last == null || f.at.isAfter(last), ledger: ledger);
          _saveLedger();
          if (result == null) continue;
          _pulled[f.device] = f.at.millisecondsSinceEpoch;
          if (result) merged++;
        } finally {
          try {
            await tmp.delete();
          } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('AutoBackup pull failed: $e');
    }
    pulling = false;
    if (merged > 0 || pulledAt == null) {
      pulledAt = DateTime.now();
      pulledCount = merged;
    }
    _save();
    return merged;
  }

}
