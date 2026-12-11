import 'dart:convert';
import 'dart:typed_data';

class _Header {
  _Header(this.inner, this.refs, this.context, this.widthType, this.width, this.size);
  final bool inner;
  final bool refs;
  final bool context;
  final int widthType;
  final int width;
  final int size;
}

class RealmLink {
  const RealmLink(this.key);
  final int? key;
}

class RealmDb {
  RealmDb._(this._d, this._top);

  final ByteData _d;
  final int _top;
  final Map<String, Map<int, Map<String, Object?>>> _cache = {};
  List<String>? _names;
  List<int>? _tables;

  static bool looksLikeRealm(List<int> bytes) =>
      bytes.length > 64 && bytes[16] == 0x54 && bytes[17] == 0x2D && bytes[18] == 0x44 && bytes[19] == 0x42;

  static RealmDb? open(List<int> bytes) {
    if (!looksLikeRealm(bytes)) return null;
    final data = ByteData.sublistView(bytes is Uint8List ? bytes : Uint8List.fromList(bytes));
    try {
      int ref(int at) =>
          data.getUint32(at + 4, Endian.little) == 0xFFFFFFFF ? -1 : data.getUint32(at, Endian.little);
      final a = ref(0);
      final top = a == -1 ? ref(data.lengthInBytes - 16) : ((bytes[23] & 1) == 1 ? ref(8) : a);
      final db = RealmDb._(data, top);
      db._header(top);
      return db;
    } catch (_) {
      return null;
    }
  }

  List<String> get tableNames {
    _load();
    return [for (final n in _names!) n.startsWith('class_') ? n.substring(6) : n];
  }

  bool has(String name) => tableNames.contains(name);

  Map<int, Map<String, Object?>> rows(String name) {
    final cached = _cache[name];
    if (cached != null) return cached;
    _load();
    final i = tableNames.indexOf(name);
    final out = <int, Map<String, Object?>>{};
    if (i >= 0) {
      try {
        _readTable(_tables![i], out);
      } catch (_) {
        out.clear();
      }
    }
    return _cache[name] = out;
  }

  void _load() {
    if (_names != null) return;
    final top = _ints(_top);
    _names = [for (final s in _strings(top[0])) s ?? ''];
    _tables = _ints(top[1]);
  }

  _Header _header(int ref) {
    if (ref <= 0 || ref + 8 > _d.lengthInBytes) throw const FormatException('ref');
    for (var i = 0; i < 4; i++) {
      if (_d.getUint8(ref + i) != 0x41) throw const FormatException('header');
    }
    final f = _d.getUint8(ref + 4);
    final size = (_d.getUint8(ref + 5) << 16) | (_d.getUint8(ref + 6) << 8) | _d.getUint8(ref + 7);
    return _Header((f & 0x80) != 0, (f & 0x40) != 0, (f & 0x20) != 0, (f >> 3) & 3, (1 << (f & 7)) >> 1, size);
  }

  List<int> _ints(int ref) {
    final h = _header(ref);
    final w = h.width;
    final p = ref + 8;
    final out = List<int>.filled(h.size, 0);
    for (var i = 0; i < h.size; i++) {
      if (w == 0) continue;
      if (w < 8) {
        final bit = i * w;
        out[i] = (_d.getUint8(p + bit ~/ 8) >> (bit % 8)) & ((1 << w) - 1);
      } else if (w == 8) {
        out[i] = _d.getInt8(p + i);
      } else if (w == 16) {
        out[i] = _d.getInt16(p + i * 2, Endian.little);
      } else if (w == 32) {
        out[i] = _d.getInt32(p + i * 4, Endian.little);
      } else {
        out[i] = _d.getInt32(p + i * 8 + 4, Endian.little) * 0x100000000 + _d.getUint32(p + i * 8, Endian.little);
      }
    }
    return out;
  }

  Uint8List _bytes(int ref) {
    final h = _header(ref);
    return _d.buffer.asUint8List(_d.offsetInBytes + ref + 8, h.size);
  }

  String _text(List<int> b) => utf8.decode(b, allowMalformed: true);

