part of 'fit_state.dart';

enum AwardId {
  firstStep,
  firstWorkout,
  firstRoutine,
  firstRecord,
  streak3,
  streak7,
  workouts10,
  tonne1,
  sets100,
  hours10,
  workouts50,
  tonnes10,
  hours50,
  streak30,
  sets1000,
  workouts100,
  hours100,
  streak100,
  tonnes100,
  workouts365,
  food1,
  food7,
  water30,
  food30,
  food100,
  km5,
  km21,
  km42,
  km100,
  km250,
  streak365,
  workouts500,
  workouts1000,
  tonnes1000,
  hours500,
  records100,
  heavyDay,
  earlyBird,
  exercises75,
  sets10000,
  winter,
}

DateTime Function() seasonNow = DateTime.now;

int? festiveSeasonOf(DateTime d) => d.month == 12
    ? d.year
    : d.month == 1 && d.day <= 6
        ? d.year - 1
        : null;

int? winterSeasonOf(DateTime d) => d.month == 12 && d.day >= 20
    ? d.year
    : d.month == 1 && d.day <= 6
        ? d.year - 1
        : null;

mixin AwardsState on FitCore, StatsState, SettingsState, NutritionState {
  final Map<String, DateTime> awards = {};
  final List<AwardId> pendingAwards = [];
  final Set<String> awardsSeen = {};

  int awardGoal(AwardId id) => switch (id) {
        AwardId.firstStep ||
        AwardId.firstWorkout ||
        AwardId.firstRoutine ||
        AwardId.firstRecord =>
          1,
        AwardId.streak3 => 3,
        AwardId.streak7 => 7,
        AwardId.streak30 => 30,
        AwardId.streak100 => 100,
        AwardId.workouts10 => 10,
        AwardId.workouts50 => 50,
        AwardId.workouts100 => 100,
        AwardId.workouts365 => 365,
        AwardId.tonne1 => 1000,
        AwardId.tonnes10 => 10000,
        AwardId.tonnes100 => 100000,
        AwardId.sets100 => 100,
        AwardId.sets1000 => 1000,
        AwardId.hours10 => 10,
        AwardId.hours50 => 50,
        AwardId.hours100 => 100,
        AwardId.food1 => 1,
        AwardId.food7 => 7,
        AwardId.water30 || AwardId.food30 => 30,
        AwardId.food100 => 100,
        AwardId.km5 => 5,
        AwardId.km21 => 21,
        AwardId.km42 => 42,
        AwardId.km100 => 100,
        AwardId.km250 => 250,
        AwardId.streak365 => 365,
        AwardId.workouts500 => 500,
        AwardId.workouts1000 => 1000,
        AwardId.tonnes1000 => 1000000,
        AwardId.hours500 => 500,
        AwardId.records100 => 100,
        AwardId.heavyDay => 10000,
        AwardId.earlyBird => 25,
        AwardId.exercises75 => 75,
        AwardId.sets10000 => 10000,
        AwardId.winter => 5,
      };

  int awardValue(AwardId id) => switch (id) {
        AwardId.firstStep => onboarded ? 1 : 0,
        AwardId.firstRoutine => routines.length,
        AwardId.firstRecord => personalRecords.length,
        AwardId.streak3 ||
        AwardId.streak7 ||
        AwardId.streak30 ||
        AwardId.streak100 ||
        AwardId.streak365 =>
          currentStreak,
        AwardId.firstWorkout ||
        AwardId.workouts10 ||
        AwardId.workouts50 ||
        AwardId.workouts100 ||
        AwardId.workouts365 ||
        AwardId.workouts500 ||
        AwardId.workouts1000 =>
          totalSessions,
        AwardId.tonne1 || AwardId.tonnes10 || AwardId.tonnes100 || AwardId.tonnes1000 => totalVolumeKg.round(),
        AwardId.sets100 || AwardId.sets1000 || AwardId.sets10000 => totalSets,
        AwardId.hours10 || AwardId.hours50 || AwardId.hours100 || AwardId.hours500 => totalTime.inHours,
        AwardId.records100 => _recordsBeaten,
        AwardId.food1 || AwardId.food7 || AwardId.food30 || AwardId.food100 => _foodDays,
        AwardId.water30 => _waterDays,
        AwardId.km5 || AwardId.km21 || AwardId.km42 || AwardId.km100 || AwardId.km250 => _totalKm.floor(),
        AwardId.heavyDay => _heaviestSession.round(),
        AwardId.earlyBird => _earlySessions,
        AwardId.exercises75 => _distinctExercises,
        AwardId.winter => _winterBest,
      };

  int get _foodDays => {for (final e in foodLog) _dayKey(e.at)}.length;

  int get _waterDays => {for (final w in waterLog) _dayKey(w.at)}.length;

  double get _totalKm => _remember('awardKm', () {
        var km = 0.0;
        for (final s in sessions) {
          for (final e in s.exercises) {
            for (final x in e.workingSets) {
              km += x.km ?? 0;
            }
          }
        }
        return km;
      });

  double get _heaviestSession => _remember('awardHeavy', () {
        var top = 0.0;
        for (final s in sessions) {
          top = math.max(top, _volumeOf(s));
        }
        return top;
      });

  int get _recordsBeaten => _remember('awardRecords', () {
        final kinds = {for (final r in personalRecords) r.id: r.kind};
        final best = <String, double>{};
        var n = 0;
        for (final s in sessions) {
          for (final e in s.exercises) {
            final kind = kinds[e.id];
            if (kind == null) continue;
            var top = 0.0;
            for (final x in e.workingSets) {
              top = math.max(top, kind == PrKind.weight ? liftScore(e.id, x) : kind.score(x));
            }
            if (top <= 0) continue;
            final before = best[e.id];
            if (before != null && top > before) n++;
            if (before == null || top > before) best[e.id] = top;
          }
        }
        return n;
      });

  int get _earlySessions => _remember('awardEarly', () {
        var n = 0;
        for (final s in sessions) {
          final hour = s.day.hour;
          if (hour >= 4 && hour < 7) n++;
        }
        return n;
      });

  bool get winterSeason => winterSeasonOf(seasonNow()) != null;

  bool get festiveSeason => festiveSeasonOf(seasonNow()) != null;

  bool awardShown(AwardId id) => id != AwardId.winter || hasAward(id) || winterSeason;

  int get _winterBest => _remember('awardWinter', () {
        final per = <int, int>{};
        for (final s in sessions) {
          final season = winterSeasonOf(s.day);
          if (season != null) per[season] = (per[season] ?? 0) + 1;
        }
        return per.values.fold(0, math.max);
      });

  int get _distinctExercises => _remember('awardExercises', () => {
        for (final s in sessions)
          for (final e in s.exercises)
            if (e.workingSets.isNotEmpty) e.id,
      }.length);

  int _seenFood = -1;
  int _seenWater = -1;

  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_loading || (foodLog.length == _seenFood && waterLog.length == _seenWater)) return;
    final first = _seenFood < 0;
    _seenFood = foodLog.length;
    _seenWater = waterLog.length;
    if (!first) refreshAwards();
  }

  double awardProgress(AwardId id) =>
      (awardValue(id) / awardGoal(id)).clamp(0.0, 1.0);

  bool hasAward(AwardId id) => awards.containsKey(id.name);

  DateTime? awardWonAt(AwardId id) => awards[id.name];

  int get awardCount => awards.length;

  bool isProfileMedal(AwardId id) => profile.medals.contains(id.name);

  void toggleProfileMedal(AwardId id) {
    if (!hasAward(id)) return;
    isProfileMedal(id) ? profile.medals.remove(id.name) : profile.medals.add(id.name);
    _persist();
    notifyListeners();
  }

  List<AwardId> get profileMedals {
    final chosen = [for (final id in AwardId.values) if (hasAward(id) && isProfileMedal(id)) id];
    if (chosen.isNotEmpty) return chosen;
    return [...AwardId.values.where(hasAward), ...AwardId.values.where((a) => !hasAward(a) && awardShown(a))];
  }

  List<AwardId> get unseenAwards =>
      AwardId.values.where((a) => awards.containsKey(a.name) && !awardsSeen.contains(a.name)).toList();

  @override
  void refreshAwards({bool silent = false}) {
    var won = false;
    for (final id in AwardId.values) {
      if (hasAward(id) || awardValue(id) < awardGoal(id)) continue;
      awards[id.name] = DateTime.now();
      if (!gamification) {
        awardsSeen.add(id.name);
      } else if (!silent) {
        pendingAwards.add(id);
      }
      won = true;
    }
    if (!won) return;
    _persist();
    notifyListeners();
  }

  void goAwards() => pushRoute('awards');

  void backFromAwards() => popRoute(fallback: 'settings');

  AwardId? get nextCelebration => !gamification || pendingAwards.isEmpty ? null : pendingAwards.first;

  void toggleGamification() {
    gamification = !gamification;
    if (!gamification) {
      awardsSeen.addAll(awards.keys);
      pendingAwards.clear();
    }
    _persist();
    notifyListeners();
  }

  void celebrationShown() {
    if (pendingAwards.isEmpty) return;
    awardsSeen.add(pendingAwards.removeAt(0).name);
    _persist();
    notifyListeners();
  }

  void markAwardsSeen() {
    if (unseenAwards.isEmpty) return;
    awardsSeen.addAll(awards.keys);
    _persist();
    notifyListeners();
  }
}
