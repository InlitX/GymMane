import 'dart:convert';

import 'detailed_muscles.dart';

const String syncPrefix = 'gymmane-auto-';

const Set<String> _localOnly = {
  'live',
  'liveStart',
  'liveElapsed',
  'livePaused',
  'recoveryLive',
  'alarmSound',
  'alarmSoundName',
  'notifSounds',
  'strapId',
  'strapName',
  'hz',
  'blur',
  'calm',
  'fine',
  'lowEndAsked',
  'textSize',
};

bool syncLocalOnly(String key) => _localOnly.contains(key);

const Set<String> _unionLists = {'checkins', 'awardsSeen', 'trkKnown'};

const Set<String> mediaGroups = {'noteMedia', 'shotMedia', 'momentMedia', 'foodMedia', 'passMedia'};

class SyncFile {
  const SyncFile(this.name, this.device, this.at);

  final String name;
  final String device;
  final DateTime at;

  static SyncFile? parse(String name) {
    if (!name.startsWith(syncPrefix) || !name.toLowerCase().endsWith('.zip')) return null;
    final body = name.substring(syncPrefix.length, name.length - 4);
    final dash = body.indexOf('-');
    if (dash <= 0) return null;
    final device = body.substring(0, dash);
    if (!RegExp(r'^[a-z]+$').hasMatch(device)) return null;
    final at = parseStamp(body.substring(dash + 1));
    if (at == null) return null;
    return SyncFile(name, device, at);
  }
}

String two(int n) => n.toString().padLeft(2, '0');

String stamp(DateTime d) {
  final u = d.toUtc();
  return '${u.year}-${two(u.month)}-${two(u.day)}-${two(u.hour)}${two(u.minute)}${two(u.second)}';
}

DateTime? parseStamp(String s) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})-(\d{2})(\d{2})(\d{2})$').firstMatch(s);
  if (m == null) return null;
  int g(int i) => int.parse(m.group(i)!);
  return DateTime.utc(g(1), g(2), g(3), g(4), g(5), g(6));
}

String syncName(String device, DateTime at) => '$syncPrefix$device-${stamp(at)}.zip';

Map<String, SyncFile> newestByDevice(Iterable<String> names, {required String self}) {
  final out = <String, SyncFile>{};
  for (final n in names) {
    final f = SyncFile.parse(n);
    if (f == null || f.device == self) continue;
    final best = out[f.device];
    if (best == null || f.at.isAfter(best.at)) out[f.device] = f;
  }
  return out;
}

Map<String, dynamic> mergeStates(Map<String, dynamic> local, Map<String, dynamic> incoming,
        {required bool incomingNewer}) =>
    mergeTracked(local, incoming, incomingNewer: incomingNewer).state;

bool sameState(Map<String, dynamic> a, Map<String, dynamic> b) => jsonEncode(_canon(a)) == jsonEncode(_canon(b));

Object? _canon(Object? n) {
  if (n is Map) {
    final keys = [for (final k in n.keys) '$k']..sort();
    return {for (final k in keys) k: _canon(n[k])};
  }
  if (n is List) return [for (final x in n) _canon(x)];
  return n;
}

const String syncLedgerEntry = 'sync.json';

const int _keepGoneMs = 400 * 24 * 60 * 60 * 1000;

class SyncLedger {
  SyncLedger({Map<String, int>? hashes, Map<String, int>? stamps, Map<String, int>? gone, this.crc = 0})
      : hashes = hashes ?? {},
        stamps = stamps ?? {},
        gone = gone ?? {};

  final Map<String, int> hashes;
  final Map<String, int> stamps;
  final Map<String, int> gone;
  int crc;

  bool get fresh => hashes.isEmpty;

  void forget() {
    hashes.clear();
    stamps.clear();
    gone.clear();
    crc = 0;
  }

  Map<String, dynamic> toJson() => {'v': 1, 'h': hashes, 's': stamps, 'g': gone, 'c': crc};

  Map<String, dynamic> exportJson() => {'v': 1, 's': stamps, 'g': gone};

