part of 'fit_state.dart';

mixin RecoveryState on FitCore, StatsState {
  static const defaultHeatGoal = 60;
  static const defaultColdGoal = 11;

  bool recoveryOn = true;
  bool recoveryTipSeen = false;
  int heatGoalMin = defaultHeatGoal;
  int coldGoalMin = defaultColdGoal;
  final List<RecoveryEntry> recovery = [];
  int _recoverySeq = 0;
  RecoverySession? recoveryLive;

  void restoreRecoveryLive(Object? live) {
    recoveryLive = live is Map ? RecoverySession.fromJson(live.cast<String, dynamic>()) : null;
  }

  void finishStaleRecovery() {
    final clock = recoveryLive?.clock;
    if (clock == null || DateTime.now().difference(clock.startedAt) <= FitCore.liveStaleAfter) return;
    finishRecoveryLive(at: clock.end ?? clock.pausedAt);
  }

  void loadRecovery(Map<String, dynamic>? j) {
    recoveryOn = !(j?['off'] as bool? ?? false);
    recoveryTipSeen = j?['tip'] as bool? ?? false;
    heatGoalMin = ((j?['hg'] as num?)?.toInt() ?? defaultHeatGoal).clamp(0, 1000);
    coldGoalMin = ((j?['cg'] as num?)?.toInt() ?? defaultColdGoal).clamp(0, 1000);
    recovery
      ..clear()
      ..addAll([
        for (final e in (j?['log'] as List?) ?? const [])
          if (e is Map) ?RecoveryEntry.fromJson(e.cast<String, dynamic>()),
      ]);
    recovery.sort((a, b) => a.date.compareTo(b.date));
  }

  Map<String, dynamic> recoveryJson() => {
        if (!recoveryOn) 'off': true,
        if (recoveryTipSeen) 'tip': true,
        if (heatGoalMin != defaultHeatGoal) 'hg': heatGoalMin,
        if (coldGoalMin != defaultColdGoal) 'cg': coldGoalMin,
        if (recovery.isNotEmpty) 'log': recovery.map((e) => e.toJson()).toList(),
      };

  void setRecoveryOn(bool on) {
    if (recoveryOn == on) return;
    recoveryOn = on;
    _persist();
    notifyListeners();
  }

  void goRecovery() => pushRoute('recovery');

  RecoveryEntry addRecovery({
    required String kind,
    required int sec,
    int coldSec = 0,
    double? tempC,
    double? coldTempC,
    int rounds = 1,
    String? pattern,
    String note = '',
    DateTime? date,
    int restSec = 0,
    int? feel,
    List<int> holds = const [],
    RecoveryEntry? replacing,
  }) {
    final when = date ?? DateTime.now();
    if (replacing != null) recovery.removeWhere((e) => e.id == replacing.id);
    final entry = RecoveryEntry(
      id: replacing?.id ?? 'r${when.microsecondsSinceEpoch}-${_recoverySeq++}',
      kind: kind,
      date: when,
      sec: sec.clamp(1, 24 * 3600),
      coldSec: coldSec.clamp(0, 24 * 3600),
      tempC: tempC,
      coldTempC: coldTempC,
      rounds: rounds.clamp(1, 20),
      pattern: pattern,
      note: note.trim(),
      restSec: restSec.clamp(0, 24 * 3600),
      feel: feel,
      holds: holds,
    );
    recovery
      ..add(entry)
      ..sort((a, b) => a.date.compareTo(b.date));
    _persist();
    notifyListeners();
    return entry;
  }

  void startRecoveryLive(String kind, List<(String, int)> plan, {double? tempC}) {
    recoveryLive = RecoverySession.start(kind, plan, DateTime.now(), tempC: tempC);
    _recoveryLiveChanged();
  }

  void pauseRecoveryLive({DateTime? at}) => _moveRecoveryClock((c, when) => c.pause(when), at);

  void resumeRecoveryLive({DateTime? at}) => _moveRecoveryClock((c, when) => c.resume(when), at);

  void skipRecoveryPhase({DateTime? at}) => _moveRecoveryClock((c, when) => c.skip(when), at);

  void _moveRecoveryClock(PhaseClock Function(PhaseClock c, DateTime when) move, DateTime? at) {
    final live = recoveryLive;
    if (live == null) return;
    recoveryLive = live.withClock(move(live.clock, at ?? DateTime.now()));
    _recoveryLiveChanged();
  }

  ({({int heat, int cold, int rest, int rounds}) done, RecoveryEntry? entry})? finishRecoveryLive(
      {DateTime? at}) {
    final live = recoveryLive;
    if (live == null) return null;
    var when = at ?? DateTime.now();
    final end = live.clock.end;
    if (!live.clock.openEnd && end != null && end.isBefore(when)) when = end;
    final done = recoveryDone(live.clock.plan, live.clock.elapsedAt(when));
    recoveryLive = null;
    final sec = live.kind == 'cold' ? done.cold : done.heat;
    final entry = sec < 10
        ? null
        : addRecovery(
            kind: live.kind,
            sec: sec,
            coldSec: live.kind == 'contrast' ? done.cold : 0,
            restSec: done.rest,
            tempC: live.tempC,
            rounds: done.rounds,
            date: when,
          );
    _recoveryLiveChanged();
    return (done: done, entry: entry);
  }

  void _recoveryLiveChanged() {
    persistNow();
    notifyListeners();
    syncRecoveryNotice();
  }

  void syncRecoveryNotice() {
    final live = recoveryLive;
    if (live == null) {
      RestAlarm.instance.cancelRecovery();
    } else {
      RestAlarm.instance.scheduleRecovery(live);
    }
  }

  bool recoveryInFuture(DateTime at) => at.isAfter(DateTime.now().add(const Duration(minutes: 1)));

  void setRecoveryFeel(String id, int? feel) {
    final i = recovery.indexWhere((e) => e.id == id);
    if (i < 0) return;
    recovery[i] = recovery[i].withReview(feel: feel, note: recovery[i].note);
    _persist();
    notifyListeners();
  }

  void setRecoveryNote(String id, String note) {
    final i = recovery.indexWhere((e) => e.id == id);
    if (i < 0) return;
    final trimmed = note.trim();
    final clean = trimmed.length > 200 ? trimmed.substring(0, 200) : trimmed;
    if (recovery[i].note == clean) return;
    recovery[i] = recovery[i].withReview(feel: recovery[i].feel, note: clean);
    _persist();
    notifyListeners();
  }

  void setRecoveryGoals({int? heat, int? cold}) {
    if (heat != null) heatGoalMin = heat.clamp(0, 1000);
    if (cold != null) coldGoalMin = cold.clamp(0, 1000);
    _persist();
    notifyListeners();
  }

  void seeRecoveryTip() {
    if (recoveryTipSeen) return;
    recoveryTipSeen = true;
    _persist();
    notifyListeners();
  }

  int get bestColdSec =>
      recovery.where((e) => e.kind == 'cold').fold(0, (a, e) => math.max(a, e.sec));

  int get bestHoldSec => recovery.fold(0, (a, e) => math.max(a, e.bestHold));

  void removeRecovery(String id) {
    recovery.removeWhere((e) => e.id == id);
    _persist();
    notifyListeners();
  }

  void restoreRecovery(RecoveryEntry entry) {
    if (recovery.any((e) => e.id == entry.id)) return;
    recovery
      ..add(entry)
      ..sort((a, b) => a.date.compareTo(b.date));
    _persist();
    notifyListeners();
  }

  List<RecoveryEntry> get recoveryRecent => recovery.reversed.toList();

  RecoveryEntry? lastRecovery(String kind) {
    for (final e in recovery.reversed) {
      if (e.kind == kind) return e;
    }
    return null;
  }

  Iterable<RecoveryEntry> _recoveryFrom(DateTime start) => recovery.where((e) => !_dayKey(e.date).isBefore(start));

  ({int heat, int cold, int breath, int sessions}) get recoveryWeek {
    var heat = 0, cold = 0, breath = 0, sessions = 0;
    for (final e in _recoveryFrom(weekStartDate)) {
      heat += e.heatSec;
      cold += e.coldTotalSec;
      if (e.kind == 'breath') breath += e.sec;
      sessions++;
    }
    return (heat: heat, cold: cold, breath: breath, sessions: sessions);
  }

  List<String?> get recoveryWeekKinds {
    final start = weekStartDate;
    final most = List.filled(7, 0);
    final out = List<String?>.filled(7, null);
    for (final e in _recoveryFrom(start)) {
      final i = daysBetween(start, _dayKey(e.date));
      if (i < 0 || i > 6 || out[i] != null && e.totalSec <= most[i]) continue;
      most[i] = e.totalSec;
      out[i] = e.kind;
    }
    return out;
  }

  int get recoveryStreakWeeks {
    var weeks = 0;
    var start = weekStartDate;
    if (!_recoveryFrom(start).any((_) => true)) start = shiftDays(start, -7);
    while (true) {
      final end = shiftDays(start, 7);
      final any = recovery.any((e) {
        final d = _dayKey(e.date);
        return !d.isBefore(start) && d.isBefore(end);
      });
      if (!any) break;
      weeks++;
      start = shiftDays(start, -7);
    }
    return weeks;
  }
}