  List<String?> _strings(int ref) {
    final h = _header(ref);
    if (!h.refs) {
      final w = h.width;
      final p = ref + 8;
      return [
        for (var i = 0; i < h.size; i++)
          if (w == 0)
            null
          else
            () {
              final pad = _d.getUint8(p + (i + 1) * w - 1);
              if (pad == w) return null;
              return _text(_d.buffer.asUint8List(_d.offsetInBytes + p + i * w, w - 1 - pad));
            }(),
      ];
    }
    final parts = _ints(ref);
    if (!h.context) {
      final ends = _ints(parts[0]);
      final blob = _bytes(parts[1]);
      final nulls = parts.length > 2 && parts[2] > 0 && parts[2].isEven ? _ints(parts[2]) : null;
      final out = <String?>[];
      var from = 0;
      for (var i = 0; i < ends.length; i++) {
        final to = ends[i];
        out.add(nulls != null && i < nulls.length && nulls[i] != 0 ? null : _text(blob.sublist(from, to > from ? to - 1 : from)));
        from = to;
      }
      return out;
    }
    return [
      for (final r in parts)
        if (r == 0 || r.isOdd)
          null
        else
          () {
            final b = _bytes(r);
            return _text(b.isEmpty ? b : b.sublist(0, b.length - 1));
          }(),
    ];
  }

  List<double> _floats(int ref) {
    final h = _header(ref);
    final p = ref + 8;
    if (h.width == 4) return [for (var i = 0; i < h.size; i++) _d.getFloat32(p + i * 4, Endian.little)];
    return [for (var i = 0; i < h.size; i++) _d.getFloat64(p + i * 8, Endian.little)];
  }

  Iterable<(int, int)> _clusters(int ref, int offset) sync* {
    final h = _header(ref);
    if (!h.inner) {
      yield (ref, offset);
      return;
    }
    final r = _ints(ref);
    final depth = r[1] >> 1;
    final kids = r.sublist(3);
    final offsets = r[0] > 0 && r[0].isEven ? _ints(r[0]) : [for (var i = 0; i < kids.length; i++) i << (depth * 8)];
    for (var i = 0; i < kids.length; i++) {
      yield* _clusters(kids[i], offset + offsets[i]);
    }
  }

  List<int> _list(int ref) {
    final h = _header(ref);
    if (!h.inner) return _ints(ref);
    final r = _ints(ref);
    return [for (final c in r.sublist(1, r.length - 1)) ..._list(c)];
  }

  void _readTable(int tableRef, Map<int, Map<String, Object?>> out) {
    final table = _ints(tableRef);
    final spec = _ints(table[0]);
    final types = _ints(spec[0]);
    final names = _strings(spec[1]);
    final attrs = _ints(spec[2]);
    final colKeys = _ints(spec[5]);
    if (table.length < 3 || table[2] <= 0 || table[2].isOdd) return;
    for (final (leaf, offset) in _clusters(table[2], 0)) {
      final cols = _ints(leaf);
      final k = cols[0];
      final keys = k.isOdd ? [for (var i = 0; i < k >> 1; i++) i + offset] : [for (final x in _ints(k)) x + offset];
      final values = <String, List<Object?>>{};
      for (var c = 0; c < names.length; c++) {
        final name = names[c];
        if (name == null) continue;
        final r = cols[(colKeys[c] & 0xFFFF) + 1];
        values[name] = _column(types[c], attrs[c], r, keys.length);
      }
      for (var i = 0; i < keys.length; i++) {
        out[keys[i]] = {for (final e in values.entries) e.key: i < e.value.length ? e.value[i] : null};
      }
    }
  }

  List<Object?> _column(int type, int attr, int ref, int n) {
    final list = (attr & 32) != 0;
    final nullable = (attr & 16) != 0;
    if (ref <= 0 || ref.isOdd) return List.filled(n, null);
    if (type == 13 || (list && type == 12)) {
      return [for (final r in _ints(ref)) r > 0 && r.isEven ? _list(r) : <int>[]];
    }
    if (list) return List.filled(n, null);
    switch (type) {
      case 0:
      case 1:
        final v = _ints(ref);
        return nullable && v.length > n ? v.sublist(1) : v;
      case 2:
        return _strings(ref);
      case 8:
        final parts = _ints(ref);
        final secs = _ints(parts[0]);
        final s = secs.length > n ? secs.sublist(1) : secs;
        return [for (final x in s) DateTime.fromMillisecondsSinceEpoch(x * 1000, isUtc: true)];
      case 9:
      case 10:
        return _floats(ref);
      case 12:
        return [for (final x in _ints(ref)) RealmLink(x == 0 ? null : x - 1)];
    }
    return List.filled(n, null);
  }
}