  static SyncLedger? fromJson(Object? j) {
    if (j is! Map) return null;
    Map<String, int> ints(Object? m) {
      final out = <String, int>{};
      if (m is Map) {
        m.forEach((k, v) {
          if (k is String && v is num) out[k] = v.toInt();
        });
      }
      return out;
    }

    return SyncLedger(
        hashes: ints(j['h']), stamps: ints(j['s']), gone: ints(j['g']), crc: (j['c'] as num?)?.toInt() ?? 0);
  }

  void observe(Map<String, dynamic> state, int now) => observeRecords(syncRecords(state), now);

  void observeRecords(Map<String, int> records, int now) {
    if (hashes.isEmpty) {
      hashes.addAll(records);
      stamps.removeWhere((k, _) => !records.containsKey(k));
      gone.removeWhere((k, _) => records.containsKey(k));
      return;
    }
    for (final e in records.entries) {
      if (hashes[e.key] == e.value) continue;
      final before = stamps[e.key] ?? gone[e.key] ?? 0;
      stamps[e.key] = now > before ? now : before + 1;
      gone.remove(e.key);
    }
    for (final p in hashes.keys) {
      if (records.containsKey(p)) continue;
      final before = stamps.remove(p) ?? 0;
      gone[p] = now > before ? now : before + 1;
    }
    hashes
      ..clear()
      ..addAll(records);
    gone.removeWhere((_, at) => now - at > _keepGoneMs);
  }

  void adopt(SyncMerge merge, Map<String, int> records) {
    hashes
      ..clear()
      ..addAll(records);
    stamps
      ..clear()
      ..addAll({
        for (final p in records.keys)
          if ((merge.stamps[p] ?? 0) > 0) p: merge.stamps[p]!,
      });
    gone
      ..clear()
      ..addAll({
        for (final e in merge.gone.entries)
          if (!records.containsKey(e.key)) e.key: e.value,
      });
  }
}

class SyncMerge {
  SyncMerge(this.state, this.stamps, this.gone);

  final Map<String, dynamic> state;
  final Map<String, int> stamps;
  final Map<String, int> gone;
}

Map<String, int> syncRecords(Map<String, dynamic> state) {
  final out = <String, int>{};
  for (final e in state.entries) {
    if (_localOnly.contains(e.key) || mediaGroups.contains(e.key)) continue;
    _walk('.${e.key}', e.key, e.value, out);
  }
  return out;
}

const String _sep = '\u001f';

enum _ListKind { keyed, set, leaf }

_ListKind _kindOf(String key, List items) {
  if (items.isNotEmpty && items.every((x) => _keyOf(x) != null)) return _ListKind.keyed;
  if (items.every((x) => x is Map)) return _ListKind.set;
  if (_unionLists.contains(key) && items.every((x) => x is! Map && x is! List)) return _ListKind.set;
  return _ListKind.leaf;
}

String _setKey(Object? x) => jsonEncode(_canon(x));

void _walk(String path, String key, Object? node, Map<String, int> out) {
  if (node is Map) {
    for (final e in node.entries) {
      _walk('$path$_sep.${e.key}', '${e.key}', e.value, out);
    }
    return;
  }
  if (node is List) {
    switch (_kindOf(key, node)) {
      case _ListKind.keyed:
        for (final e in _byKey(node).entries) {
          out['$path$_sep#${e.key}'] = _hash(e.value);
        }
        return;
      case _ListKind.set:
        for (final x in node) {
          out['$path$_sep=${_setKey(x)}'] = 1;
        }
        return;
      case _ListKind.leaf:
        break;
    }
  }
  out[path] = _hash(node);
}

int _hash(Object? node) {
  final text = jsonEncode(node);
  var h = 0x811c9dc5;
  for (final c in text.codeUnits) {
    h ^= c;
    h = ((h & 0xffff) * 0x01000193 + ((((h >>> 16) * 0x01000193) & 0xffff) << 16)) & 0xffffffff;
  }
  return h + (text.length % 1048576) * 4294967296;
}

class _Out {
  const _Out(this.has, this.value);

  final bool has;
  final Object? value;
}

const _none = _Out(false, null);

