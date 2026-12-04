import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:sync/sync.dart';

class DataError implements Exception {
  DataError(this.message);

  final String message;

  @override
  String toString() => message;
}

Map<String, dynamic>? stateFromZip(Uint8List bytes) {
  try {
    final archive = ZipDecoder().decodeBytes(bytes);
    for (final f in archive.files) {
      if (!f.isFile || f.name.split('/').last != 'gymmane.json') continue;
      final decoded = jsonDecode(utf8.decode(f.readBytes() ?? const []));
      return decoded is Map<String, dynamic> ? decoded : null;
    }
  } catch (_) {}
  return null;
}

enum SourceKind { sync, backup, state }

class DataSource {
  const DataSource(this.kind, this.path);

  final SourceKind kind;
  final String path;

  String get label => switch (kind) {
        SourceKind.sync => 'sync folder $path',
        SourceKind.backup => 'backup $path',
        SourceKind.state => 'server state $path',
      };

  Future<Map<String, dynamic>> load() async {
    switch (kind) {
      case SourceKind.state:
        final file = File(path);
        if (!await file.exists()) throw DataError('No file at $path');
        final decoded = jsonDecode(await file.readAsString());
        if (decoded is! Map<String, dynamic>) throw DataError('$path is not a GymMane state');
        return decoded;
      case SourceKind.backup:
        final file = File(path);
        if (!await file.exists()) throw DataError('No file at $path');
        return stateFromZip(await file.readAsBytes()) ?? (throw DataError('$path is not a GymMane backup'));
      case SourceKind.sync:
        return _folder();
    }
  }

  Future<Map<String, dynamic>> _folder() async {
    final dir = Directory(path);
    if (!await dir.exists()) throw DataError('No folder at $path');
    final files = <String, File>{};
    await for (final f in dir.list()) {
      if (f is File) files[f.uri.pathSegments.last] = f;
    }
    final newest = newestByDevice(files.keys, self: 'mcp').values.toList()..sort((a, b) => a.at.compareTo(b.at));
    var merged = <String, dynamic>{};
    for (final s in newest) {
      final state = stateFromZip(await files[s.name]!.readAsBytes());
      if (state != null) merged = mergeStates(merged, state, incomingNewer: true);
    }
    if (merged.isNotEmpty) return merged;
    File? latest;
    DateTime? latestAt;
    for (final e in files.entries) {
      if (!e.key.startsWith(syncPrefix) || !e.key.toLowerCase().endsWith('.zip')) continue;
      final at = (await e.value.stat()).modified;
      if (latestAt == null || at.isAfter(latestAt)) {
        latest = e.value;
        latestAt = at;
      }
    }
    if (latest != null) {
      final state = stateFromZip(await latest.readAsBytes());
      if (state != null) return state;
    }
    throw DataError('No GymMane backups in $path. Turn on automatic backup to this folder in the app.');
  }
}
