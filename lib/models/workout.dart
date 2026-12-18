import 'day_clock.dart';
import 'route_track.dart';

enum SetKind { normal, warmup, drop, failure, restPause, cluster }

SetKind setKindFrom(Object? raw) {
  final i = (raw as num?)?.toInt() ?? 0;
  return SetKind.values[i.clamp(0, SetKind.values.length - 1)];
}

const _rpeTable = [
  1.0, .978, .955, .939, .922, .907, .892, .878, .863, .85, .837, .824, .811, .799, .786, .774,
  .762, .751, .739, .723, .707, .694, .68, .667, .653, .64, .626, .613, .599, .586, .574,
];

double? rpePercent(int reps, double? rpe) {
  if (rpe == null || rpe < 6 || rpe > 10 || reps < 1 || reps > 12) return null;
  final i = (reps - 1) * 2 + ((10 - rpe) * 2).round();
  return i < _rpeTable.length ? _rpeTable[i] : null;
}

final Set<String> pairedDumbbells = {};

double Function(String id, double weight, DateTime day)? setLoad;

class LoggedSet {
  LoggedSet(this.reps, this.weight,
      {this.kind = SetKind.normal, this.rpe, this.sec, this.km, this.note = '', this.left, this.right});
  final int reps;
  final int? left;
  final int? right;
  final String note;
  final double weight;
  final SetKind kind;
  final double? rpe;
  final int? sec;
  final double? km;

  bool get counts => kind != SetKind.warmup;
  bool get sided => left != null && right != null;
  double? get rir => rpe == null ? null : 10 - rpe!;
  double get volume => counts ? (sided ? left! + right! : reps) * weight : 0;

  double get oneRm {
    if (!counts || reps <= 0) return 0;
    final pct = rpePercent(reps, rpe);
    return pct == null ? weight * (1 + reps / 30) : weight / pct;
  }

  Map<String, dynamic> toJson() => {
        'r': reps,
        'w': weight,
        if (sided) 'rl': left,
        if (sided) 'rr': right,
        if (kind != SetKind.normal) 'k': kind.index,
        if (rpe != null) 'e': rpe,
        if (sec != null) 't': sec,
        if (km != null) 'km': km,
        if (note.isNotEmpty) 'n': note,
      };
  factory LoggedSet.fromJson(Map<String, dynamic> j) => LoggedSet(
        (j['r'] as num).toInt(),
        (j['w'] as num).toDouble(),
        kind: setKindFrom(j['k']),
        rpe: (j['e'] as num?)?.toDouble(),
        sec: (j['t'] as num?)?.toInt(),
        km: (j['km'] as num?)?.toDouble(),
        note: j['n'] as String? ?? '',
        left: (j['rl'] as num?)?.toInt(),
        right: (j['rr'] as num?)?.toInt(),
      );
}

enum PrKind {
  weight,
  distance,
  time,
  reps;

  double score(LoggedSet s) => switch (this) {
        PrKind.weight => s.weight,
        PrKind.distance => s.km ?? 0,
        PrKind.time => (s.sec ?? 0).toDouble(),
        PrKind.reps => s.reps.toDouble(),
      };
}

typedef PersonalRecord = ({String id, String name, PrKind kind, double best, double oneRm});

class LoggedExercise {
  LoggedExercise(this.id, this.name, this.primary, this.sets,
      {this.incline, this.kcal, this.kcalHr, this.fromSec, this.toSec});
  final String id;
  final String name;
  final String primary;
  final List<LoggedSet> sets;
  double? incline;
  int? kcal;
  int? kcalHr;
  int? fromSec;
  int? toSec;
  DateTime? on;

  List<LoggedSet> get workingSets => sets.where((s) => s.counts).toList();
  int get shownSetCount {
    final n = sets.where((s) => s.counts).length;
    return n > 0 ? n : sets.length;
  }

