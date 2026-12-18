const _lbPerKg = 2.2046226218;
const _warmup = 1;

class Lift {
  Lift(this.reps, this.kg, {this.kind = 0, this.rpe, this.sec, this.km});

  final int reps;
  final double kg;
  final int kind;
  final double? rpe;
  final int? sec;
  final double? km;

  bool get warmup => kind == _warmup;

  double get e1rm => reps <= 0 || kg <= 0 ? 0 : (reps == 1 ? kg : kg * (1 + reps / 30));

  static Lift fromJson(Map j) => Lift(
        (j['r'] as num?)?.toInt() ?? 0,
        (j['w'] as num?)?.toDouble() ?? 0,
        kind: (j['k'] as num?)?.toInt() ?? 0,
        rpe: (j['e'] as num?)?.toDouble(),
        sec: (j['t'] as num?)?.toInt(),
        km: (j['km'] as num?)?.toDouble(),
      );
}

class Move {
  Move(this.name, this.muscle, this.sets);

  final String name;
  final String muscle;
  final List<Lift> sets;

  List<Lift> get work => [for (final s in sets) if (!s.warmup) s];

  double get volume => work.fold(0.0, (a, s) => a + s.reps * s.kg);

  static Move fromJson(Map j) => Move(
        '${j['n'] ?? j['id'] ?? '?'}',
        '${j['p'] ?? ''}',
        [for (final s in (j['s'] as List?) ?? const []) if (s is Map) Lift.fromJson(s)],
      );
}

class Workout {
  Workout(this.date, this.seconds, this.moves, {this.name, this.sleep, this.energy, this.stars, this.hrAvg, this.hrMax, this.kcalActive});

  final DateTime date;
  final int seconds;
  final List<Move> moves;
  final String? name;
  final int? sleep;
  final int? energy;
  final int? stars;
  final int? hrAvg;
  final int? hrMax;
  final int? kcalActive;

  int get sets => moves.fold(0, (a, m) => a + m.work.length);

  double get volume => moves.fold(0.0, (a, m) => a + m.volume);

  static Workout? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final date = DateTime.tryParse('${raw['d']}');
    if (date == null) return null;
    return Workout(
      date,
      (raw['dur'] as num?)?.toInt() ?? 0,
      [for (final e in (raw['ex'] as List?) ?? const []) if (e is Map) Move.fromJson(e)],
      name: raw['n'] as String?,
      sleep: (raw['sl'] as num?)?.toInt(),
      energy: (raw['en'] as num?)?.toInt(),
      stars: (raw['stars'] as num?)?.toInt(),
      hrAvg: (raw['hra'] as num?)?.toInt(),
      hrMax: (raw['hrm'] as num?)?.toInt(),
      kcalActive: (raw['ka'] as num?)?.toInt(),
    );
  }
}

class TrainingLog {
  TrainingLog(Map<String, dynamic> state, {DateTime? now})
      : now = now ?? DateTime.now(),
        lb = state['units'] == 'lb',
        profile = (state['profile'] as Map?) ?? const {},
        weekStart = const [DateTime.monday, DateTime.saturday, DateTime.sunday].contains(state['weekStart'])
            ? state['weekStart'] as int
            : DateTime.monday,
        workouts = [
          for (final s in (state['sessions'] as List?) ?? const [])
            ?Workout.fromJson(s),
        ]..sort((a, b) => b.date.compareTo(a.date)),
        weights = [
          for (final b in (state['bodyweight'] as List?) ?? const [])
            if (b is Map && DateTime.tryParse('${b['d']}') != null && b['kg'] is num)
              (DateTime.parse('${b['d']}'), (b['kg'] as num).toDouble()),
        ]..sort((a, b) => a.$1.compareTo(b.$1));

  final DateTime now;
  final bool lb;
  final Map profile;
  final int weekStart;
  final List<Workout> workouts;
  final List<(DateTime, double)> weights;

  String get unit => lb ? 'lb' : 'kg';

  String mass(double kg) => _num(lb ? kg * _lbPerKg : kg);

  int get weeklyGoal => (profile['goal'] as num?)?.toInt() ?? 4;

  DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  DateTime weekOf(DateTime d) {
    final day = _day(d);
    return day.subtract(Duration(days: (day.weekday - weekStart + 7) % 7));
  }

  List<Workout> since(int days) {
    final from = _day(now).subtract(Duration(days: days - 1));
    return [for (final w in workouts) if (!w.date.isBefore(from)) w];
  }

