import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/energy.dart';

List<List<int>> _flat(int hr, int seconds, {int from = 0}) => [
      for (var t = from; t < seconds; t += 10) [t, hr],
    ];

LoggedSession _session(int dur, List<List<int>>? series, {List<LoggedExercise>? exercises}) => LoggedSession(
      DateTime(2026, 1, 1, 10),
      dur,
      exercises ?? [],
      hrSeries: series,
    );

LoggedExercise _ex(String id, int from, int to) =>
    LoggedExercise(id, id, 'chest', [LoggedSet(10, 50)], fromSec: from, toSec: to);

void main() {
  const rest = (10 * 80 + 6.25 * 180 - 5 * 30 + 5) / 1440;
  const gross = (-55.0969 + 0.6309 * 130 + 0.1988 * 80 + 0.2017 * 30) / 4.184;

  test('no data gives null', () {
    expect(estimateEnergy(session: _session(600, null), weightKg: 80), isNull);
    expect(estimateEnergy(session: _session(0, _flat(130, 600)), weightKg: 80), isNull);
  });

  test('low coverage gives null', () {
    final s = _session(600, _flat(130, 200));
    expect(estimateEnergy(session: s, weightKg: 80, heightCm: 180, age: 30, male: true), isNull);
  });

  test('constant heart rate matches Keytel minus resting', () {
    final s = _session(600, _flat(130, 600));
    final e = estimateEnergy(session: s, weightKg: 80, heightCm: 180, age: 30, male: true)!;
    expect(e.source, 'hr');
    expect(e.active, closeTo((gross - rest) * 10, 1));
  });

  test('watch calories subtract resting', () {
    final s = _session(600, _flat(130, 600));
    final e = estimateEnergy(session: s, weightKg: 80, heightCm: 180, age: 30, male: true, watchKcal: 100)!;
    expect(e.source, 'watch');
    expect(e.active, closeTo(100 - rest * 10, 1));
  });

  test('watch calories work without heart rate coverage', () {
    final s = _session(600, null);
    final e = estimateEnergy(session: s, weightKg: 80, watchKcal: 100)!;
    expect(e.source, 'watch');
    expect(e.active, closeTo(100 - 80 * 24 / 1440 * 10, 1));
  });

  test('per exercise windows sum to the watch total', () {
    final series = [..._flat(110, 300), ..._flat(150, 600, from: 300)];
    final s = _session(600, series, exercises: [_ex('a', 0, 300), _ex('b', 300, 600)]);
    final e = estimateEnergy(session: s, weightKg: 80, heightCm: 180, age: 30, male: true, watchKcal: 120)!;
    expect(e.perExercise.length, 2);
    expect(e.perExercise[1]!, greaterThan(e.perExercise[0]!));
    expect(e.perExercise[0]! + e.perExercise[1]!, closeTo(e.active, 1));
  });

  test('exercises without windows are skipped', () {
    final s = _session(600, _flat(130, 600), exercises: [LoggedExercise('x', 'x', 'chest', [LoggedSet(5, 20)])]);
    final e = estimateEnergy(session: s, weightKg: 80)!;
    expect(e.perExercise, isEmpty);
  });
}