  double get volume {
    final load = setLoad;
    final day = on ?? DateTime.now();
    final paired = pairedDumbbells.contains(id);
    return workingSets.fold(0.0, (s, x) {
      final reps = x.sided ? x.left! + x.right! : x.reps;
      if (reps <= 0) return s;
      final kg = load == null ? x.weight : load(id, x.weight, day);
      return s + reps * kg * (!x.sided && paired ? 2 : 1);
    });
  }
  double get topWeight {
    final w = workingSets;
    return w.isEmpty ? 0 : w.map((s) => s.weight).reduce((a, b) => a > b ? a : b);
  }

  double get bestOneRm {
    final w = workingSets;
    return w.isEmpty ? 0 : w.map((s) => s.oneRm).reduce((a, b) => a > b ? a : b);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        'p': primary,
        's': sets.map((s) => s.toJson()).toList(),
        if (incline != null) 'g': incline,
        if (kcal != null) 'kc': kcal,
        if (kcalHr != null) 'kh': kcalHr,
        if (fromSec != null) 'xs': fromSec,
        if (toSec != null) 'xe': toSec,
      };
  factory LoggedExercise.fromJson(Map<String, dynamic> j) => LoggedExercise(
        j['id'] as String,
        j['n'] as String,
        j['p'] as String,
        (j['s'] as List).map((e) => LoggedSet.fromJson(e as Map<String, dynamic>)).toList(),
        incline: (j['g'] as num?)?.toDouble(),
        kcal: (j['kc'] as num?)?.toInt(),
        kcalHr: (j['kh'] as num?)?.toInt(),
        fromSec: (j['xs'] as num?)?.toInt(),
        toSec: (j['xe'] as num?)?.toInt(),
      );
}

class LoggedSession {
  LoggedSession(this.date, this.durationSec, this.exercises, {this.routineId, this.name, this.hrAvg, this.hrMax, this.sleep, this.energy, this.stars, this.strain, this.deload = false, this.route, this.hrSeries, this.kcalActive, this.kcalSource, this.steps}) {
    for (final e in exercises) {
      e.on ??= date;
    }
  }
  final DateTime date;
  int durationSec;
  final List<LoggedExercise> exercises;
  final String? routineId;
  String? name;
  int? hrAvg;
  int? hrMax;
  int? sleep;
  int? energy;
  double? stars;
  int? strain;
  final bool deload;
  RouteTrack? route;
  List<List<int>>? hrSeries;
  int? kcalActive;
  String? kcalSource;

  /// Steps counted during the workout (watch or phone step counter).
  int? steps;

  DateTime get day => date.subtract(Duration(seconds: durationSec));
  DateTime get dayKey => dayOf(day);
  double get volume => exercises.fold(0.0, (s, e) => s + (e..on ??= date).volume);
  int get setCount => exercises.fold(0, (s, e) => s + e.workingSets.length);
  int get shownSetCount {
    final n = setCount;
    return n > 0 ? n : exercises.fold(0, (s, e) => s + e.sets.length);
  }

