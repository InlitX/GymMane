import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/gymkeeper_backup.dart';
import 'package:gymmane/services/realm_reader.dart';
import 'package:gymmane/services/workout_import.dart';

void main() {
  final file = File('test/fixtures/import/gymkeeper_diary.dbi');
  final missing = file.existsSync() ? null : 'needs the private GymKeeper sample in test/fixtures';
  final bytes = missing == null ? file.readAsBytesSync() : <int>[];

  test('detecta el fichero de GymKeeper', () {
    expect(RealmDb.looksLikeRealm(bytes), isTrue);
    expect(RealmDb.looksLikeRealm([1, 2, 3]), isFalse);
    expect(parseGymKeeper([1, 2, 3]), isNull);
  }, skip: missing);

  test('lee los días, ejercicios y series en orden', () {
    final r = parseGymKeeper(bytes)!;
    expect(r.format, ImportFormat.gymkeeper);
    expect(r.sessions.length, 5);
    final last = r.sessions.last;
    expect((last.date.year, last.date.month, last.date.day), (2026, 12, 4));
    expect(last.durationSec, 36 * 60);
    expect(last.exercises.map((e) => e.name).toList(), ['Squat', 'Bulgarian Split Squat', 'Decline Push Up']);
    expect(last.exercises[1].sets.map((s) => s.reps).toList(), [30, 25, 20, 20, 18, 17]);
    expect(last.exercises[2].sets.last.note, '+');
    expect(last.exercises[2].sets.every((s) => s.weightKg == 0), isTrue);
    expect(last.exercises[0].muscle, 'quads');
  }, skip: missing);

  test('busca el fichero dentro de un zip', () {
    final zip = ZipEncoder().encode(Archive()
      ..addFile(ArchiveFile('notes.txt', 2, [1, 2]))
      ..addFile(ArchiveFile('diary.dbi', bytes.length, bytes)));
    expect(parseGymKeeperZip(zip)!.sessions.length, 5);
  }, skip: missing);
}