  int get goalStreak {
    var week = weekOf(now);
    final counts = <DateTime, int>{};
    for (final w in workouts) {
      final k = weekOf(w.date);
      counts[k] = (counts[k] ?? 0) + 1;
    }
    var streak = 0;
    if ((counts[week] ?? 0) < weeklyGoal) week = week.subtract(const Duration(days: 7));
    while ((counts[week] ?? 0) >= weeklyGoal) {
      streak++;
      week = week.subtract(const Duration(days: 7));
    }
    return streak;
  }

  String overview() {
    final out = StringBuffer();
    final name = profile['name'];
    final bday = DateTime.tryParse('${profile['bday'] ?? ''}');
    final age = bday != null
        ? now.year - bday.year - (now.month < bday.month || (now.month == bday.month && now.day < bday.day) ? 1 : 0)
        : profile['born'] is num
            ? now.year - (profile['born'] as num).toInt()
            : (profile['age'] as num?)?.toInt();
    final weight = weights.isNotEmpty ? weights.last.$2 : (profile['w'] as num?)?.toDouble();
    out.writeln([
      if (name is String && name.isNotEmpty) 'Name: $name',
      if (profile['sex'] is String) 'Sex: ${profile['sex']}',
      if (age != null) 'Age: $age',
      if (profile['h'] is num) 'Height: ${_num((profile['h'] as num).toDouble())} cm',
      if (weight != null) 'Body weight: ${mass(weight)} $unit',
    ].join(' · '));
    out.writeln('Units: $unit · Weekly goal: $weeklyGoal workouts');
    final thisWeek = workouts.where((w) => !w.date.isBefore(weekOf(now))).length;
    out.writeln('Workouts: ${workouts.length} in total, ${since(7).length} in the last 7 days, '
        '${since(30).length} in the last 30 days, $thisWeek this week');
    out.writeln('Weeks in a row reaching the goal: $goalStreak');
    if (workouts.isNotEmpty) {
      final last = workouts.first;
      final ago = _day(now).difference(_day(last.date)).inDays;
      out.writeln('Last workout: ${_date(last.date)} (${ago == 0 ? 'today' : ago == 1 ? 'yesterday' : '$ago days ago'})'
          '${last.name == null ? '' : ' · ${last.name}'}');
    }
    return out.toString().trim();
  }

  String listWorkouts({int days = 7, int limit = 20}) {
    final picked = since(days).take(limit).toList();
    if (picked.isEmpty) return 'No workouts in the last $days days.';
    return [for (final w in picked) _workout(w)].join('\n\n');
  }

  String _workout(Workout w) {
    final head = [
      '${_date(w.date)} ${_clock(w.date)}',
      if (w.name != null && w.name!.isNotEmpty) w.name!,
      if (w.seconds > 0) '${(w.seconds / 60).round()} min',
      _count(w.sets, 'set'),
      if (w.volume > 0) 'volume ${mass(w.volume)} $unit',
      if (w.hrAvg != null) 'avg HR ${w.hrAvg}',
      if (w.hrMax != null) 'max HR ${w.hrMax}',
      if (w.kcalActive != null) 'active kcal ${w.kcalActive}',
      if (w.sleep != null) 'sleep ${w.sleep}/5',
      if (w.energy != null) 'energy ${w.energy}/5',
      if (w.stars != null) 'rating ${w.stars}/5',
    ].join(' · ');
    return [head, for (final m in w.moves) '  ${m.name}: ${_sets(m.sets)}'].join('\n');
  }

  String _sets(List<Lift> sets) => sets.map(_set).join(', ');

  String _set(Lift s) {
    final parts = <String>[];
    if (s.km != null && s.km! > 0) parts.add('${_num(lb ? s.km! / 1.609344 : s.km!)} ${lb ? 'mi' : 'km'}');
    if (s.sec != null && s.sec! > 0) parts.add(_duration(s.sec!));
    if (s.reps > 0) parts.add(s.kg > 0 ? '${s.reps}×${mass(s.kg)}' : '${s.reps} reps');
    var text = parts.isEmpty ? '-' : parts.join(' in ');
    if (s.rpe != null) text += ' @RPE ${_num(s.rpe!)}';
    if (s.warmup) text += ' (warm-up)';
    return text;
  }

  List<String> exerciseNames() {
    final seen = <String, DateTime>{};
    for (final w in workouts) {
      for (final m in w.moves) {
        seen.putIfAbsent(m.name, () => w.date);
      }
    }
    return seen.keys.toList();
  }