  Map<String, dynamic> toJson() => {
        'd': date.toIso8601String(),
        'dur': durationSec,
        'ex': exercises.map((e) => e.toJson()).toList(),
        if (routineId != null) 'r': routineId,
        if (name != null) 'n': name,
        if (hrAvg != null) 'hra': hrAvg,
        if (hrMax != null) 'hrm': hrMax,
        if (sleep != null) 'sl': sleep,
        if (energy != null) 'en': energy,
        if (stars != null) 'stars': stars! % 1 == 0 ? stars!.toInt() : stars,
        if (strain != null) 'strain': strain,
        if (deload) 'dl': true,
        if (route != null) 'rt': route!.toJson(),
        if (hrSeries != null) 'hs': hrSeries,
        if (kcalActive != null) 'ka': kcalActive,
        if (kcalSource != null) 'ks': kcalSource,
        if (steps != null) 'sp': steps,
      };
  factory LoggedSession.fromJson(Map<String, dynamic> j) => LoggedSession(
        DateTime.parse(j['d'] as String),
        (j['dur'] as num?)?.toInt() ?? 0,
        (j['ex'] as List).map((e) => LoggedExercise.fromJson(e as Map<String, dynamic>)).toList(),
        routineId: j['r'] as String?,
        name: j['n'] as String?,
        hrAvg: (j['hra'] as num?)?.toInt(),
        hrMax: (j['hrm'] as num?)?.toInt(),
        sleep: (j['sl'] as num?)?.toInt().clamp(1, 5),
        energy: (j['en'] as num?)?.toInt().clamp(1, 5),
        stars: j['stars'] is num ? (((j['stars'] as num) * 2).round() / 2).clamp(0.5, 5.0) : null,
        strain: (j['strain'] as num?)?.toInt().clamp(1, 5),
        deload: j['dl'] == true,
        route: RouteTrack.fromJson(j['rt']),
        hrSeries: (j['hs'] as List?)
            ?.map((p) => (p as List).map((v) => (v as num).toInt()).toList())
            .toList(),
        kcalActive: (j['ka'] as num?)?.toInt(),
        kcalSource: j['ks'] as String?,
        steps: (j['sp'] as num?)?.toInt(),
      );
}

class BodyweightEntry {
  BodyweightEntry(this.date, this.kg, {this.note = ''});
  final DateTime date;
  final double kg;
  final String note;

  Map<String, dynamic> toJson() => {'d': date.toIso8601String(), 'kg': kg, if (note.isNotEmpty) 'n': note};
  factory BodyweightEntry.fromJson(Map<String, dynamic> j) => BodyweightEntry(
      DateTime.parse(j['d'] as String), (j['kg'] as num).toDouble(),
      note: j['n'] as String? ?? '');
}

class PlannedSet {
  const PlannedSet({this.reps, this.repsMax, this.weightKg, this.kind = SetKind.normal, this.sec, this.km});
  final int? reps;
  final int? repsMax;

  String? get repsLabel => reps == null ? null : (repsMax != null && repsMax! > reps! ? '$reps-$repsMax' : '$reps');
  final double? weightKg;
  final SetKind kind;
  final int? sec;
  final double? km;

  PlannedSet copyWith({
    int? reps,
    int? repsMax,
    bool clearRange = false,
    double? weightKg,
    SetKind? kind,
    int? sec,
    double? km,
    bool autoWeight = false,
  }) =>
      PlannedSet(
        reps: reps ?? this.reps,
        repsMax: clearRange ? null : (repsMax ?? this.repsMax),
        weightKg: autoWeight ? null : (weightKg ?? this.weightKg),
        kind: kind ?? this.kind,
        sec: sec ?? this.sec,
        km: km ?? this.km,
      );

  Map<String, dynamic> toJson() => {
        if (reps != null) 'r': reps,
        if (repsMax != null) 'rm': repsMax,
        if (weightKg != null) 'w': weightKg,
        if (kind != SetKind.normal) 'k': kind.index,
        if (sec != null) 't': sec,
        if (km != null) 'km': km,
      };
  factory PlannedSet.fromJson(Map<String, dynamic> j) => PlannedSet(
        reps: (j['r'] as num?)?.toInt(),
        repsMax: (j['rm'] as num?)?.toInt(),
        weightKg: (j['w'] as num?)?.toDouble(),
        kind: setKindFrom(j['k']),
        sec: (j['t'] as num?)?.toInt(),
        km: (j['km'] as num?)?.toDouble(),
      );
}

class SavedPlan {
  SavedPlan(this.id, this.name, this.week, this.extras, {this.multi = false});
  final String id;
  String name;
  final Map<int, String> week;
  final Map<int, List<String>> extras;
  final bool multi;

  bool uses(String routineId) => week.containsValue(routineId) || extras.values.any((ids) => ids.contains(routineId));