SyncMerge mergeTracked(Map<String, dynamic> local, Map<String, dynamic> incoming,
    {required bool incomingNewer, SyncLedger? mine, SyncLedger? theirs}) {
  final m = _Merger(incomingNewer, mine, theirs);
  final out = <String, dynamic>{};
  for (final k in m.keys(local, incoming)) {
    if (_localOnly.contains(k)) {
      if (local.containsKey(k)) out[k] = local[k];
      continue;
    }
    if (mediaGroups.contains(k)) continue;
    if (k == detailedMusclesKey) {
      final l = normalizeDetailedMuscles(local[k]);
      final r = normalizeDetailedMuscles(incoming[k]);
      final merged = m.node('.$k', k, l.isNotEmpty, l, r.isNotEmpty, r);
      final detail = normalizeDetailedMuscles({
        if (merged.value case final Map map) ...map,
        'deletedLabels': [...?(l['deletedLabels'] as List?), ...?(r['deletedLabels'] as List?)],
      });
      if (detail.isNotEmpty) out[k] = detail;
      continue;
    }
    final r = m.node('.$k', k, local.containsKey(k), local[k], incoming.containsKey(k), incoming[k]);
    if (r.has) out[k] = r.value;
  }
  if (local['onboarded'] == true || incoming['onboarded'] == true) out['onboarded'] = true;
  final present = syncRecords(out);
  final gone = <String, int>{};
  for (final g in [mine?.gone, theirs?.gone]) {
    g?.forEach((p, at) {
      if (present.containsKey(p)) return;
      if (at > (gone[p] ?? -1)) gone[p] = at;
    });
  }
  m.stamps.removeWhere((p, _) => !present.containsKey(p));
  return SyncMerge(out, m.stamps, gone);
}

class _Merger {
  _Merger(this.incomingNewer, SyncLedger? mine, SyncLedger? theirs)
      : myStamps = mine?.stamps ?? const {},
        myGone = mine?.gone ?? const {},
        theirStamps = theirs?.stamps ?? const {},
        theirGone = theirs?.gone ?? const {};

  final bool incomingNewer;
  final Map<String, int> myStamps;
  final Map<String, int> myGone;
  final Map<String, int> theirStamps;
  final Map<String, int> theirGone;
  final Map<String, int> stamps = {};

  List<String> keys(Map l, Map r) {
    final first = incomingNewer ? r : l;
    final second = incomingNewer ? l : r;
    final seen = <String>{};
    return [
      for (final k in [...first.keys, ...second.keys])
        if (seen.add('$k')) '$k',
    ];
  }

  _Out node(String path, String key, bool hasL, Object? l, bool hasR, Object? r) {
    if (!hasL && !hasR) return _none;
    final lMap = hasL && l is Map;
    final rMap = hasR && r is Map;
    if ((lMap || rMap) && (lMap || !hasL) && (rMap || !hasR)) return _map(path, hasL, l, hasR, r);
    final lList = hasL && l is List;
    final rList = hasR && r is List;
    if ((lList || rList) && (lList || !hasL) && (rList || !hasR)) {
      final ll = lList ? l : const [];
      final rl = rList ? r : const [];
      final kind = _kindOf(key, [...ll, ...rl]);
      if (kind == _ListKind.keyed) return _keyed(path, ll, rl);
      if (kind == _ListKind.set) return _set(path, ll, rl);
    }
    return _leaf(path, hasL, l, hasR, r);
  }

  _Out _leaf(String path, bool hasL, Object? l, bool hasR, Object? r) {
    if (!hasL && !hasR) return _none;
    final sL = hasL ? (myStamps[path] ?? 0) : (myGone[path] ?? -1);
    final sR = hasR ? (theirStamps[path] ?? 0) : (theirGone[path] ?? -1);
    final bool takeR;
    if (sL != sR) {
      takeR = sR > sL;
    } else if (hasL != hasR) {
      takeR = hasR;
    } else if (sameValue(l, r)) {
      takeR = false;
    } else if (sL == 0) {
      takeR = incomingNewer ? r != null : l == null;
    } else {
      takeR = false;
    }
    final has = takeR ? hasR : hasL;
    if (!has) return _none;
    final s = takeR ? sR : sL;
    if (s > 0) stamps[path] = s;
    return _Out(true, takeR ? r : l);
  }