  String exerciseHistory(String query, {int limit = 20}) {
    final q = query.trim().toLowerCase();
    final names = exerciseNames();
    final exact = names.where((n) => n.toLowerCase() == q).toList();
    final hits = exact.isNotEmpty ? exact : names.where((n) => n.toLowerCase().contains(q)).toList();
    if (hits.isEmpty) return 'No logged exercise matches "$query".';
    if (hits.length > 1) return 'Several exercises match "$query": ${hits.join(', ')}. Ask again with one of these names.';
    final name = hits.single;
    final rows = <String>[];
    for (final w in workouts) {
      for (final m in w.moves) {
        if (m.name != name) continue;
        final best = m.work.fold<Lift?>(null, (a, s) => a == null || s.e1rm > a.e1rm ? s : a);
        rows.add([
          _date(w.date),
          _sets(m.sets),
          if (best != null && best.e1rm > 0) 'est. 1RM ${mass(best.e1rm)} $unit',
          if (m.volume > 0) 'volume ${mass(m.volume)} $unit',
        ].join(' · '));
      }
      if (rows.length >= limit) break;
    }
    return '$name, newest first:\n${rows.join('\n')}';
  }

  String records({int limit = 30}) {
    final best = <String, ({Lift top, DateTime topAt, Lift e1, DateTime e1At, DateTime last})>{};
    for (final w in workouts) {
      for (final m in w.moves) {
        for (final s in m.work) {
          if (s.kg <= 0 || s.reps <= 0) continue;
          final b = best[m.name];
          if (b == null) {
            best[m.name] = (top: s, topAt: w.date, e1: s, e1At: w.date, last: w.date);
            continue;
          }
          best[m.name] = (
            top: s.kg > b.top.kg ? s : b.top,
            topAt: s.kg > b.top.kg ? w.date : b.topAt,
            e1: s.e1rm > b.e1.e1rm ? s : b.e1,
            e1At: s.e1rm > b.e1.e1rm ? w.date : b.e1At,
            last: b.last,
          );
        }
      }
    }
    if (best.isEmpty) return 'No weighted sets logged yet.';
    final rows = best.entries.toList()..sort((a, b) => b.value.last.compareTo(a.value.last));
    return [
      for (final e in rows.take(limit))
        '${e.key}: heaviest ${e.value.top.reps}×${mass(e.value.top.kg)} $unit (${_date(e.value.topAt)}), '
            'best est. 1RM ${mass(e.value.e1.e1rm)} $unit from ${e.value.e1.reps}×${mass(e.value.e1.kg)} (${_date(e.value.e1At)})',
    ].join('\n');
  }

  String weeks({int count = 8}) {
    final first = weekOf(now).subtract(Duration(days: 7 * (count - 1)));
    final rows = <String>[];
    for (var i = count - 1; i >= 0; i--) {
      final start = first.add(Duration(days: 7 * i));
      final end = start.add(const Duration(days: 7));
      final inWeek = [for (final w in workouts) if (!w.date.isBefore(start) && w.date.isBefore(end)) w];
      final muscles = <String, int>{};
      for (final w in inWeek) {
        for (final m in w.moves) {
          if (m.muscle.isEmpty || m.work.isEmpty) continue;
          muscles[m.muscle] = (muscles[m.muscle] ?? 0) + m.work.length;
        }
      }
      final top = (muscles.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).take(4);
      rows.add([
        'Week of ${_date(start)}',
        _count(inWeek.length, 'workout'),
        '${(inWeek.fold(0, (a, w) => a + w.seconds) / 60).round()} min',
        _count(inWeek.fold(0, (a, w) => a + w.sets), 'set'),
        'volume ${mass(inWeek.fold(0.0, (a, w) => a + w.volume))} $unit',
        if (top.isNotEmpty) 'most sets: ${top.map((e) => '${e.key} ${e.value}').join(', ')}',
      ].join(' · '));
    }
    return rows.join('\n');
  }

  String bodyWeight({int days = 90}) {
    final from = _day(now).subtract(Duration(days: days - 1));
    final picked = [for (final e in weights) if (!e.$1.isBefore(from)) e];
    if (picked.isEmpty) return 'No body weight logged in the last $days days.';
    final change = picked.last.$2 - picked.first.$2;
    return [
      for (final e in picked) '${_date(e.$1)}: ${mass(e.$2)} $unit',
      if (picked.length > 1) 'Change: ${change >= 0 ? '+' : '-'}${mass(change.abs())} $unit',
    ].join('\n');
  }

  static String _count(int n, String word) => '$n $word${n == 1 ? '' : 's'}';

  static String _two(int n) => n.toString().padLeft(2, '0');

  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  static String _date(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)} ${_days[d.weekday - 1]}';

  static String _clock(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

  static String _duration(int sec) {
    final h = sec ~/ 3600, m = sec % 3600 ~/ 60, s = sec % 60;
    return h > 0 ? '$h:${_two(m)}:${_two(s)}' : '$m:${_two(s)}';
  }

  static String _num(double v) {
    final r = (v * 10).round() / 10;
    return r == r.roundToDouble() ? '${r.round()}' : r.toStringAsFixed(1);
  }
}
