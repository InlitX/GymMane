part of 'fit_state.dart';

mixin HealthState on FitCore, LibraryState, SettingsState, StatsState {
  static const healthDays = 30;

  final Set<HealthMetric> healthShown = {};
  final List<HealthMetric> healthPinned = [];
  Set<HealthMetric> healthGranted = {};
  final Set<HealthMetric> healthFailed = {};
  final Map<HealthMetric, Map<String, List<double>>> healthByDay = {};
  Future<void>? _healthRunning;
  bool hcWeights = false;
  bool hcHeart = false;
  bool hcWrite = false;
  bool hcWorkouts = false;
  final Set<int> hcSeenWeights = {};
  final Set<int> hcSeenWorkouts = {};

  static const hcWorkoutKinds = [
    'outdoor-run',
    'running',
    'outdoor-walk',
    'outdoor-hike',
    'outdoor-cycling',
    'cycling',
    'rowing',
    'rowing',
    'elliptical',
    'stair-climber',
    'stair-climber',
    'swim',
    'swim',
    'climbing',
    'football',
    'basketball',
    'volleyball',
    'tennis',
    'padel',
    'badminton',
    'squash',
    'table-tennis',
    'handball',
    'rugby',
    'boxing',
    'martial-arts',
    'skiing',
    'surfing',
    'dance',
    'golf',
    'jump-rope',
  ];

  static const hcOtherKind = 31;
  static const hcStrengthKind = 32;

  final Map<int, int> hcRoutes = {};
  final List<({DateTime start, int seconds})> hcUnnamed = [];
  String hcOther = '';

  Future<bool> setHcWrite(bool on) async {
    if (on && !(await HealthMetrics.grantedKeys()).contains('writeWorkouts')) {
      await HealthMetrics.requestKeys(['writeWorkouts']);
      if (!(await HealthMetrics.grantedKeys()).contains('writeWorkouts')) {
        notifyListeners();
        return false;
      }
    }
    hcWrite = on;
    _persist();
    notifyListeners();
    if (on) _backfillWorkouts();
    return true;
  }

  bool _backfilling = false;

  Future<void> _backfillWorkouts() async {
    if (_backfilling) return;
    _backfilling = true;
    try {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      final since = DateTime.now().subtract(const Duration(days: 30));
      for (final s in sessions.where((s) => s.date.isAfter(since)).toList()) {
        if (!hcWrite) break;
        await _sendWorkout(s);
      }
    } finally {
      _backfilling = false;
    }
  }

  static String healthWorkoutId(LoggedSession s) => 'gymmane-${s.date.millisecondsSinceEpoch}';

  String healthWorkoutType(LoggedSession s) {
    if (s.exercises.isEmpty || s.exercises.any((e) => countsForMuscles(e.id))) return 'strength';
    final id = s.exercises.first.id.toLowerCase();
    if (kSportIcons.containsKey(id)) return id;
    bool has(List<String> words) => words.any(id.contains);
    if (has(['treadmill'])) return 'treadmill';
    if (has(['run', 'jog', 'sprint'])) return 'running';
    if (has(['walk', 'hike'])) return 'walking';
    if (has(['stationary', 'spin', 'assault', 'air-bike', 'airbike'])) return 'stationaryBike';
    if (has(['bike', 'cycl'])) return 'biking';
    if (has(['row'])) return 'rowing';
    if (has(['elliptical'])) return 'elliptical';
    if (has(['stair', 'step-mill', 'stepmill'])) return 'stairs';
    if (has(['swim'])) return 'swimming';
    return 'other';
  }

  String healthWorkoutNotes(LoggedSession s) {
    final text = s.exercises.map((e) => t.catalogName(e.id, e.name)).join(' · ');
    return text.length > 500 ? '${text.substring(0, 497)}…' : text;
  }

  static String healthSegmentKind(String name) {
    final n = ' ${name.toLowerCase().replaceAll(RegExp(r'[-_]'), ' ')} ';
    bool has(List<String> words) => words.any(n.contains);
    if (has(['stretch'])) return 'unknown';
    if (has(['deadlift'])) return 'deadlift';
    if (has(['hip thrust', 'glute bridge'])) return 'hipThrust';
    if (has(['leg press'])) return 'legPress';
    if (has(['leg curl', 'hamstring curl', 'nordic'])) return 'legCurl';
    if (has(['leg extension'])) return 'legExtension';
    if (has(['leg raise', 'knee raise'])) return 'legRaise';
    if (has(['lunge', 'split squat'])) return 'lunge';
    if (has(['squat thrust', 'burpee'])) return 'burpee';
    if (has(['squat'])) return 'squat';
    if (has(['bench press', 'chest press', 'floor press'])) return 'benchPress';
    if (has(['pulldown', 'pull down'])) return 'latPullDown';
    if (has(['pull up', 'pullup', 'chin up', 'chinup'])) return 'pullUp';
    if (has(['tricep']) && has(['extension', 'pushdown', 'skull'])) {
      return has(['single arm', 'one arm']) ? 'singleArmTricepsExtension' : 'doubleArmTricepsExtension';
    }
    if (has(['lateral raise'])) return has(['dumbbell']) ? 'dumbbellLateralRaise' : 'lateralRaise';
    if (has(['front raise'])) return has(['dumbbell']) ? 'dumbbellFrontRaise' : 'frontRaise';
    if (has([' curl'])) return 'armCurl';
    if (has(['shoulder press', 'overhead press', 'military press', 'arnold press', 'push press'])) {
      return has(['barbell']) ? 'barbellShoulderPress' : 'shoulderPress';
    }
    if (has(['dumbbell row'])) return 'dumbbellRow';
    if (has(['plank'])) return 'plank';
    if (has(['crunch'])) return 'crunch';
    if (has(['sit up', 'situp'])) return 'sitUp';
    if (has(['kettlebell swing'])) return 'kettlebellSwing';
    if (has(['back extension', 'hyperextension'])) return 'backExtension';
    if (has(['mountain climber'])) return 'mountainClimber';
    if (has(['jumping jack'])) return 'jumpingJack';
    if (has(['jump rope'])) return 'jumpRope';
    if (has(['ball slam', 'slam ball'])) return 'ballSlam';
    return 'weightlifting';
  }

  List<Map<String, Object>> healthWorkoutSegments(LoggedSession s) {
    if (healthWorkoutType(s) != 'strength') return const [];
    final done = s.exercises.where((e) => e.sets.isNotEmpty).toList();
    final total = done.fold<int>(0, (n, e) => n + e.sets.length);
    final start = s.day.millisecondsSinceEpoch;
    final span = s.date.millisecondsSinceEpoch - start;
    if (total == 0 || span <= 0) return const [];
    final out = <Map<String, Object>>[];
    var count = 0;
    for (final e in done) {
      final from = start + span * count ~/ total;
      count += e.sets.length;
      final to = start + span * count ~/ total;
      if (to <= from) continue;
      final reps = e.sets.fold<int>(0, (n, x) => n + (x.sided ? x.left! + x.right! : x.reps));
      out.add({
        'start': from,
        'end': to,
        'type': countsForMuscles(e.id) ? healthSegmentKind(exerciseById(e.id)?.name ?? e.name) : 'unknown',
        'reps': reps,
      });
    }
    return out;
  }

  bool isWatchImport(LoggedSession s) =>
      s.routineId == null &&
      (s.bare ||
          s.name == null &&
              s.exercises.length == 1 &&
              s.exercises.single.sets.length == 1 &&
              s.exercises.single.sets.single.sec == s.durationSec) &&
      hcSeenWorkouts.contains(s.day.millisecondsSinceEpoch ~/ 60000);

  Future<bool> _sendWorkout(LoggedSession s) async {
    if (!hcWrite || s.durationSec <= 0 || isWatchImport(s)) return false;
    final title = s.name?.trim().isNotEmpty == true ? s.name!.trim() : t.healthWorkoutTitle;
    return HealthMetrics.writeWorkout(
      id: healthWorkoutId(s),
      start: s.day,
      end: s.date,
      type: healthWorkoutType(s),
      title: title,
      notes: healthWorkoutNotes(s),
      segments: healthWorkoutSegments(s),
    );
  }

  @override
  void healthSave(LoggedSession s) {
    if (hcWrite) _sendWorkout(s);
  }

  @override
  void healthForget(LoggedSession s) {
    if (hcWrite) HealthMetrics.deleteWorkout(healthWorkoutId(s));
  }

  Future<bool> setHcWeights(bool on) async {
    if (on && !(await HealthMetrics.grantedKeys()).contains('weight')) {
      await HealthMetrics.requestKeys(['weight']);
      if (!(await HealthMetrics.grantedKeys()).contains('weight')) {
        notifyListeners();
        return false;
      }
    }
    hcWeights = on;
    _persist();
    notifyListeners();
    if (on) refreshHealth();
    return true;
  }

  Future<bool> setHcWorkouts(bool on) async {
    if (on && !(await HealthMetrics.grantedKeys()).contains('workouts')) {
      await HealthMetrics.requestKeys(['workouts']);
      if (!(await HealthMetrics.grantedKeys()).contains('workouts')) {
        notifyListeners();
        return false;
      }
    }
    hcWorkouts = on;
    _persist();
    notifyListeners();
    if (on) refreshHealth();
    return true;
  }

  @override
  void dropWatchTwin(LoggedSession s) {
    sessions.removeWhere((x) {
      if (identical(x, s) || !x.bare || !isWatchImport(x)) return false;
      if (_shared(x.day, x.date, s) <= x.durationSec ~/ 2) return false;
      s.hrAvg ??= x.hrAvg;
      s.hrMax ??= x.hrMax;
      return true;
    });
  }

  int _shared(DateTime start, DateTime end, LoggedSession s) {
    final from = s.day.isAfter(start) ? s.day : start;
    final to = s.date.isBefore(end) ? s.date : end;
    return to.difference(from).inSeconds;
  }

  int importWatchWorkouts(List<List<double>> rows) {
    var added = 0;
    hcUnnamed.clear();
    for (final r in rows) {
      if (r.length < 3) continue;
      final kind = r[2].round();
      final other = kind == hcOtherKind;
      final strength = kind == hcStrengthKind;
      if (strength && sessionOpen) continue;
      if (!other && !strength && (kind < 0 || kind >= hcWorkoutKinds.length)) continue;
      if (r.length > 3 && r[3] > 0) hcRoutes[r[0].round() ~/ 60000] = r[1].round() ~/ 60000;
      if (other && hcOther == 'skip') continue;
      final ex = strength ? null : exerciseById(other ? 'jump-rope' : hcWorkoutKinds[kind]);
      final start = DateTime.fromMillisecondsSinceEpoch(r[0].round());
      final seconds = (r[1] - r[0]) ~/ 1000;
      final end = start.add(Duration(seconds: seconds));
      if ((ex == null && !strength) || seconds < 180 || seconds > 24 * 3600) continue;
      final key = r[0].round() ~/ 60000;
      if (hcSeenWorkouts.contains(key)) continue;
      if (sessions.any((s) => _shared(start, end, s) > seconds ~/ 2)) continue;
      if (other && hcOther.isEmpty) {
        hcUnnamed.add((start: start, seconds: seconds));
        continue;
      }
      hcSeenWorkouts.add(key);
      sessions.add(LoggedSession(end, seconds, [
        if (ex != null) LoggedExercise(ex.id, ex.name, ex.primary, [LoggedSet(0, 0, sec: seconds)]),
      ]));
      added++;
    }
    if (added > 0) sessions.sort((a, b) => a.date.compareTo(b.date));
    return added;
  }

  Future<void> setHcOther(String answer) async {
    hcOther = answer;
    final rows = [
      for (final w in hcUnnamed)
        [
          w.start.millisecondsSinceEpoch.toDouble(),
          w.start.add(Duration(seconds: w.seconds)).millisecondsSinceEpoch.toDouble(),
          hcOtherKind.toDouble(),
        ],
    ];
    importWatchWorkouts(rows);
    _persist();
    notifyListeners();
    if (rows.isEmpty) await refreshHealth();
  }

  bool hasWatchRoute(LoggedSession s) {
    final from = s.day.millisecondsSinceEpoch ~/ 60000, to = s.date.millisecondsSinceEpoch ~/ 60000;
    return hcWorkouts &&
        s.route == null &&
        hcRoutes.entries.any((e) => math.min(to, e.value) - math.max(from, e.key) > (to - from) / 2);
  }

  Future<bool> pullWatchRoute(LoggedSession s, {bool ask = true}) async {
    final rows = await HealthMetrics.workoutRoute(s.day, s.date, ask: ask);
    return rows != null && applyWatchRoute(s, rows);
  }

  bool applyWatchRoute(LoggedSession s, List<List<double>> rows) {
    final built = RouteTrack.fromSamples([
      for (final r in rows)
        RouteSample(r[1], r[2],
            time: DateTime.fromMillisecondsSinceEpoch(r[0].round()), ele: r[3].isFinite ? r[3] : null),
    ]);
    if (built == null || s.route != null) return false;
    attachRoute(
        s,
        ParsedSession(s.date, s.durationSec, route: built.track)
          ..exercises.add(ParsedExercise('', null)..sets.add(ParsedSet(0, 0, km: _round3(built.meters / 1000)))));
    return s.route != null;
  }

  Future<bool> setHcHeart(bool on) async {
    if (on && !(await HealthMetrics.grantedKeys()).contains('workoutHr')) {
      await HealthMetrics.requestKeys(['workoutHr']);
      if (!(await HealthMetrics.grantedKeys()).contains('workoutHr')) {
        notifyListeners();
        return false;
      }
    }
    hcHeart = on;
    _persist();
    notifyListeners();
    if (on) refreshHealth();
    return true;
  }

  bool importWeighIns(List<List<double>> rows) {
    var added = false;
    for (final r in rows) {
      final at = DateTime.fromMillisecondsSinceEpoch(r[0].round());
      final kg = r[1];
      final key = r[0].round() ~/ 60000;
      if (!kg.isFinite || kg < 20 || kg > 400 || !hcSeenWeights.add(key)) continue;
      final dup = bodyweight.any((b) => (b.date.difference(at).inMinutes).abs() <= 120 && (b.kg - kg).abs() < 0.06);
      if (dup) continue;
      bodyweight.add(BodyweightEntry(at, (kg * 100).round() / 100));
      added = true;
    }
    if (added) bodyweight.sort((a, b) => a.date.compareTo(b.date));
    return added;
  }

  bool applyWorkoutHeart(LoggedSession s, List<List<double>> samples) {
    final start = s.day.millisecondsSinceEpoch, end = s.date.millisecondsSinceEpoch;
    final bpm = [
      for (final r in samples)
        if (r[0] >= start && r[0] <= end && r[1] > 30 && r[1] < 240) r[1],
    ];
    if (bpm.length < 3) return false;
    s.hrAvg = (bpm.reduce((a, b) => a + b) / bpm.length).round();
    s.hrMax = bpm.reduce((a, b) => a > b ? a : b).round();
    return true;
  }

  Future<void> syncHealthExtras() async {
    if (!hcWeights && !hcHeart && !hcWorkouts) return;
    final keys = await HealthMetrics.grantedKeys();
    final now = DateTime.now();
    var dirty = false;
    if (hcWeights && keys.contains('weight')) {
      final rows = await HealthMetrics.readKey('weight', now.subtract(const Duration(days: 30)), now);
      if (rows != null && importWeighIns(rows)) dirty = true;
    }
    if (hcWorkouts && keys.contains('workouts')) {
      final rows = await HealthMetrics.readKey('workouts', now.subtract(const Duration(days: 30)), now);
      if (rows != null) {
        final known = hcRoutes.length, waiting = hcUnnamed.length;
        if (importWatchWorkouts(rows) > 0 || hcRoutes.length != known || hcUnnamed.length != waiting) dirty = true;
      }
      if (routesOn && keys.contains('workoutRoutes')) {
        final since = now.subtract(const Duration(days: 30));
        for (final s in sessions.where((s) => s.date.isAfter(since) && hasWatchRoute(s)).toList()) {
          await pullWatchRoute(s, ask: false);
        }
      }
    }
    if (hcHeart && keys.contains('workoutHr')) {
      final since = now.subtract(const Duration(days: 2));
      for (final s in sessions.where((s) => s.hrAvg == null && s.date.isAfter(since)).toList()) {
        final rows = await HealthMetrics.readKey('workoutHr', s.day, s.date);
        if (rows != null && applyWorkoutHeart(s, rows)) dirty = true;
      }
    }
    if (!dirty) return;
    _persist();
    notifyListeners();
  }

  List<HealthMetric> get healthMetrics => [for (final m in HealthMetric.values) if (healthShown.contains(m)) m];

  List<HealthMetric> get healthTop {
    final pinned = [for (final m in healthPinned) if (healthShown.contains(m)) m];
    if (pinned.isNotEmpty) return pinned;
    const preferred = [HealthMetric.sleep, HealthMetric.restingHr, HealthMetric.activeKcal];
    return [
      ...[for (final m in preferred) if (healthShown.contains(m)) m],
      ...[for (final m in healthMetrics) if (!preferred.contains(m)) m],
    ].take(3).toList();
  }

  void toggleHealthPin(HealthMetric m) {
    final current = healthTop;
    healthPinned
      ..clear()
      ..addAll(current);
    if (healthPinned.contains(m)) {
      if (healthPinned.length > 1) healthPinned.remove(m);
    } else {
      if (healthPinned.length >= 3) healthPinned.removeAt(0);
      healthPinned.add(m);
    }
    _persist();
    notifyListeners();
  }

  Future<bool> allowAllHealth() async {
    final missing = [for (final m in HealthMetric.offered) if (!healthGranted.contains(m)) m.name];
    if (!(await HealthMetrics.grantedKeys()).contains('steps')) missing.add('steps');
    if (missing.isNotEmpty) {
      await HealthMetrics.requestKeys(missing);
      healthGranted = await HealthMetrics.granted();
    }
    if ((await HealthMetrics.grantedKeys()).contains('steps')) await stepsAllowed();
    final now = [for (final m in HealthMetric.values) if (healthGranted.contains(m)) m];
    if (now.isEmpty) {
      notifyListeners();
      return false;
    }
    healthShown.addAll(now);
    _persist();
    notifyListeners();
    await _healthRunning;
    await refreshHealth();
    return now.length >= HealthMetric.offered.length;
  }

  void loadHealth(Map<String, dynamic>? j) {
    hcWeights = j?['w'] == true;
    hcHeart = j?['hr'] == true;
    hcWrite = j?['wo'] == true;
    hcWorkouts = j?['imp'] == true;
    hcOther = j?['other'] as String? ?? '';
    hcUnnamed.clear();
    hcRoutes.clear();
    ((j?['routes'] as Map?) ?? const {}).forEach((k, v) {
      final from = int.tryParse('$k');
      if (from != null && v is num) hcRoutes[from] = v.toInt();
    });
    hcSeenWorkouts
      ..clear()
      ..addAll([for (final k in (j?['seenWo'] as List?) ?? const []) if (k is num) k.toInt()]);
    hcSeenWeights
      ..clear()
      ..addAll([for (final k in (j?['seen'] as List?) ?? const []) if (k is num) k.toInt()]);
    final byName = HealthMetric.values.asNameMap();
    healthShown
      ..clear()
      ..addAll([for (final k in (j?['on'] as List?) ?? const []) ?byName[k]]);
    healthPinned
      ..clear()
      ..addAll([for (final k in (j?['pin'] as List?) ?? const []) ?byName[k]]);
    healthByDay.clear();
    ((j?['days'] as Map?) ?? const {}).forEach((k, v) {
      final m = byName[k];
      if (m == null || v is! Map) return;
      healthByDay[m] = v.map((d, xs) => MapEntry(d as String, [for (final x in xs as List) (x as num).toDouble()]));
    });
  }

  Map<String, dynamic> healthJson() => {
        if (healthShown.isNotEmpty) 'on': [for (final m in healthMetrics) m.name],
        if (healthPinned.isNotEmpty) 'pin': [for (final m in healthPinned) m.name],
        if (healthByDay.isNotEmpty) 'days': {for (final e in healthByDay.entries) e.key.name: e.value},
        if (hcWeights) 'w': true,
        if (hcHeart) 'hr': true,
        if (hcWrite) 'wo': true,
        if (hcWorkouts) 'imp': true,
        if (hcOther.isNotEmpty) 'other': hcOther,
        if (hcRoutes.isNotEmpty) 'routes': {for (final k in ([...hcRoutes.keys]..sort()).reversed.take(200)) '$k': hcRoutes[k]},
        if (hcSeenWorkouts.isNotEmpty) 'seenWo': [...hcSeenWorkouts.toList()..sort()].reversed.take(400).toList(),
        if (hcSeenWeights.isNotEmpty) 'seen': [...hcSeenWeights.toList()..sort()].reversed.take(400).toList(),
      };

  Iterable<BodyMeasure> get _handPressure => measures.where((m) => m.key == 'bp' && m.low != null);

  List<double>? healthOnDay(HealthMetric m, DateTime day) {
    final key = HealthMetrics.dayKey(day);
    final synced = healthByDay[m]?[key];
    if (m != HealthMetric.bloodPressure) return synced;
    final readings = [
      for (final b in _handPressure)
        if (HealthMetrics.dayKey(b.date) == key) [b.value, b.low!],
      if (synced != null && synced.length > 1) synced,
    ];
    if (readings.isEmpty) return synced;
    return [
      for (var i = 0; i < 2; i++) readings.fold(0.0, (s, r) => s + r[i]) / readings.length,
    ];
  }

  ({DateTime day, List<double> values})? healthLatest(HealthMetric m) {
    final keys = {
      ...?healthByDay[m]?.keys,
      if (m == HealthMetric.bloodPressure)
        for (final b in _handPressure) HealthMetrics.dayKey(b.date),
    };
    if (keys.isEmpty) return null;
    final key = keys.reduce((a, b) => a.compareTo(b) >= 0 ? a : b);
    final day = DateTime.parse(key);
    return (day: day, values: healthOnDay(m, day)!);
  }

  List<DateTime> healthLastDays(int n) {
    final now = DateTime.now();
    return [for (var i = n - 1; i >= 0; i--) DateTime(now.year, now.month, now.day - i)];
  }

  List<double?> healthSeries(HealthMetric m, int n) =>
      [for (final d in healthLastDays(n)) healthOnDay(m, d)?.first];

  Future<void> refreshHealth() => _healthRunning ??= () async {
        await _syncHealth();
        await syncHealthExtras();
      }()
          .whenComplete(() => _healthRunning = null);

  Future<void> _syncHealth() async {
    if (healthShown.isEmpty) return;
    final granted = await HealthMetrics.granted();
    var dirty = !setEquals(granted, healthGranted);
    healthGranted = granted;
    final now = DateTime.now();
    final from = DateTime(now.year, now.month, now.day - healthDays + 1);
    final to = DateTime(now.year, now.month, now.day + 1);
    for (final m in healthMetrics) {
      if (!granted.contains(m)) continue;
      final rows = await HealthMetrics.read(m, from, to);
      if (rows == null) {
        dirty |= healthFailed.add(m);
        continue;
      }
      dirty |= healthFailed.remove(m);
      final days = HealthMetrics.byDay(m, rows);
      if (_sameDays(healthByDay[m], days)) continue;
      healthByDay[m] = days;
      dirty = true;
    }
    if (!dirty) return;
    _persist();
    notifyListeners();
  }

  static bool _sameDays(Map<String, List<double>>? a, Map<String, List<double>> b) {
    if (a == null || a.length != b.length) return false;
    for (final e in b.entries) {
      final o = a[e.key];
      if (o == null || !listEquals(o, e.value)) return false;
    }
    return true;
  }

  Future<bool> setHealthMetric(HealthMetric m, bool on) async {
    if (on && !healthGranted.contains(m)) {
      final ok = await HealthMetrics.request([m]);
      healthGranted = await HealthMetrics.granted();
      if (!ok && !healthGranted.contains(m)) {
        notifyListeners();
        return false;
      }
    }
    if (on) {
      healthShown.add(m);
    } else {
      healthShown.remove(m);
      healthByDay.remove(m);
    }
    _persist();
    notifyListeners();
    if (on) {
      await _healthRunning;
      await refreshHealth();
    }
    return true;
  }
}
