import 'dart:math' as math;

enum ProgressKind { manual, linear, double, volume, amrap, wave }

enum SetScheme { straight, topSet, pyramid }

class ProgressRule {
  const ProgressRule({
    this.kind = ProgressKind.linear,
    this.low = 8,
    this.high = 12,
    this.sets = 3,
    this.maxSets = 5,
    this.fails = 3,
    this.deloadPct = 10,
    this.maxRpe = 0,
    this.scheme = SetScheme.straight,
    this.dropPct = 10,
    this.tm = 0,
    this.since = 0,
    this.extra = 0,
  });

  final ProgressKind kind;
  final int low;
  final int high;
  final int sets;
  final int maxSets;
  final int fails;
  final int deloadPct;
  final double maxRpe;
  final SetScheme scheme;
  final int dropPct;
  final double tm;
  final int since;
  final int extra;

  bool get usesRange => kind == ProgressKind.double || kind == ProgressKind.volume;

  bool get allowsScheme => kind == ProgressKind.linear || kind == ProgressKind.double;

  SetScheme get activeScheme => allowsScheme ? scheme : SetScheme.straight;

  ProgressRule copyWith({
    ProgressKind? kind,
    int? low,
    int? high,
    int? sets,
    int? maxSets,
    int? fails,
    int? deloadPct,
    double? maxRpe,
    SetScheme? scheme,
    int? dropPct,
    double? tm,
    int? since,
    int? extra,
  }) {
    final lo = (low ?? this.low).clamp(1, 50);
    final hi = (high ?? this.high).clamp(lo + 1, 60);
    final base = (sets ?? this.sets).clamp(1, 10);
    return ProgressRule(
      kind: kind ?? this.kind,
      low: lo,
      high: hi,
      sets: base,
      maxSets: (maxSets ?? this.maxSets).clamp(base + 1, 12),
      fails: (fails ?? this.fails).clamp(1, 6),
      deloadPct: (deloadPct ?? this.deloadPct).clamp(5, 30),
      maxRpe: _snapRpe(maxRpe ?? this.maxRpe),
      scheme: scheme ?? this.scheme,
      dropPct: (dropPct ?? this.dropPct).clamp(5, 25),
      tm: math.max(0.0, tm ?? this.tm),
      since: since ?? this.since,
      extra: (extra ?? this.extra).clamp(0, 5),
    );
  }

  Map<String, dynamic> toJson() => {
        'k': kind.index,
        'lo': low,
        'hi': high,
        's': sets,
        'ms': maxSets,
        'f': fails,
        'd': deloadPct,
        if (maxRpe > 0) 'r': maxRpe,
        if (scheme != SetScheme.straight) 'sc': scheme.index,
        if (dropPct != 10) 'dp': dropPct,
        if (tm > 0) 'tm': tm,
        if (since > 0) 'ws': since,
        if (extra > 0) 'x': extra,
      };

  factory ProgressRule.fromJson(Map<String, dynamic> j) {
    final k = (j['k'] as num?)?.toInt() ?? 1;
    return const ProgressRule().copyWith(
      kind: ProgressKind.values[k.clamp(0, ProgressKind.values.length - 1)],
      low: (j['lo'] as num?)?.toInt(),
      high: (j['hi'] as num?)?.toInt(),
      sets: (j['s'] as num?)?.toInt(),
      maxSets: (j['ms'] as num?)?.toInt(),
      fails: (j['f'] as num?)?.toInt(),
      deloadPct: (j['d'] as num?)?.toInt(),
      maxRpe: (j['r'] as num?)?.toDouble(),
      scheme: SetScheme.values[((j['sc'] as num?)?.toInt() ?? 0).clamp(0, SetScheme.values.length - 1)],
      dropPct: (j['dp'] as num?)?.toInt(),
      tm: (j['tm'] as num?)?.toDouble(),
      since: (j['ws'] as num?)?.toInt(),
      extra: (j['x'] as num?)?.toInt(),
    );
  }
}

const double kMinRpeCap = 7;
const double kMaxRpeCap = 9.5;

double _snapRpe(double v) {
  if (v < kMinRpeCap) return 0;
  return ((v * 2).round() / 2).clamp(kMinRpeCap, kMaxRpeCap).toDouble();
}

enum NextMove { up, reps, addSet, hold, deload, tough, wave }

const kWavePct = [
  [65, 75, 85],
  [70, 80, 90],
  [75, 85, 95],
  [40, 50, 60],
];

const kWaveReps = [
  [5, 5, 5],
  [3, 3, 3],
  [5, 3, 1],
  [5, 5, 5],
];