  void drop(String routineId) {
    week.removeWhere((_, v) => v == routineId);
    for (final ids in extras.values) {
      ids.remove(routineId);
    }
    for (final day in [...extras.keys]) {
      final ids = extras[day]!;
      if (week[day] == null && ids.isNotEmpty) week[day] = ids.removeAt(0);
      if (ids.isEmpty) extras.remove(day);
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        'w': week.map((k, v) => MapEntry('$k', v)),
        if (extras.isNotEmpty) 'x': extras.map((k, v) => MapEntry('$k', v)),
        if (multi) 'm': true,
      };
  factory SavedPlan.fromJson(Map<String, dynamic> j) => SavedPlan(
        j['id'] as String,
        j['n'] as String? ?? '',
        ((j['w'] as Map?) ?? const {}).map((k, v) => MapEntry(int.parse(k as String), v as String)),
        ((j['x'] as Map?) ?? const {})
            .map((k, v) => MapEntry(int.parse(k as String), (v as List).cast<String>().toList())),
        multi: j['m'] as bool? ?? false,
      );
}

String slotExercise(String slot) {
  final i = slot.indexOf('#');
  return i < 0 ? slot : slot.substring(0, i);
}

class Routine {
  Routine(this.id, this.name, this.exerciseIds,
      {Map<String, int>? sets,
      Set<String>? chained,
      Set<String>? jumped,
      Map<String, List<PlannedSet>>? plan,
      Map<String, int>? rest,
      List<List<String>>? ladders,
      Map<String, List<String>>? alts,
      Map<String, String>? exerciseNotes,
      Map<String, bool>? sides,
      this.group = '',
      this.color = -1,
      this.archived = false})
      : sets = sets ?? {},
        chained = chained ?? {},
        jumped = jumped ?? {},
        plan = plan ?? {},
        rest = rest ?? {},
        ladders = ladders ?? [],
        alts = alts ?? {},
        exerciseNotes = exerciseNotes ?? {},
        sides = sides ?? {};
  final String id;
  String name;
  String group;
  int color;
  bool archived;
  final List<String> exerciseIds;
  final Map<String, int> sets;
  final Set<String> chained;
  final Set<String> jumped;
  final Map<String, List<PlannedSet>> plan;
  final Map<String, int> rest;
  final List<List<String>> ladders;
  final Map<String, List<String>> alts;
  final Map<String, String> exerciseNotes;
  final Map<String, bool> sides;

  List<String> slotsOf(String exId) => [for (final s in exerciseIds) if (slotExercise(s) == exId) s];

  bool hasExercise(String exId) => exerciseIds.any((s) => slotExercise(s) == exId);

  String freeSlot(String exId) {
    if (!exerciseIds.contains(exId)) return exId;
    var n = 2;
    while (exerciseIds.contains('$exId#$n')) {
      n++;
    }
    return '$exId#$n';
  }

  ({int n, int of}) repeatOf(String slot) {
    final same = slotsOf(slotExercise(slot));
    return (n: same.indexOf(slot) + 1, of: same.length);
  }

  void dropSlot(String slot) {
    exerciseIds.remove(slot);
    sets.remove(slot);
    plan.remove(slot);
    rest.remove(slot);
    chained.remove(slot);
    jumped.remove(slot);
    alts.remove(slot);
    exerciseNotes.remove(slot);
    sides.remove(slot);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        if (ladders.isNotEmpty) 'lad': ladders,
        if (alts.isNotEmpty) 'alt': alts,
        'ex': exerciseIds,
        if (exerciseNotes.isNotEmpty) 'notes': exerciseNotes,
        if (sides.isNotEmpty) 'sd': sides,
        if (rest.isNotEmpty) 'r': rest,
        if (sets.isNotEmpty) 's': sets,
        if (chained.isNotEmpty) 'c': chained.toList(),
        if (jumped.isNotEmpty) 'j': jumped.toList(),
        if (group.isNotEmpty) 'g': group,
        if (color >= 0) 'k': color,
        if (archived) 'a': true,
        if (plan.isNotEmpty)
          'p': plan.map((k, v) => MapEntry(k, v.map((s) => s.toJson()).toList())),
      };
  static List<String> _uniqueSlots(Iterable<String> raw) {
    final out = <String>[];
    for (final s in raw) {
      if (s.isEmpty) continue;
      if (!out.contains(s)) {
        out.add(s);
        continue;
      }
      final base = slotExercise(s);
      var n = 2;
      while (out.contains('$base#$n')) {
        n++;
      }
      out.add('$base#$n');
    }
    return out;
  }

