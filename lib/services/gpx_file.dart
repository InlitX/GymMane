import 'dart:convert';

import 'package:archive/archive.dart';

import '../models/route_track.dart';
import 'workout_import.dart';

bool looksLikeGpx(List<int> bytes) {
  final head = utf8.decode(bytes.take(2048).toList(), allowMalformed: true).toLowerCase();
  return head.contains('<gpx');
}

List<String> gpxFilesFromZip(List<int> bytes, {int depth = 0}) {
  Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(bytes);
  } catch (_) {
    return const [];
  }
  final out = <String>[];
  for (final file in archive.files) {
    if (!file.isFile) continue;
    final name = file.name.toLowerCase();
    if (!name.endsWith('.gpx') && !(depth < 2 && name.endsWith('.zip'))) continue;
    List<int> content;
    try {
      content = file.content as List<int>;
    } catch (_) {
      continue;
    }
    if (name.endsWith('.zip')) {
      out.addAll(gpxFilesFromZip(content, depth: depth + 1));
    } else if (looksLikeGpx(content)) {
      out.add(utf8.decode(content, allowMalformed: true));
    }
  }
  return out;
}

ImportResult parseGpxFiles(Iterable<String> files) {
  final sessions = <ParsedSession>[];
  for (final text in files) {
    try {
      sessions.addAll(parseGpx(text));
    } catch (_) {
      continue;
    }
  }
  return ImportResult(ImportFormat.gpx, sessions);
}

final _trk = RegExp(r'<(?:\w+:)?(trk|rte)\b[^>]*>([\s\S]*?)</(?:\w+:)?\1>', caseSensitive: false);
final _seg = RegExp(r'<(?:\w+:)?trkseg\b[^>]*>([\s\S]*?)</(?:\w+:)?trkseg>', caseSensitive: false);
final _pt = RegExp(r'<(?:\w+:)?(?:trkpt|rtept)\b([^>]*?)(?:/>|>([\s\S]*?)</(?:\w+:)?(?:trkpt|rtept)>)', caseSensitive: false);
final _meta = RegExp(r'<(?:\w+:)?metadata\b[^>]*>([\s\S]*?)</(?:\w+:)?metadata>', caseSensitive: false);
final _lat = RegExp(r'''\blat\s*=\s*["']([-+0-9.eE]+)["']''');
final _lon = RegExp(r'''\blon\s*=\s*["']([-+0-9.eE]+)["']''');
final _ele = RegExp(r'<(?:\w+:)?ele>\s*([-+0-9.eE]+)\s*<', caseSensitive: false);
final _time = RegExp(r'<(?:\w+:)?time>\s*([^<\s]+)\s*<', caseSensitive: false);
final _hr = RegExp(r'<(?:\w+:)?(?:hr|heartrate)>\s*([0-9.]+)\s*<', caseSensitive: false);
final _type = RegExp(r'<(?:\w+:)?type>\s*(?:<!\[CDATA\[)?([^<\]]*)', caseSensitive: false);

List<ParsedSession> parseGpx(String text, {DateTime? now}) {
  final out = <ParsedSession>[];
  final fileTime = DateTime.tryParse(_time.firstMatch(_meta.firstMatch(text)?.group(1) ?? '')?.group(1) ?? '')?.toLocal();
  final found = _trk.allMatches(text).toList();
  final hasTrk = found.any((m) => m.group(1)!.toLowerCase() == 'trk');
  final tracks = [for (final m in found) if (!hasTrk || m.group(1)!.toLowerCase() == 'trk') m.group(2)!];
  for (final trk in tracks.isEmpty ? [text] : tracks) {
    final samples = <RouteSample>[];
    final segs = _seg.allMatches(trk).map((m) => m.group(1)!).toList();
    for (final (si, seg) in (segs.isEmpty ? [trk] : segs).indexed) {
      for (final m in _pt.allMatches(seg)) {
        final attrs = m.group(1) ?? '';
        final body = m.group(2) ?? '';
        final lat = double.tryParse(_lat.firstMatch(attrs)?.group(1) ?? '');
        final lon = double.tryParse(_lon.firstMatch(attrs)?.group(1) ?? '');
        if (lat == null || lon == null) continue;
        final time = DateTime.tryParse(_time.firstMatch(body)?.group(1) ?? '')?.toLocal();
        final ele = double.tryParse(_ele.firstMatch(body)?.group(1) ?? '');
        final hr = double.tryParse(_hr.firstMatch(body)?.group(1) ?? '')?.round();
        samples.add(RouteSample(lat, lon, time: time, ele: ele, hr: hr, seg: si));
      }
    }
    final built = RouteTrack.fromSamples(samples.any((s) => s.time == null) ? [for (final s in samples) RouteSample(s.lat, s.lon, ele: s.ele, hr: s.hr, seg: s.seg)] : samples);
    if (built == null) continue;
    final planned = built.start == null || built.end == null;
    final type = _type.firstMatch(trk.replaceAll(RegExp(r'<(?:\w+:)?trkseg\b[\s\S]*', caseSensitive: false), ''))?.group(1);
    final moving = built.movingSec > 0 ? built.movingSec : built.elapsedSec;
    final km = built.meters / 1000;
    final day = planned ? (fileTime ?? now ?? DateTime.now()).add(Duration(seconds: out.length)) : built.end!;
    final session = ParsedSession(day, built.elapsedSec,
        route: built.track, hrAvg: built.hrAvg, hrMax: built.hrMax, atEnd: true);
    session.exercises.add(ParsedExercise(gpxActivity(type, km, moving), null)
      ..sets.add(ParsedSet(0, 0, sec: moving > 0 ? moving : null, km: double.parse(km.toStringAsFixed(3)))));
    out.add(session);
  }
  return out;
}

String gpxActivity(String? type, double km, int seconds) {
  final t = (type ?? '').trim().toLowerCase();
  bool has(List<String> words) => words.any(t.contains);
  if (t == '1' || has(['cycl', 'bike', 'biking', 'ride', 'bici', 'velo', 'vélo', 'rad', 'cicl'])) return 'Outdoor Cycling';
  if (t == '4' || has(['hik', 'sender', 'wander', 'rando', 'trek', 'escurs'])) return 'Hiking';
  if (t == '10' || has(['walk', 'camin', 'paseo', 'marche', 'geh', 'spazier', 'cammin'])) return 'Walking';
  if (t == '9' || has(['run', 'jog', 'corr', 'course', 'lauf', 'trail'])) return 'Outdoor Run';
  final kmh = seconds > 0 ? km / (seconds / 3600) : 0;
  if (kmh >= 15) return 'Outdoor Cycling';
  if (kmh > 0 && kmh < 6.5) return 'Walking';
  return 'Outdoor Run';
}
