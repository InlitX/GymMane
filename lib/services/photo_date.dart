import 'dart:typed_data';

DateTime? photoTakenAt(Uint8List bytes, {DateTime? now}) {
  try {
    final tiff = _exifOf(bytes);
    if (tiff == null) return null;
    final at = _dateIn(tiff);
    if (at == null || at.isAfter((now ?? DateTime.now()).add(const Duration(days: 1)))) return null;
    return at;
  } on RangeError {
    return null;
  }
}

ByteData? _exifOf(Uint8List bytes) {
  if (bytes.length < 4 || bytes[0] != 0xFF || bytes[1] != 0xD8) return null;
  final data = ByteData.sublistView(bytes);
  var at = 2;
  while (at + 4 <= bytes.length && bytes[at] == 0xFF) {
    final marker = bytes[at + 1];
    if (marker == 0xFF) {
      at++;
      continue;
    }
    if (marker == 0xDA || marker == 0xD9) return null;
    final size = data.getUint16(at + 2);
    if (size < 2) return null;
    final body = at + 4;
    final end = at + 2 + size;
    if (marker == 0xE1 && size > 8 && String.fromCharCodes(bytes, body, body + 6) == 'Exif\x00\x00') {
      return ByteData.sublistView(bytes, body + 6, end);
    }
    at = end;
  }
  return null;
}

DateTime? _dateIn(ByteData tiff) {
  final order = switch (tiff.getUint16(0)) {
    0x4949 => Endian.little,
    0x4D4D => Endian.big,
    _ => null,
  };
  if (order == null || tiff.getUint16(2, order) != 42) return null;
  final main = _entries(tiff, tiff.getUint32(4, order), order);
  final link = main[0x8769];
  final photo = link == null ? const <int, int>{} : _entries(tiff, tiff.getUint32(link + 8, order), order);
  return _dateAt(tiff, photo[0x9003], order) ??
      _dateAt(tiff, photo[0x9004], order) ??
      _dateAt(tiff, main[0x0132], order);
}

Map<int, int> _entries(ByteData tiff, int start, Endian order) {
  final count = tiff.getUint16(start, order);
  return {for (var i = 0; i < count; i++) tiff.getUint16(start + 2 + i * 12, order): start + 2 + i * 12};
}

final RegExp _stamp = RegExp(r'^(\d{4}):(\d{2}):(\d{2}) (\d{2}):(\d{2}):(\d{2})');

DateTime? _dateAt(ByteData tiff, int? entry, Endian order) {
  if (entry == null || tiff.getUint16(entry + 2, order) != 2 || tiff.getUint32(entry + 4, order) < 19) return null;
  final start = tiff.getUint32(entry + 8, order);
  final m = _stamp.firstMatch(String.fromCharCodes([for (var i = 0; i < 19; i++) tiff.getUint8(start + i)]));
  if (m == null) return null;
  final [y, mo, d, h, mi, s] = [for (var i = 1; i <= 6; i++) int.parse(m[i]!)];
  final at = DateTime(y, mo, d, h, mi, s);
  return y < 1990 || at.month != mo || at.day != d || h > 23 || mi > 59 ? null : at;
}