  factory Routine.fromJson(Map<String, dynamic> j) => Routine(
        j['id'] as String,
        j['n'] as String,
        _uniqueSlots(((j['ex'] as List?) ?? []).whereType<String>()),
        sets: ((j['s'] as Map?) ?? const {})
            .map((k, v) => MapEntry(k as String, (v as num).toInt())),
        chained: ((j['c'] as List?) ?? const []).cast<String>().toSet(),
        jumped: ((j['j'] as List?) ?? const []).cast<String>().toSet(),
        plan: ((j['p'] as Map?) ?? const {}).map((k, v) => MapEntry(
              k as String,
              (v as List).map((s) => PlannedSet.fromJson((s as Map).cast<String, dynamic>())).toList(),
            )),
        rest: ((j['r'] as Map?) ?? const {})
            .map((k, v) => MapEntry(k as String, ((v as num).toInt()).clamp(0, 600))),
        ladders: [
          for (final l in (j['lad'] as List?) ?? const [])
            if (l is List && l.length > 1) l.cast<String>().toList(),
        ],
        alts: {
          for (final e in ((j['alt'] as Map?) ?? const {}).entries)
            if (e.value is List && (e.value as List).isNotEmpty) e.key as String: (e.value as List).cast<String>().toList(),
        },
        exerciseNotes: {
          for (final e in ((j['notes'] as Map?) ?? const {}).entries)
            if (e.key is String && e.value is String && (e.value as String).trim().isNotEmpty)
              e.key as String: (e.value as String).trim(),
        },
        sides: {
          for (final e in ((j['sd'] as Map?) ?? const {}).entries)
            if (e.key is String && e.value is bool) e.key as String: e.value as bool,
        },
        group: (j['g'] as String?) ?? '',
        color: (j['k'] as num?)?.toInt() ?? -1,
        archived: j['a'] == true,
      );
}

class MonthRecap {
  const MonthRecap({
    required this.month,
    required this.workouts,
    required this.days,
    required this.seconds,
    required this.longest,
    required this.sets,
    required this.volumeKg,
    required this.topExercise,
    required this.topExerciseKg,
    required this.heat,
    required this.topMuscle,
    required this.topMuscleSets,
    required this.records,
    required this.favDay,
    required this.usualStart,
    required this.weekdays,
    required this.lift,
    required this.sessionMinutes,
    required this.topLifts,
    required this.exerciseIds,
    this.year = false,
    this.months = const [],
  });

  final DateTime month;
  final bool year;
  final List<int> months;
  final int workouts;
  final Set<int> days;
  final int seconds;
  final LoggedSession? longest;
  final int sets;
  final double volumeKg;
  final String? topExercise;
  final double topExerciseKg;
  final Map<String, double> heat;
  final String? topMuscle;
  final int topMuscleSets;
  final List<({String id, double kg})> records;
  final int? favDay;
  final int? usualStart;
  final List<int> weekdays;
  final ({String id, int sets, int times, double bestKg, double volumeKg})? lift;
  final List<int> sessionMinutes;
  final List<({String id, int sets})> topLifts;
  final List<String> exerciseIds;

  int get avgMinutes => workouts == 0 ? 0 : seconds ~/ 60 ~/ workouts;

  DateTime get end => year ? DateTime(month.year + 1) : DateTime(month.year, month.month + 1);

  bool get empty => workouts == 0;
}

enum TrendKind { oneRm, top, reps, volume, sets, time, distance }
