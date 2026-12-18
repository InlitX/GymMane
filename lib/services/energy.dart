import 'dart:math' as math;

import '../models/workout.dart';

class EnergyEstimate {
  const EnergyEstimate({required this.active, required this.source, this.perExercise = const {}});

  final int active;
  final String source;
  final Map<int, int> perExercise;
}

double _restPerMin(double weightKg, double? heightCm, int? age, bool? male) {
  if (heightCm == null || age == null || male == null) return weightKg * 24 / 1440;
  return (10 * weightKg + 6.25 * heightCm - 5 * age + (male ? 5 : -161)) / 1440;
}

double _grossPerMin(int hr, double kg, int age, bool? male) {
  final m = (-55.0969 + 0.6309 * hr + 0.1988 * kg + 0.2017 * age) / 4.184;
  final f = (-20.4022 + 0.4472 * hr - 0.1263 * kg + 0.074 * age) / 4.184;
  if (male == null) return (m + f) / 2;
  return male ? m : f;
}

({double kcal, int covered}) _integrate(List<List<int>> series, int from, int to, int durationSec, double Function(int) activePerMin) {
  var kcal = 0.0;
  var covered = 0;
  for (var i = 0; i < series.length; i++) {
    final p = series[i];
    if (p.length < 2) continue;
    final t = p[0];
    if (t < 0 || t > durationSec) continue;
    var len = i + 1 < series.length && series[i + 1].isNotEmpty ? series[i + 1][0] - t : 10;
    if (len <= 0) continue;
    len = math.min(len, 60);
    final end = math.min(t + len, durationSec);
    final a = math.max(t, from);
    final b = math.min(end, to);
    if (b <= a) continue;
    covered += b - a;
    kcal += activePerMin(p[1]) * (b - a) / 60;
  }
  return (kcal: kcal, covered: covered);
}

EnergyEstimate? estimateEnergy({
  required LoggedSession session,
  required double weightKg,
  double? heightCm,
  int? age,
  bool? male,
  double? watchKcal,
}) {
  final dur = session.durationSec;
  if (dur <= 0 || weightKg <= 0) return null;
  final rest = _restPerMin(weightKg, heightCm, age, male);
  final years = age ?? 35;
  double activePerMin(int hr) => math.max(0.0, _grossPerMin(hr, weightKg, years, male) - rest);
  final series = session.hrSeries;
  double? hrTotal;
  if (series != null && series.isNotEmpty) {
    final whole = _integrate(series, 0, dur, dur, activePerMin);
    if (whole.covered >= dur * 0.5) hrTotal = whole.kcal;
  }
  int? active;
  String source = 'hr';
  if (watchKcal != null && watchKcal > 0) {
    active = math.max(0.0, watchKcal - rest * dur / 60).round();
    source = 'watch';
  } else if (hrTotal != null) {
    active = hrTotal.round();
  }
  if (active == null) return null;
  final per = <int, int>{};
  if (series != null && series.isNotEmpty) {
    final raw = <int, double>{};
    for (var i = 0; i < session.exercises.length; i++) {
      final e = session.exercises[i];
      final from = e.fromSec;
      final to = e.toSec;
      if (from == null || to == null || to <= from) continue;
      raw[i] = _integrate(series, from, to, dur, activePerMin).kcal;
    }
    final sum = raw.values.fold(0.0, (a, b) => a + b);
    final scale = source == 'watch' && sum > 0 ? active / sum : 1.0;
    raw.forEach((i, v) => per[i] = (v * scale).round());
  }
  return EnergyEstimate(active: active, source: source, perExercise: per);
}