  _Out _map(String path, bool hasL, Object? l, bool hasR, Object? r) {
    final lm = l is Map ? l : const {};
    final rm = r is Map ? r : const {};
    final out = <String, dynamic>{};
    for (final k in keys(lm, rm)) {
      final child = node('$path$_sep.$k', k, lm.containsKey(k), lm[k], rm.containsKey(k), rm[k]);
      if (child.has) out[k] = child.value;
    }
    if (out.isEmpty) {
      final keep = (hasL && hasR) || (hasL && lm.isEmpty) || (hasR && rm.isEmpty);
      return keep ? _Out(true, out) : _none;
    }
    return _Out(true, out);
  }

  _Out _keyed(String path, List l, List r) {
    final lk = _byKey(l);
    final rk = _byKey(r);
    final all = keys(lk, rk);
    final seen = all.any(_isTwin) ? <String>{} : null;
    final out = <Object?>[];
    for (final k in all) {
      final res = _leaf('$path$_sep#$k', lk.containsKey(k), lk[k], rk.containsKey(k), rk[k]);
      if (res.has && (seen == null || seen.add(_setKey(res.value)))) out.add(res.value);
    }
    final first = out.isEmpty ? null : out.first;
    if (first is Map && first.containsKey('d') && !first.containsKey('id')) {
      out.sort((x, y) => '${(x as Map)['d']}'.compareTo('${(y as Map)['d']}'));
    }
    return _Out(true, out);
  }

  _Out _set(String path, List l, List r) {
    final lk = <String, Object?>{for (final x in l) _setKey(x): x};
    final rk = <String, Object?>{for (final x in r) _setKey(x): x};
    final out = <Object?>[];
    for (final k in keys(lk, rk)) {
      final res = _leaf('$path$_sep=$k', lk.containsKey(k), lk[k], rk.containsKey(k), rk[k]);
      if (res.has) out.add(res.value);
    }
    return _Out(true, out);
  }
}

Map<String, dynamic> mergeEdits(
    {required Map<String, dynamic> base, required Map<String, dynamic> local, required Map<String, dynamic> remote}) {
  final before = syncRecords(base);
  final mine = SyncLedger(hashes: {...before})..observe(local, 2);
  final theirs = SyncLedger(hashes: {...before})..observe(remote, 1);
  return mergeTracked(local, remote, incomingNewer: false, mine: mine, theirs: theirs).state;
}

const String _twin = '\u001e';

bool _isTwin(String key) => key.contains(_twin);

Map<String, Object?> _byKey(List items) {
  final groups = <String, List<Object?>>{};
  for (final x in items) {
    (groups[_keyOf(x)!] ??= []).add(x);
  }
  final out = <String, Object?>{};
  groups.forEach((key, group) {
    if (group.length == 1 || !key.startsWith('d:') || group.every((x) => sameValue(x, group.first))) {
      out[key] = group.first;
      return;
    }
    for (final x in group) {
      out['$key$_twin${_setKey(x)}'] = x;
    }
  });
  return out;
}

bool sameValue(Object? a, Object? b) => jsonEncode(_canon(a)) == jsonEncode(_canon(b));

String? _keyOf(Object? x) {
  if (x is! Map) return null;
  final id = x['id'];
  if (id is String && id.isNotEmpty) return 'id:$id';
  if (id is num) return 'id:$id';
  final d = x['d'];
  if (d is String && d.isNotEmpty) return 'd:$d|${x['k'] ?? ''}';
  return null;
}

Set<String> stringsIn(Object? node) {
  final out = <String>{};
  void walk(Object? n) {
    if (n is String) {
      out.add(n);
    } else if (n is List) {
      n.forEach(walk);
    } else if (n is Map) {
      n.values.forEach(walk);
    }
  }

  walk(node);
  return out;
}

Object? renameStrings(Object? node, Map<String, String> renames) {
  if (renames.isEmpty) return node;
  if (node is String) return renames[node] ?? node;
  if (node is List) return [for (final x in node) renameStrings(x, renames)];
  if (node is Map) return {for (final e in node.entries) '${e.key}': renameStrings(e.value, renames)};
  return node;
}
