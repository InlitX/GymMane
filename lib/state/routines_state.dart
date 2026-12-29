part of 'fit_state.dart';

const int kDefaultRoutineSets = 3;

mixin RoutinesState on FitCore, LibraryState, StatsState {
  String? activeRoutineId;
  int _routineSeq = 0;
  final List<SavedPlan> savedPlans = [];
  String currentPlanId = '';

  SavedPlan _snapshot(String id, String name) => SavedPlan(
        id,
        name,
        Map.of(weeklyPlan),
        {for (final e in planExtras.entries) e.key: List.of(e.value)},
        multi: multiPlan,
      );

  List<SavedPlan> get savedPlansLive => [
        for (final p in savedPlans) p.id == currentPlanId ? _snapshot(p.id, p.name) : p,
      ];

  void _storeCurrentPlan() {
    final i = savedPlans.indexWhere((p) => p.id == currentPlanId);
    if (i >= 0) savedPlans[i] = _snapshot(currentPlanId, savedPlans[i].name);
  }

  void savePlanAs(String name, {bool empty = false}) {
    final n = name.trim();
    if (n.isEmpty) return;
    _storeCurrentPlan();
    if (empty && currentPlanId.isEmpty && weeklyPlan.isNotEmpty) {
      final mine = 'p${DateTime.now().microsecondsSinceEpoch}-${_routineSeq++}';
      savedPlans.add(_snapshot(mine, t.planMine));
    }
    final id = 'p${DateTime.now().microsecondsSinceEpoch}-${_routineSeq++}';
    if (empty) {
      weeklyPlan.clear();
      planExtras.clear();
    }
    savedPlans.add(_snapshot(id, n));
    currentPlanId = id;
    _planChanged();
  }

  void switchPlan(String id) {
    if (id == currentPlanId) return;
    final i = savedPlans.indexWhere((p) => p.id == id);
    if (i < 0) return;
    _storeCurrentPlan();
    final p = savedPlans[i];
    weeklyPlan
      ..clear()
      ..addAll(p.week);
    planExtras
      ..clear()
      ..addAll({for (final e in p.extras.entries) e.key: List.of(e.value)});
    multiPlan = p.multi;
    currentPlanId = id;
    _planChanged();
  }

  void renamePlan(String id, String name) {
    final n = name.trim();
    final i = savedPlans.indexWhere((p) => p.id == id);
    if (i < 0 || n.isEmpty) return;
    savedPlans[i].name = n;
    _persist();
    notifyListeners();
  }

  void deletePlan(String id) {
    savedPlans.removeWhere((p) => p.id == id);
    if (currentPlanId == id) currentPlanId = '';
    _persist();
    notifyListeners();
  }

  void goRoutines() => pushRoute('routines');

  void goAiPlan() => pushRoute('ai-plan');

  void backFromAiPlan() => popRoute(fallback: 'routines');

  void backFromRoutines() => popRoute();

  Routine? _routine(String id) {
    for (final r in routines) {
      if (r.id == id) return r;
    }
    return null;
  }

  Routine? get activeRoutine => activeRoutineId == null ? null : _routine(activeRoutineId!);

  Map<String, double> routineMuscleSets(Routine r) {
    final out = <String, double>{};
    for (final (:slot, :ex) in routineSlots(r)) {
      if (!countsForMuscles(ex.id)) continue;
      final n = routineSets(r, slot).toDouble();
      out[ex.primary] = (out[ex.primary] ?? 0) + n;
      for (final m in ex.secondary) {
        out[m] = (out[m] ?? 0) + n / 2;
      }
    }
    return out;
  }

  List<({Routine routine, double times})> get planWeekRoutines {
    final times = <Routine, double>{};
    if (rotating) {
      final steps = rotationSteps;
      final training = [for (final s in steps) ?rotationStepRoutine(s)];
      final perWeek = training.length < steps.length
          ? training.length * 7 / steps.length
          : profile.weeklyGoal.clamp(1, 7).toDouble();
      for (final r in training) {
        times[r] = (times[r] ?? 0) + perWeek / training.length;
      }
    } else {
      for (var d = 1; d <= 7; d++) {
        for (final id in planIdsOn(d)) {
          if (routineById(id) case final r?) times[r] = (times[r] ?? 0) + 1;
        }
      }
    }
    return [for (final e in times.entries) (routine: e.key, times: e.value)];
  }

  List<PlanMuscle> get planMuscles {
    final sets = <String, double>{};
    for (final (:routine, :times) in planWeekRoutines) {
      routineMuscleSets(routine).forEach((id, n) => sets[id] = (sets[id] ?? 0) + n * times);
    }
    if (sets.isEmpty) return const [];
    double part(PlanMuscle m) => m.target <= 0 ? double.infinity : m.sets / m.target;
    return [
      for (final m in kMuscles)
        if ((sets[m.id] ?? 0) > 0 || muscleGoalWeek(m.id) > 0)
          (
            id: m.id,
            sets: sets[m.id] ?? 0,
            target: muscleGoalWeek(m.id).toDouble(),
            short: (sets[m.id] ?? 0) < muscleGoalWeek(m.id) / 2,
          ),
    ]..sort((a, b) => part(a).compareTo(part(b)));
  }

  List<({String name, double sets})> planMuscleSources(String muscle) => [
        for (final (:routine, :times) in planWeekRoutines)
          if ((routineMuscleSets(routine)[muscle] ?? 0) * times case final n when n > 0)
            (name: routineTitle(routine), sets: n),
      ]..sort((a, b) => b.sets.compareTo(a.sets));

  List<Exercise> routineExercises(Routine r) => [for (final s in routineSlots(r)) s.ex];

  List<({String slot, Exercise ex})> routineSlots(Routine r) => [
        for (final slot in r.exerciseIds)
          if (exerciseById(slotExercise(slot)) case final ex?) (slot: slot, ex: ex),
      ];

  Routine? get todayRoutine => routineOn(todayDate());

  DateTime? lastDoneOf(String routineId) {
    DateTime? last;
    for (final s in sessions) {
      if (s.routineId == routineId && (last == null || s.date.isAfter(last))) last = s.date;
    }
    return last;
  }

  int? daysSinceDone(String routineId) {
    final last = lastDoneOf(routineId);
    if (last == null) return null;
    return daysBetween(dayOf(last), todayDate());
  }

  List<Routine> get activeRoutines => [for (final r in routines) if (!r.archived) r];

  List<Routine> get archivedRoutines => [for (final r in routines) if (r.archived) r];

  bool showArchivedRoutines = false;

  final Set<String> collapsedGroups = {};

  final List<String> groupNames = [];

  void _syncGroupNames() {
    final order = routineGroups;
    final rest = [for (final g in groupNames) if (!order.contains(g)) g];
    groupNames
      ..clear()
      ..addAll(order)
      ..addAll(rest);
  }

  void toggleGroupCollapsed(String group) {
    if (!collapsedGroups.remove(group)) collapsedGroups.add(group);
    _persist();
    notifyListeners();
  }

  void moveGroup(String group, int by) {
    final order = routineGroups;
    final from = order.indexOf(group);
    final to = from + by;
    if (from < 0 || to < 0 || to >= order.length) return;
    order.insert(to, order.removeAt(from));
    final hidden = [for (final g in groupNames) if (!order.contains(g)) g];
    groupNames
      ..clear()
      ..addAll(order)
      ..addAll(hidden);
    final rank = {for (var i = 0; i < order.length; i++) order[i]: i};
    final grouped = [for (final r in routines) if (rank.containsKey(r.group)) r]
      ..sort((a, b) => rank[a.group]!.compareTo(rank[b.group]!));
    final rest = [for (final r in routines) if (!rank.containsKey(r.group)) r];
    routines
      ..clear()
      ..addAll(grouped)
      ..addAll(rest);
    _persist();
    notifyListeners();
  }

  void toggleArchivedRoutines() {
    showArchivedRoutines = !showArchivedRoutines;
    notifyListeners();
  }

  VoidCallback? archiveRoutine(String id, bool on) {
    final r = _routine(id);
    if (r == null || r.archived == on) return null;
    final week = {...weeklyPlan};
    final extras = {for (final e in planExtras.entries) e.key: [...e.value]};
    final moves = {for (final e in planMoves.entries) e.key: [...e.value]};
    final rotation = [...rotationIds];
    final next = rotationNextId;
    r.archived = on;
    if (on) _unplanRoutine(id);
    _persist();
    syncTrainReminder();
    notifyListeners();
    if (!on) return null;
    return () {
      r.archived = false;
      weeklyPlan
        ..clear()
        ..addAll(week);
      planExtras
        ..clear()
        ..addAll(extras);
      planMoves
        ..clear()
        ..addAll(moves);
      rotationIds
        ..clear()
        ..addAll(rotation);
      rotationNextId = next;
      _persist();
      syncTrainReminder();
      notifyListeners();
    };
  }

  List<Routine> get routinesByLastDone {
    final active = activeRoutines;
    final last = {for (final r in active) r.id: lastDoneOf(r.id)};
    final order = {for (final (i, r) in active.indexed) r.id: i};
    return [...active]..sort((a, b) {
        final la = last[a.id], lb = last[b.id];
        if (la != null && lb != null && la != lb) return lb.compareTo(la);
        if ((la == null) != (lb == null)) return la == null ? 1 : -1;
        return order[a.id]!.compareTo(order[b.id]!);
      });
  }

  List<String> planIdsOn(int weekday) => [
        ?weeklyPlan[weekday],
        if (multiPlan) ...?planExtras[weekday],
      ];

  static String _moveKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  List<String> planIdsFor(DateTime day) {
    final key = _dayKey(day);
    return planMoves[_moveKey(key)] ?? planIdsOn(key.weekday);
  }

  bool movedOn(DateTime day) => planMoves.containsKey(_moveKey(_dayKey(day)));

  Routine? routineById(String id) => _routine(id);

  @override
  bool get rotating => rotation && rotationRoutines.isNotEmpty;

  List<Routine> get rotationRoutines {
    final out = <Routine>[];
    for (final id in rotationIds) {
      final r = _stepRoutine(id);
      if (r != null && !out.contains(r)) out.add(r);
    }
    return out;
  }

  static bool isRestStep(String id) => id.startsWith('rest-');

  static String routineOfStep(String step) {
    final i = step.lastIndexOf('#');
    return i < 0 ? step : step.substring(0, i);
  }

  Routine? _stepRoutine(String step) => isRestStep(step) ? null : _routine(routineOfStep(step));

  Routine? rotationStepRoutine(String step) => _stepRoutine(step);

  bool inRotation(String routineId) => rotationIds.any((s) => routineOfStep(s) == routineId);

  List<String> get rotationSteps => [
        for (final id in rotationIds)
          if (isRestStep(id) || _stepRoutine(id) != null) id,
      ];

  ({int index, DateTime? rest}) get _rotationCursor {
    final steps = rotationSteps;
    if (rotationRoutines.isEmpty) return (index: 0, rest: null);
    var i = steps.indexOf(rotationNextId);
    if (i < 0) i = 0;
    if (!isRestStep(steps[i])) return (index: i, rest: null);
    final today = todayDate();
    var day = _dayKey(rotationRestDay ?? today);
    while (isRestStep(steps[i]) && day.isBefore(today)) {
      i = (i + 1) % steps.length;
      day = shiftDays(day, 1);
    }
    return (index: i, rest: isRestStep(steps[i]) ? day : null);
  }

  Routine? get rotationNext {
    if (rotationRoutines.isEmpty) return null;
    final c = _rotationCursor;
    return c.rest == null ? _stepRoutine(rotationSteps[c.index]) : null;
  }

  Routine? get rotationUpcoming {
    final steps = rotationSteps;
    if (rotationRoutines.isEmpty) return null;
    var i = _rotationCursor.index;
    while (isRestStep(steps[i])) {
      i = (i + 1) % steps.length;
    }
    return _stepRoutine(steps[i]);
  }

  int get rotationStep => rotationRoutines.isEmpty ? 0 : _rotationCursor.index;

  bool get restingToday => restOn(todayDate());

  bool restOn(DateTime day) {
    if (rotating) return rotationRestOn(day);
    final key = _dayKey(day);
    if (key.isBefore(todayDate()) || _sessionsOnDay(key).isNotEmpty) return false;
    return routinesOn(key).isEmpty && nextPlannedAfter(key) != null;
  }

  ({Routine routine, DateTime day})? nextPlannedAfter(DateTime day) {
    for (var d = 1; d <= 7; d++) {
      final next = shiftDays(day, d);
      final on = routinesOn(next);
      if (on.isNotEmpty) return (routine: on.first, day: next);
    }
    return null;
  }

  bool rotationRestOn(DateTime day) {
    if (!rotating) return false;
    final key = _dayKey(day);
    if (key.isBefore(todayDate()) || _sessionsOnDay(key).isNotEmpty) return false;
    return _rotationOn(day).isEmpty;
  }

  List<Routine> _rotationOn(DateTime day) {
    final key = _dayKey(day);
    final today = todayDate();
    final done = [
      for (final s in _sessionsOnDay(key))
        if (s.routineId != null && inRotation(s.routineId!)) ?_routine(s.routineId!),
    ];
    if (key.isBefore(today) || done.isNotEmpty) return done;
    final steps = rotationSteps;
    final c = _rotationCursor;
    var rest = c.rest;
    if (rest == null) return [?_stepRoutine(steps[c.index])];
    var i = c.index;
    while (isRestStep(steps[i])) {
      if (!key.isAfter(rest!)) return const [];
      i = (i + 1) % steps.length;
      rest = shiftDays(rest, 1);
    }
    return [?_stepRoutine(steps[i])];
  }

  @override
  bool hasPlanOn(DateTime day) => routinesOn(day).isNotEmpty;

  List<Routine> routinesOn(DateTime day) =>
      rotating ? _rotationOn(day) : [for (final id in planIdsFor(day)) ?_routine(id)];

  void setRotation(bool on) {
    if (rotation == on) return;
    rotation = on;
    if (on && rotationIds.isEmpty) {
      for (var d = 1; d <= 7; d++) {
        for (final id in planIdsOn(d)) {
          if (!rotationIds.contains(id) && _routine(id) != null) rotationIds.add(id);
        }
      }
      rotationNextId = rotationIds.isEmpty ? '' : rotationIds.first;
    }
    _planChanged();
  }

  void addRotationRest() {
    var n = 1;
    while (rotationIds.contains('rest-$n')) {
      n++;
    }
    rotationIds.add('rest-$n');
    _planChanged();
  }

  void removeRotationRest(String id) {
    final steps = rotationSteps;
    final i = steps.indexOf(id);
    if (i < 0 || !isRestStep(id)) return;
    _settleRotation();
    if (rotationNextId == id) _pointRotation(steps[(i + 1) % steps.length]);
    rotationIds.remove(id);
    _fixRotationNext();
    _planChanged();
  }

  void _settleRotation() {
    if (rotationRoutines.isEmpty) return;
    final c = _rotationCursor;
    rotationNextId = rotationSteps[c.index];
    rotationRestDay = c.rest;
  }

  void _pointRotation(String id, [DateTime? rest]) {
    rotationNextId = id;
    rotationRestDay = isRestStep(id) ? _dayKey(rest ?? todayDate()) : null;
  }

  void toggleRotationRoutine(String id) {
    if (_routine(id) == null) return;
    _settleRotation();
    if (inRotation(id)) {
      if (routineOfStep(rotationNextId) == id && !isRestStep(rotationNextId)) rotationNextId = '';
      rotationIds.removeWhere((s) => !isRestStep(s) && routineOfStep(s) == id);
    } else {
      rotationIds.add(id);
    }
    _fixRotationNext();
    _planChanged();
  }

  void repeatRotationStep(String step) {
    final r = _stepRoutine(step);
    if (r == null) return;
    _settleRotation();
    var n = 2;
    while (rotationIds.contains('${r.id}#$n')) {
      n++;
    }
    rotationIds.add('${r.id}#$n');
    _planChanged();
  }

  void removeRotationStep(String step) {
    final steps = rotationSteps;
    final i = steps.indexOf(step);
    if (i < 0) return;
    _settleRotation();
    if (rotationNextId == step) _pointRotation(steps[(i + 1) % steps.length]);
    rotationIds.remove(step);
    if (rotationNextId == step) rotationNextId = '';
    _fixRotationNext();
    _planChanged();
  }

  void reorderRotation(int from, int to) {
    if (from < 0 || from >= rotationIds.length) return;
    _settleRotation();
    if (to > from) to -= 1;
    rotationIds.insert(to.clamp(0, rotationIds.length), rotationIds.removeAt(from));
    _planChanged();
  }

  void setRotationNext(String id) {
    if (!rotationIds.contains(id)) return;
    _pointRotation(id);
    _planChanged();
  }

  void skipRotation() {
    final steps = rotationSteps;
    if (rotationRoutines.isEmpty) return;
    _pointRotation(steps[(_rotationCursor.index + 1) % steps.length]);
    _planChanged();
  }

  void restartRotation() {
    final steps = rotationSteps;
    if (rotationRoutines.isEmpty) return;
    _pointRotation(steps.first);
    _planChanged();
  }

  void _advanceRotation(String? routineId, DateTime on) {
    if (!rotation || routineId == null) return;
    final steps = rotationSteps;
    final at = steps.indexOf(rotationNextId);
    final i = at >= 0 && !isRestStep(steps[at]) && routineOfStep(steps[at]) == routineId
        ? at
        : steps.indexWhere((s) => !isRestStep(s) && routineOfStep(s) == routineId);
    if (i < 0) return;
    _pointRotation(steps[(i + 1) % steps.length], shiftDays(on, 1));
  }

  void _fixRotationNext() {
    rotationIds.removeWhere((id) => !isRestStep(id) && _stepRoutine(id) == null);
    if (rotationIds.contains(rotationNextId)) return;
    _pointRotation(rotationIds.isEmpty ? '' : rotationIds.first);
  }

  VoidCallback? moveRoutineDay(String routineId, DateTime from, DateTime to) {
    final source = _dayKey(from), target = _dayKey(to);
    if (source == target) return null;
    final left = [...planIdsFor(source)];
    if (!left.remove(routineId)) return null;
    final arrive = [...planIdsFor(target)];
    if (!arrive.contains(routineId)) arrive.add(routineId);
    final a = _moveKey(source), b = _moveKey(target);
    final before = {a: planMoves[a], b: planMoves[b]};
    planMoves[a] = left;
    planMoves[b] = arrive;
    _pruneMoves();
    _planChanged();
    return () {
      for (final e in before.entries) {
        final was = e.value;
        if (was == null) {
          planMoves.remove(e.key);
        } else {
          planMoves[e.key] = was;
        }
      }
      _planChanged();
    };
  }

  void undoMoves(DateTime day) {
    if (planMoves.remove(_moveKey(day)) == null) return;
    _planChanged();
  }

  void _pruneMoves() {
    final cutoff = _moveKey(todayDate().subtract(const Duration(days: 14)));
    planMoves.removeWhere((k, _) => k.compareTo(cutoff) < 0);
  }

  void _planChanged() {
    _persist();
    _refreshWidgets();
    syncTrainReminder();
    notifyListeners();
  }

  bool plannedOn(int weekday, String routineId) => planIdsOn(weekday).contains(routineId);

  List<Routine> pendingRoutinesOn(DateTime day) {
    final left = routinesOn(day);
    final key = _dayKey(day);
    var free = 0;
    for (final s in _sessionsOnDay(key)) {
      final id = s.routineId;
      if (id == null) {
        free++;
      } else {
        final i = left.indexWhere((r) => r.id == id);
        if (i >= 0) left.removeAt(i);
      }
    }
    return left.sublist(math.min(free, left.length));
  }

  Routine? routineOn(DateTime day) {
    final list = routinesOn(day);
    if (list.isEmpty) return null;
    final pending = pendingRoutinesOn(day);
    return pending.isEmpty ? list.last : pending.first;
  }

  void toggleMultiPlan() {
    multiPlan = !multiPlan;
    _persist();
    _refreshWidgets();
    syncTrainReminder();
    notifyListeners();
  }

  void togglePlanDay(int weekday, String routineId) {
    if (!multiPlan) return assignRoutineToDay(weekday, plannedOn(weekday, routineId) ? null : routineId);
    final extras = planExtras.putIfAbsent(weekday, () => []);
    if (weeklyPlan[weekday] == routineId) {
      if (extras.isEmpty) {
        weeklyPlan.remove(weekday);
      } else {
        weeklyPlan[weekday] = extras.removeAt(0);
      }
    } else if (!extras.remove(routineId)) {
      if (weeklyPlan[weekday] == null) {
        weeklyPlan[weekday] = routineId;
      } else {
        extras.add(routineId);
      }
    }
    if (extras.isEmpty) planExtras.remove(weekday);
    _persist();
    _refreshWidgets();
    syncTrainReminder();
    notifyListeners();
  }

  String createRoutine([String name = '']) {
    final id = 'r${DateTime.now().microsecondsSinceEpoch}-${_routineSeq++}';
    routines.add(Routine(id, name.trim(), []));
    refreshAwards();
    _persist();
    notifyListeners();
    return id;
  }

  void renameRoutine(String id, String name) {
    final r = _routine(id);
    if (r == null) return;
    r.name = name.trim();
    _persist();
    notifyListeners();
  }

  List<String> get routineGroups {
    final out = <String>[];
    for (final r in activeRoutines) {
      if (r.group.isNotEmpty && !out.contains(r.group)) out.add(r.group);
    }
    final used = {for (final r in routines) r.group};
    for (var i = 0; i < groupNames.length; i++) {
      final g = groupNames[i];
      if (g.isEmpty || used.contains(g) || out.contains(g)) continue;
      var at = 0;
      for (var k = i - 1; k >= 0; k--) {
        final p = out.indexOf(groupNames[k]);
        if (p >= 0) {
          at = p + 1;
          break;
        }
      }
      out.insert(at, g);
    }
    return out;
  }

  List<Routine> routinesInGroup(String group) =>
      routines.where((r) => r.group == group && !r.archived).toList();

  void setRoutineGroup(String id, String group) {
    final r = _routine(id);
    if (r == null) return;
    _syncGroupNames();
    r.group = group.trim();
    if (r.group.isNotEmpty && !groupNames.contains(r.group)) groupNames.add(r.group);
    _persist();
    notifyListeners();
  }

  void setRoutineColor(String id, int color) {
    final r = _routine(id);
    if (r == null) return;
    r.color = color;
    _persist();
    notifyListeners();
  }

  String duplicateRoutine(String id) {
    final source = _routine(id);
    if (source == null) return '';
    final copy = createRoutine(t.copySuffix(routineTitle(source)));
    final made = _routine(copy)!;
    made.exerciseIds.addAll(source.exerciseIds);
    made.sets.addAll(source.sets);
    made.chained.addAll(source.chained);
    made.jumped.addAll(source.jumped);
    made.ladders.addAll([for (final l in source.ladders) [...l]]);
    made.plan.addAll({for (final e in source.plan.entries) e.key: [...e.value]});
    made.rest.addAll(source.rest);
    made.alts.addAll({for (final e in source.alts.entries) e.key: [...e.value]});
    made.exerciseNotes.addAll(source.exerciseNotes);
    made.sides.addAll(source.sides);
    made.group = source.group;
    made.color = source.color;
    _persist();
    notifyListeners();
    return copy;
  }

  void reorderRoutines(String group, int from, int to) {
    final slots = [
      for (var i = 0; i < routines.length; i++)
        if (routines[i].group == group && !routines[i].archived) i,
    ];
    if (from < 0 || from >= slots.length || to < 0 || to >= slots.length || from == to) return;
    final items = [for (final i in slots) routines[i]];
    items.insert(to, items.removeAt(from));
    for (var k = 0; k < slots.length; k++) {
      routines[slots[k]] = items[k];
    }
    _persist();
    notifyListeners();
  }

  void renameGroup(String from, String to) {
    final name = to.trim();
    _syncGroupNames();
    final at = groupNames.indexOf(from);
    if (name.isEmpty || groupNames.contains(name)) {
      groupNames.remove(from);
    } else if (at >= 0) {
      groupNames[at] = name;
    }
    for (final r in routines) {
      if (r.group == from) r.group = name;
    }
    if (collapsedGroups.remove(from) && name.isNotEmpty) collapsedGroups.add(name);
    _persist();
    notifyListeners();
  }

  void deleteGroup(String group) {
    _syncGroupNames();
    groupNames.remove(group);
    for (final id in [for (final r in routinesInGroup(group)) r.id]) {
      _dropRoutine(id);
    }
    _persist();
    notifyListeners();
  }

  void deleteRoutine(String id) {
    _syncGroupNames();
    _dropRoutine(id);
    _persist();
    notifyListeners();
  }

  void _dropRoutine(String id) {
    _unplanRoutine(id);
    routines.removeWhere((r) => r.id == id);
    _fixRotationNext();
    for (final p in savedPlans) {
      p.drop(id);
    }
  }

  void _unplanRoutine(String id) {
    bool mine(String s) => !isRestStep(s) && routineOfStep(s) == id;
    if (mine(rotationNextId)) {
      final i = rotationIds.indexOf(rotationNextId);
      final after = [for (var k = 1; k <= rotationIds.length; k++) rotationIds[(i + k) % rotationIds.length]];
      _pointRotation(after.firstWhere((s) => !mine(s), orElse: () => ''));
    }
    rotationIds.removeWhere(mine);
    _fixRotationNext();
    weeklyPlan.removeWhere((_, v) => v == id);
    for (final extras in planExtras.values) {
      extras.remove(id);
    }
    planExtras.removeWhere((_, v) => v.isEmpty);
    for (final ids in planMoves.values) {
      ids.remove(id);
    }
    for (final day in [...planExtras.keys]) {
      if (weeklyPlan[day] != null) continue;
      final extras = planExtras[day]!;
      weeklyPlan[day] = extras.removeAt(0);
      if (extras.isEmpty) planExtras.remove(day);
    }
    if (activeRoutineId == id) activeRoutineId = null;
  }

  void toggleRoutineExercise(String routineId, String exId) {
    final r = _routine(routineId);
    if (r == null) return;
    final slots = r.slotsOf(slotExercise(exId));
    if (slots.isNotEmpty) {
      r.dropSlot(slots.last);
    } else {
      r.exerciseIds.add(slotExercise(exId));
    }
    _persist();
    notifyListeners();
  }

  String addRoutineSlot(String routineId, String exId, {String? like}) {
    final r = _routine(routineId);
    if (r == null || exerciseById(exId) == null) return '';
    final slot = r.freeSlot(exId);
    r.exerciseIds.add(slot);
    if (like != null && r.exerciseIds.contains(like)) {
      if (r.sets[like] case final n?) r.sets[slot] = n;
      if (r.plan[like] case final p?) r.plan[slot] = List.unmodifiable(p);
      if (r.rest[like] case final v?) r.rest[slot] = v;
      if (r.alts[like] case final a?) r.alts[slot] = [...a];
      if (r.sides[like] case final v?) r.sides[slot] = v;
    }
    _persist();
    notifyListeners();
    return slot;
  }

  ({int n, int of}) routineRepeat(Routine r, String slot) => r.repeatOf(slot);

  List<String>? ladderIn(Routine? r, String exId) {
    if (r == null) return null;
    exId = slotExercise(exId);
    for (final l in r.ladders) {
      if (l.contains(exId)) return l;
    }
    return null;
  }

  List<String>? builtInLadder(String exId) {
    for (final chain in kProgressions) {
      if (chain.contains(exId)) return chain;
    }
    return null;
  }

  String? nextStepIn(Routine? r, String exId) {
    exId = slotExercise(exId);
    final own = ladderIn(r, exId);
    if (own == null) return nextStepOf(exId);
    final at = own.indexOf(exId);
    return at + 1 < own.length ? own[at + 1] : null;
  }

  int stepIndexIn(Routine? r, String exId) {
    exId = slotExercise(exId);
    return (ladderIn(r, exId) ?? builtInLadder(exId) ?? const []).indexOf(exId);
  }

  void setLadder(String routineId, String exId, List<String> steps) {
    final r = _routine(routineId);
    if (r == null) return;
    exId = slotExercise(exId);
    final clean = <String>[];
    for (final id in steps) {
      if (!clean.contains(id) && exerciseById(id) != null) clean.add(id);
    }
    r.ladders.removeWhere((l) => l.contains(exId) || clean.any(l.contains));
    if (clean.length > 1 && clean.contains(exId)) r.ladders.add(clean);
    _persist();
    notifyListeners();
  }

  String? replaceRoutineExercise(String routineId, String from, String to, {bool beside = false}) {
    final r = _routine(routineId);
    if (r == null) return null;
    final at = r.exerciseIds.indexOf(from);
    if (at < 0 || slotExercise(to) != to || (!beside && r.hasExercise(to))) return null;
    final slot = r.freeSlot(to);
    r.exerciseIds[at] = slot;
    final sets = r.sets.remove(from);
    if (sets != null) r.sets[slot] = sets;
    final plan = r.plan.remove(from);
    if (plan != null) r.plan[slot] = [for (final p in plan) PlannedSet(kind: p.kind)];
    final rest = r.rest.remove(from);
    if (rest != null) r.rest[slot] = rest;
    r.exerciseNotes.remove(from);
    r.sides.remove(from);
    if (r.chained.remove(from)) r.chained.add(slot);
    if (r.jumped.remove(from)) r.jumped.add(slot);
    final alts = r.alts.remove(from);
    if (alts != null) {
      final kept = [for (final a in alts) if (a != to) a];
      if (kept.isNotEmpty) r.alts[slot] = kept;
    }
    _persist();
    notifyListeners();
    return slot;
  }

  static const maxAlts = 3;

  List<String> routineAlts(String routineId, String exId) => _routine(routineId)?.alts[exId] ?? const [];

  void toggleRoutineAlt(String routineId, String exId, String altId) {
    final r = _routine(routineId);
    if (r == null || altId == slotExercise(exId)) return;
    final list = [...?r.alts[exId]];
    if (!list.remove(altId)) {
      if (list.length >= maxAlts) list.removeAt(0);
      list.add(altId);
    }
    if (list.isEmpty) {
      r.alts.remove(exId);
    } else {
      r.alts[exId] = list;
    }
    _persist();
    notifyListeners();
  }

  VoidCallback? removeRoutineExercise(String routineId, String exId) {
    final r = _routine(routineId);
    if (r == null) return null;
    final at = r.exerciseIds.indexOf(exId);
    if (at < 0) return null;
    final sets = r.sets[exId];
    final plan = r.plan[exId];
    final rest = r.rest[exId];
    final chained = r.chained.contains(exId);
    final jumped = r.jumped.contains(exId);
    final alts = r.alts[exId];
    final note = r.exerciseNotes[exId];
    final sides = r.sides[exId];
    final before = at > 0 ? r.exerciseIds[at - 1] : null;
    final linked = r.chained.contains(before);
    final hopped = r.jumped.contains(before);
    r.dropSlot(exId);
    _persist();
    notifyListeners();
    return () {
      final back = _routine(routineId);
      if (back == null || back.exerciseIds.contains(exId)) return;
      back.exerciseIds.insert(at.clamp(0, back.exerciseIds.length), exId);
      if (sets != null) back.sets[exId] = sets;
      if (plan != null) back.plan[exId] = plan;
      if (rest != null) back.rest[exId] = rest;
      if (chained) back.chained.add(exId);
      if (jumped) back.jumped.add(exId);
      if (linked && back.exerciseIds.contains(before)) back.chained.add(before!);
      if (hopped && back.exerciseIds.contains(before)) back.jumped.add(before!);
      if (alts != null) back.alts[exId] = alts;
      if (note != null) back.exerciseNotes[exId] = note;
      if (sides != null) back.sides[exId] = sides;
      _persist();
      notifyListeners();
    };
  }

  int routineSets(Routine r, String exId) {
    final planned = r.plan[exId];
    if (planned != null && planned.isNotEmpty) {
      final working = planned.where((p) => p.kind != SetKind.warmup).length;
      return working == 0 ? planned.length : working;
    }
    return r.sets[exId] ?? (modeOf(slotExercise(exId)) == 'cardio' ? 1 : kDefaultRoutineSets);
  }

  List<PlannedSet> plannedSets(Routine r, String exId) => r.plan[exId] ?? const [];

  int? routineRest(String? routineId, String exId) =>
      routineId == null ? null : _routine(routineId)?.rest[exId];

  String? routineExerciseNote(String? routineId, String exId) =>
      routineId == null ? null : _routine(routineId)?.exerciseNotes[exId];

  void setRoutineExerciseNote(String routineId, String exId, String text) {
    final r = _routine(routineId);
    if (r == null || !r.exerciseIds.contains(exId)) return;
    final note = text.trim();
    if (note.isEmpty) {
      r.exerciseNotes.remove(exId);
    } else {
      r.exerciseNotes[exId] = note;
    }
    _persist();
    notifyListeners();
  }

  void setRoutineRest(String routineId, String exId, int? seconds) {
    final r = _routine(routineId);
    if (r == null || !r.exerciseIds.contains(exId)) return;
    if (seconds == null) {
      r.rest.remove(exId);
    } else {
      r.rest[exId] = seconds <= 0 ? 0 : seconds.clamp(15, 600);
    }
    _persist();
    notifyListeners();
  }

  void setRoutineSetCount(String routineId, String exId, int n) {
    final r = _routine(routineId);
    if (r == null || !r.exerciseIds.contains(exId)) return;
    r.sets[exId] = n.clamp(1, 12);
    _persist();
    notifyListeners();
  }

  bool hasPlan(Routine r, String exId) => r.plan[exId]?.isNotEmpty ?? false;

  void setPlannedSets(String routineId, String exId, List<PlannedSet> sets) {
    final r = _routine(routineId);
    if (r == null || !r.exerciseIds.contains(exId)) return;
    if (sets.isEmpty) {
      r.plan.remove(exId);
    } else {
      r.plan[exId] = List.unmodifiable(sets.take(20));
      r.sets[exId] = sets.where((p) => p.kind != SetKind.warmup).length.clamp(1, 20);
    }
    _persist();
    notifyListeners();
  }

  bool chainsToNext(Routine r, String exId) {
    final i = r.exerciseIds.indexOf(exId);
    return i >= 0 && i < r.exerciseIds.length - 1 && r.chained.contains(exId);
  }

  void toggleChain(String routineId, String exId) {
    final r = _routine(routineId);
    if (r == null) return;
    if (r.chained.remove(exId)) {
      r.jumped.remove(exId);
    } else {
      r.chained.add(exId);
    }
    _persist();
    notifyListeners();
  }

  bool jumpsToNext(Routine r, String exId) => chainsToNext(r, exId) && r.jumped.contains(exId);

  void toggleJump(String routineId, String exId) {
    final r = _routine(routineId);
    if (r == null || !r.chained.contains(exId)) return;
    if (!r.jumped.remove(exId)) r.jumped.add(exId);
    _persist();
    notifyListeners();
  }

  List<List<String>> _routineBlocks(Routine r) {
    final out = <List<String>>[];
    var open = false;
    for (final slot in r.exerciseIds) {
      if (open) {
        out.last.add(slot);
      } else {
        out.add([slot]);
      }
      open = r.chained.contains(slot);
    }
    return out;
  }

  bool _arrangeable(List<String> block) => block.every((slot) {
        final ex = exerciseById(slotExercise(slot));
        return ex != null && countsForMuscles(ex.id);
      });

  ({Set<String> main, Set<String> side}) _blockMuscles(List<String> block) {
    final main = <String>{};
    final side = <String>{};
    for (final slot in block) {
      final ex = exerciseById(slotExercise(slot));
      if (ex == null) continue;
      main.add(ex.primary);
      side.addAll(ex.secondary);
    }
    return (main: main, side: side.difference(main));
  }

  int _muscleClash(List<String> a, List<String> b) {
    final x = _blockMuscles(a);
    final y = _blockMuscles(b);
    return 2 * x.main.intersection(y.main).length +
        x.main.intersection(y.side).length +
        y.main.intersection(x.side).length;
  }

  VoidCallback _arrangeUndo(Routine r) {
    final ids = [...r.exerciseIds];
    final chained = {...r.chained};
    final jumped = {...r.jumped};
    return () {
      r.exerciseIds
        ..clear()
        ..addAll(ids);
      r.chained
        ..clear()
        ..addAll(chained);
      r.jumped
        ..clear()
        ..addAll(jumped);
      persistNow();
      notifyListeners();
    };
  }

  bool canArrangeRoutine(Routine r) => _routineBlocks(r).where(_arrangeable).length >= 3;

  VoidCallback? spreadRoutineMuscles(String routineId) {
    final r = _routine(routineId);
    if (r == null) return null;
    final blocks = _routineBlocks(r);
    final spots = [for (var i = 0; i < blocks.length; i++) if (_arrangeable(blocks[i])) i];
    if (spots.length < 3) return null;
    final pool = [for (final i in spots) blocks[i]];
    final order = [pool.removeAt(0)];
    while (pool.isNotEmpty) {
      var best = 0;
      var low = _muscleClash(order.last, pool[0]);
      for (var i = 1; i < pool.length && low > 0; i++) {
        final c = _muscleClash(order.last, pool[i]);
        if (c < low) {
          low = c;
          best = i;
        }
      }
      order.add(pool.removeAt(best));
    }
    for (var k = 0; k < spots.length; k++) {
      blocks[spots[k]] = order[k];
    }
    final next = [for (final b in blocks) ...b];
    if (listEquals(next, r.exerciseIds)) return null;
    final undo = _arrangeUndo(r);
    r.exerciseIds
      ..clear()
      ..addAll(next);
    persistNow();
    notifyListeners();
    return undo;
  }

  ({int pairs, VoidCallback undo})? pairRoutineSupersets(String routineId) {
    final r = _routine(routineId);
    if (r == null) return null;
    final blocks = _routineBlocks(r);
    final pick = <String>[];
    for (var i = 0; i < blocks.length - 1; i++) {
      final a = blocks[i];
      final b = blocks[i + 1];
      if (a.length != 1 || b.length != 1 || !_arrangeable(a) || !_arrangeable(b)) continue;
      if (_muscleClash(a, b) > 0) continue;
      pick.add(a.single);
      i++;
    }
    if (pick.isEmpty) return null;
    final undo = _arrangeUndo(r);
    r.chained.addAll(pick);
    persistNow();
    notifyListeners();
    return (pairs: pick.length, undo: undo);
  }

  void bumpRoutineSets(String routineId, String exId, int delta) {
    final r = _routine(routineId);
    if (r == null || !r.exerciseIds.contains(exId)) return;
    final planned = r.plan[exId];
    if (planned != null && planned.isNotEmpty) {
      final next = [...planned];
      if (delta > 0) {
        for (var i = 0; i < delta && next.length < 20; i++) {
          next.add(next
              .lastWhere((s) => s.kind != SetKind.warmup, orElse: () => const PlannedSet())
              .copyWith(kind: SetKind.normal));
        }
      } else {
        for (var i = 0; i < -delta; i++) {
          final last = next.lastIndexWhere((s) => s.kind != SetKind.warmup);
          if (last < 0 || next.where((s) => s.kind != SetKind.warmup).length <= 1) break;
          next.removeAt(last);
        }
      }
      setPlannedSets(routineId, exId, next);
      return;
    }
    r.sets[exId] = (routineSets(r, exId) + delta).clamp(1, 12);
    _persist();
    notifyListeners();
  }

  bool routineHas(String routineId, String exId) => _routine(routineId)?.hasExercise(slotExercise(exId)) ?? false;

  int routineCountOf(String routineId, String exId) => _routine(routineId)?.slotsOf(slotExercise(exId)).length ?? 0;

  void reorderRoutineExercise(String routineId, int from, int to) {
    final r = _routine(routineId);
    if (r == null || from < 0 || from >= r.exerciseIds.length) return;
    final ids = r.exerciseIds;
    if (to > from) to -= 1;
    to = to.clamp(0, ids.length - 1);
    if (to == from) return;
    if (from > 0) r.unchain(ids[from - 1]);
    r.unchain(ids[from]);
    ids.insert(to, ids.removeAt(from));
    if (to > 0) r.unchain(ids[to - 1]);
    persistNow();
    notifyListeners();
  }

  void assignRoutineToDay(int weekday, String? routineId) {
    planExtras.remove(weekday);
    if (routineId == null) {
      weeklyPlan.remove(weekday);
    } else {
      weeklyPlan[weekday] = routineId;
    }
    _persist();
    syncTrainReminder();
    notifyListeners();
  }

  void openRoutine(String id) {
    activeRoutineId = id;
    pushRoute('routine-edit');
  }

  void addToRoutineAndEdit(String? routineId, String exId) {
    final id = routineId ?? createRoutine();
    if (!routineHas(id, exId)) toggleRoutineExercise(id, exId);
    activeRoutineId = id;
    pushRoute('routine-edit');
  }

  int routinesWith(String exId) => routines.where((r) => r.hasExercise(exId)).length;

  String routineTitle(Routine r) => r.name.isEmpty ? t.newRoutineName : r.name;

  void closeRoutineEdit() => popRoute(fallback: 'routines');
}
