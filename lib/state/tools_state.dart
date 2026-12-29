part of 'fit_state.dart';

mixin ToolsState on FitCore {
  String? activeToolId;
  double rmWeight = 100;
  int rmReps = 5;
  int rmPct = 75;
  double bmiHeight = 175;
  double bmiWeight = 75;
  int calAge = 28;
  double calHeight = 175;
  double calWeight = 75;
  String calSex = 'male';
  double calActivity = 1.55;
  String bfSex = 'male';
  double bfHeight = 175;
  double bfNeck = 38;
  double bfWaist = 84;
  double bfHip = 95;
  double plateTarget = 100;
  double? plateBar;
  double warmupTarget = 100;
  double rpeWeight = 100;
  int rpeReps = 5;
  double rpeRpe = 8;
  int rpeTargetReps = 3;
  double rpeTargetRpe = 9;
  String dotsSex = 'male';
  double dotsBody = 80;
  double dotsSquat = 140;
  double dotsBench = 100;
  double dotsDeadlift = 180;
  bool _dotsSeeded = false;
  String ffmiSex = 'male';
  double ffmiHeight = 175;
  double ffmiWeight = 75;
  double ffmiBf = 15;
  String protGoal = 'hold';
  double protWeight = 75;
  double waterWeight = 75;
  int waterMinutes = 60;

  static const dotsLifts = [
    (main: ['qXTaZnJ', 'zG0zs85', 's7HX1BY', 'W9pFVv1', 'vR1vold', 'gfk9kD4'], other: ['NNoHCEA', '5VCj6iH', 'yn8yg1r', 'kettlebell-goblet-squat']),
    (main: ['EIeI8Vf', 'JsKq9so', 'J6Dx1Mu', 'reverse-grip-bench-press', '3TZduzM'], other: ['GrO65fd', 'trqKQv2', 'WcHl7ru']),
    (main: ['ila4NZS', 'KgI0tqW'], other: ['trap-bar-deadlift', 'wQ2c4XD']),
  ];

  ({String id, double kg})? _bestOf(List<String> ids) {
    ({String id, double kg})? top;
    for (final id in ids) {
      final kg = _round1(bestLift(id));
      if (kg > 0 && (top == null || kg > top.kg)) top = (id: id, kg: kg);
    }
    return top;
  }

  List<({String id, double kg})?> get trainedLifts => [for (final l in dotsLifts) _bestOf(l.main) ?? _bestOf(l.other)];

  bool get liftsDiffer {
    final now = [dotsSquat, dotsBench, dotsDeadlift];
    return trainedLifts.indexed.any((e) => e.$2 != null && (e.$2!.kg - now[e.$1]).abs() > 0.05);
  }

  void useTrainedLifts() {
    _takeTrainedLifts();
    notifyListeners();
  }

  void _takeTrainedLifts() {
    final best = trainedLifts;
    dotsSquat = best[0]?.kg ?? dotsSquat;
    dotsBench = best[1]?.kg ?? dotsBench;
    dotsDeadlift = best[2]?.kg ?? dotsDeadlift;
  }

  void _seedCalculatorsFromProfile() {
    calAge = profile.age;
    calHeight = profile.heightCm;
    calWeight = profile.weightKg;
    calSex = profile.sex;
    calActivity = profile.activity;
    bmiHeight = profile.heightCm;
    bmiWeight = profile.weightKg;
    bfHeight = profile.heightCm;
    bfSex = profile.sex;
    dotsBody = profile.weightKg;
    dotsSex = profile.sex;
    ffmiHeight = profile.heightCm;
    ffmiWeight = profile.weightKg;
    ffmiSex = profile.sex;
    protWeight = profile.weightKg;
    waterWeight = profile.weightKg;
  }

  double bestLift(String id) => 0;

  double lastGirth(String key) => 0;

  void _seedBf() {
    final neck = lastGirth('neck');
    final waist = lastGirth(bfSex == 'male' ? 'abdomen' : 'waist');
    final hips = lastGirth('hips');
    if (neck > 0) bfNeck = _clamp(neck, 20, 60);
    if (waist > 0) bfWaist = _clamp(waist, 40, 200);
    if (hips > 0) bfHip = _clamp(hips, 40, 200);
  }

  void _seedDots() {
    if (_dotsSeeded) return;
    _dotsSeeded = true;
    _takeTrainedLifts();
  }

  void goTools() => pushRoute('tools');

  void openTool(String id) {
    if (id == 'dots' || id == 'wilks') _seedDots();
    if (id == 'bf') _seedBf();
    activeToolId = id;
    pushRoute('tools-detail');
  }

  void selectTool(String id) {
    if (id == 'dots' || id == 'wilks') _seedDots();
    if (id == 'bf') _seedBf();
    activeToolId = id;
    notifyListeners();
  }

  void closeTool() => popRoute(fallback: 'tools');

  void backFromTools() => popRoute();

  double get rmResult => _round1(rmWeight * (1 + rmReps / 30));

  double get bmiVal => _round1(bmiWeight / math.pow(bmiHeight / 100, 2));

  String get bmiCat {
    final v = bmiVal;
    if (v < 18.5) return 'Underweight';
    if (v < 25) return 'Normal';
    if (v < 30) return 'Overweight';
    return 'Obese';
  }

  double get _bmr => calSex == 'male'
      ? 10 * calWeight + 6.25 * calHeight - 5 * calAge + 5
      : 10 * calWeight + 6.25 * calHeight - 5 * calAge - 161;

  int get tdee => (_bmr * calActivity).round();

  int get calProtein => (tdee * 0.3 / 4).round();

  int get calCarbs => (tdee * 0.4 / 4).round();

  int get calFat => (tdee * 0.3 / 9).round();

  double? get suggestedActivity {
    if (sessions.isEmpty) return null;
    final since = DateTime.now().subtract(const Duration(days: 28));
    final days = {for (final s in sessions) if (s.date.isAfter(since)) DateUtils.dateOnly(s.day)};
    final perWeek = days.length / 4;
    if (perWeek < 1) return 1.2;
    if (perWeek < 3) return 1.375;
    if (perWeek < 5.5) return 1.55;
    return 1.725;
  }

  String get activityLabel {
    if (calActivity == 1.2) return 'Sedentary';
    if (calActivity == 1.375) return 'Light';
    if (calActivity == 1.725) return 'Active';
    return 'Moderate';
  }

  double _log10(double x) => math.log(x) / math.ln10;

  double get bfVal {
    double v;

    if (bfSex == 'male') {
      final girth = math.max(1.0, bfWaist - bfNeck);
      v = 495 / (1.0324 - 0.19077 * _log10(girth) + 0.15456 * _log10(bfHeight)) - 450;
    } else {
      final girth = math.max(1.0, bfWaist + bfHip - bfNeck);
      v = 495 / (1.29579 - 0.35004 * _log10(girth) + 0.221 * _log10(bfHeight)) - 450;
    }
    return _round1(math.max(3, math.min(50, v)));
  }

  List<double> get barOptions => isLb ? const [45, 35, 15] : const [20, 15, 10];

  List<double> get plateSizes =>
      isLb ? const [45, 35, 25, 10, 5, 2.5, 1.25] : const [25, 20, 15, 10, 5, 2.5, 2, 1.25, 1, 0.5];

  List<double> plateSizesAt(GymPlace place) => [
        ...plateSizes,
        for (final kg in place.plates.keys)
          if (!plateSizes.any((s) => (fromDisplayWeight(s) - kg).abs() < 0.05)) _roundWeight(toDisplayWeight(kg)),
      ]..sort((a, b) => b.compareTo(a));

  List<double> get _plateSteps =>
      isLb ? const [45, 35, 25, 10, 5, 2.5] : const [25, 20, 15, 10, 5, 2.5, 1.25];

  List<({double weight, int count})> get plateBreakdown =>
      platesPerSide(toDisplayWeight(plateTarget), plateBarDisplay);

  double get defaultBar {
    final placeBar = placeBarKg;
    if (placeBar != null) return _roundWeight(toDisplayWeight(placeBar));
    final own = plateBar;
    if (own != null) return _roundWeight(toDisplayWeight(own));
    return isLb ? 45 : 20;
  }

  Map<double, int>? get plateStockDisplay {
    final stock = plateStockKg;
    if (stock == null) return null;
    return {for (final e in stock.entries) _roundWeight(toDisplayWeight(e.key)): e.value};
  }

  List<({double weight, int count})> platesPerSide(double displayTarget, double displayBar) {
    final stock = plateStockDisplay;
    final steps = stock == null
        ? _plateSteps
        : (stock.keys.toList()..sort((a, b) => b.compareTo(a)));
    double perSide = math.max(0, (displayTarget - displayBar) / 2);
    final out = <({double weight, int count})>[];
    for (final p in steps) {
      var count = (perSide / p + 1e-6).floor();
      if (stock != null) count = math.min(count, stock[p] ?? 0);
      if (count > 0) {
        out.add((weight: p, count: count));
        perSide = _round1(perSide - count * p);
      }
    }
    return out;
  }

  double loadableTotal(double displayTarget, double displayBar) {
    final parts = platesPerSide(displayTarget, displayBar);
    return _round1(displayBar + parts.fold<double>(0, (a, p) => a + p.weight * p.count) * 2);
  }

  bool hasOwnBar(String id) => exerciseBar.containsKey(id);

  double barFor(String id, {String equipment = 'Barbell'}) {
    final kg = exerciseBar[id];
    if (kg != null) return _roundWeight(toDisplayWeight(kg));
    return equipment == 'Barbell' ? defaultBar : 0;
  }

  void setExerciseBar(String id, double? displayKg) {
    if (displayKg == null) {
      exerciseBar.remove(id);
    } else {
      exerciseBar[id] = fromDisplayWeight(displayKg.clamp(0, isLb ? 1100 : 500).toDouble());
    }
    _persist();
    notifyListeners();
  }

  String? plateHint(String equipment, double weightKg, {String id = ''}) {
    if (equipment != 'Barbell' && !hasOwnBar(id)) return null;
    final bar = barFor(id, equipment: equipment);
    final target = _roundWeight(toDisplayWeight(weightKg));
    if (target <= bar) return null;
    final parts = platesPerSide(target, bar);
    if (parts.isEmpty) return null;
    return parts
        .map((p) => p.count == 1 ? fmt(p.weight) : '${fmt(p.weight)}×${p.count}')
        .join(' · ');
  }

  bool get customRamp =>
      warmupRamp.length != kWarmupRamp.length || [for (var i = 0; i < warmupRamp.length; i++) warmupRamp[i] != kWarmupRamp[i]].any((x) => x);

  void _setRamp(List<(int, int)> ramp) {
    warmupRamp = [...ramp];
    _persist();
    notifyListeners();
  }

  void setRampStep(int i, {int? pct, int? reps}) {
    if (i < 0 || i >= warmupRamp.length) return;
    final r = [...warmupRamp];
    final lo = i > 0 ? r[i - 1].$1 + 5 : 20;
    final hi = i < r.length - 1 ? r[i + 1].$1 - 5 : 95;
    r[i] = ((pct ?? r[i].$1).clamp(lo, math.max(lo, hi)), (reps ?? r[i].$2).clamp(1, 20));
    _setRamp(r);
  }

  void addRampStep() {
    if (warmupRamp.length >= 6) return;
    final top = warmupRamp.isEmpty ? 30 : warmupRamp.last.$1;
    final pct = math.min(95, top + 10);
    if (pct <= top) return;
    _setRamp([...warmupRamp, (pct, warmupRamp.isEmpty ? 5 : math.max(1, warmupRamp.last.$2 - 2))]);
  }

  void removeRampStep(int i) {
    if (warmupRamp.length <= 1 || i < 0 || i >= warmupRamp.length) return;
    _setRamp([...warmupRamp]..removeAt(i));
  }

  void resetRamp() => _setRamp(kWarmupRamp);

  List<({String pct, int reps, double weight})> get warmupSets {
    final spec = warmupRamp;
    final step = isLb ? 5.0 : 2.5;
    final target = toDisplayWeight(warmupTarget);
    return spec
        .map((s) => (
              pct: '${s.$1}\u00A0%',
              reps: s.$2,
              weight: _roundTo(target * s.$1 / 100, step),
            ))
        .toList();
  }

  void bumpTool(void Function() apply) {
    apply();
    notifyListeners();
  }

  double _clamp(double v, double? min, double? max) {
    if (min != null) v = math.max(min, v);
    if (max != null) v = math.min(max, v);
    return (v * 100).round() / 100;
  }

  void bumpRmWeight(double d) { rmWeight = _clamp(rmWeight + d, 0, null); notifyListeners(); }

  void bumpRmPct(int d) { rmPct = (rmPct + d).clamp(30, 100); notifyListeners(); }

  double get rmAtPct {
    final target = toDisplayWeight(rmResult * rmPct / 100);
    final bar = defaultBar;
    return target <= bar ? _roundTo(target, isLb ? 5.0 : 2.5) : loadableTotal(target, bar);
  }

  void bumpRmReps(int d) { rmReps = _clamp(rmReps + d.toDouble(), 1, 20).round(); notifyListeners(); }

  void bumpBmiHeight(double d) { bmiHeight = _clamp(bmiHeight + d, 100, 250); notifyListeners(); }

  void bumpBmiWeight(double d) { bmiWeight = _clamp(bmiWeight + d, 30, 250); notifyListeners(); }

  void bumpCalAge(int d) { calAge = _clamp(calAge + d.toDouble(), 10, 90).round(); notifyListeners(); }

  void bumpCalHeight(double d) { calHeight = _clamp(calHeight + d, 100, 250); notifyListeners(); }

  void bumpCalWeight(double d) { calWeight = _clamp(calWeight + d, 30, 250); notifyListeners(); }

  void setCalSex(String s) { calSex = s; notifyListeners(); }

  void setCalActivity(double a) { calActivity = a; notifyListeners(); }

  void bumpBfHeight(double d) { bfHeight = _clamp(bfHeight + d, 100, 250); notifyListeners(); }

  void bumpBfNeck(double d) { bfNeck = _clamp(bfNeck + d, 20, 60); notifyListeners(); }

  void bumpBfWaist(double d) { bfWaist = _clamp(bfWaist + d, 40, 200); notifyListeners(); }

  void bumpBfHip(double d) { bfHip = _clamp(bfHip + d, 40, 200); notifyListeners(); }

  void setBfSex(String s) {
    bfSex = s;
    _seedBf();
    notifyListeners();
  }

  void bumpPlateTarget(double d) { plateTarget = _clamp(plateTarget + d, 0, null); notifyListeners(); }

  void setPlateBar(double b) {
    plateBar = fromDisplayWeight(b.clamp(0, isLb ? 220 : 100).toDouble());
    _persist();
    notifyListeners();
  }

  double get plateBarDisplay {
    final own = plateBar;
    return own == null ? (isLb ? 45 : 20) : _roundWeight(toDisplayWeight(own));
  }

  static double _effortShare(int reps, double rpe) => rpePercent(reps, rpe) ?? 1 / (1 + reps / 30);

  double get rpeOneRm => _round1(rpeWeight / _effortShare(rpeReps, rpeRpe));

  double get rpeResult {
    final kg = rpeOneRm * _effortShare(rpeTargetReps, rpeTargetRpe);
    return fromDisplayWeight(_roundTo(toDisplayWeight(kg), isLb ? 5.0 : 2.5));
  }

  void bumpRpeWeight(double d) { rpeWeight = _clamp(rpeWeight + d, 0, null); notifyListeners(); }

  void bumpRpeReps(int d) { rpeReps = (rpeReps + d).clamp(1, 12); notifyListeners(); }

  void bumpRpe(double d) { rpeRpe = (rpeRpe + d).clamp(6, 10).toDouble(); notifyListeners(); }

  void bumpRpeTargetReps(int d) { rpeTargetReps = (rpeTargetReps + d).clamp(1, 12); notifyListeners(); }

  void bumpRpeTarget(double d) { rpeTargetRpe = (rpeTargetRpe + d).clamp(6, 10).toDouble(); notifyListeners(); }

  double get dotsTotal => dotsSquat + dotsBench + dotsDeadlift;

  double get dotsScore {
    final male = dotsSex == 'male';
    final bw = dotsBody.clamp(40, male ? 210 : 150).toDouble();
    final c = male
        ? const [-307.75076, 24.0900756, -0.1918759221, 0.0007391293, -0.000001093]
        : const [-57.96288, 13.6175032, -0.1126655495, 0.0005158568, -0.0000010706];
    final den = c[0] + c[1] * bw + c[2] * bw * bw + c[3] * math.pow(bw, 3) + c[4] * math.pow(bw, 4);
    return _round1(dotsTotal * 500 / den);
  }

  int get dotsLevel => strengthLevel(dotsScore);

  double get wilksScore {
    final male = dotsSex == 'male';
    final bw = dotsBody.clamp(male ? 40 : 26.51, male ? 201.9 : 154.53).toDouble();
    final c = male
        ? const [-216.0475144, 16.2606339, -0.002388645, -0.00113732, 7.01863e-6, -1.291e-8]
        : const [594.31747775582, -27.23842536447, 0.82112226871, -0.00930733913, 4.731582e-5, -9.054e-8];
    var den = 0.0;
    for (var i = 0; i < c.length; i++) {
      den += c[i] * math.pow(bw, i);
    }
    return _round1(dotsTotal * 500 / den);
  }

  int get wilksLevel => strengthLevel(wilksScore);

  static int strengthLevel(double s) {
    if (s < 250) return 0;
    if (s < 325) return 1;
    if (s < 400) return 2;
    if (s < 475) return 3;
    return 4;
  }

  void setDotsSex(String s) { dotsSex = s; notifyListeners(); }

  void bumpDotsBody(double d) { dotsBody = _clamp(dotsBody + d, 30, 250); notifyListeners(); }

  void bumpDotsSquat(double d) { dotsSquat = _clamp(dotsSquat + d, 0, null); notifyListeners(); }

  void bumpDotsBench(double d) { dotsBench = _clamp(dotsBench + d, 0, null); notifyListeners(); }

  void bumpDotsDeadlift(double d) { dotsDeadlift = _clamp(dotsDeadlift + d, 0, null); notifyListeners(); }

  double get ffmiLean => ffmiWeight * (1 - ffmiBf / 100);

  double get ffmiScore {
    final m = ffmiHeight / 100;
    return _round1(ffmiLean / (m * m) + 6.1 * (1.8 - m));
  }

  int get ffmiLevel {
    final s = ffmiScore + (ffmiSex == 'male' ? 0 : 3);
    if (s < 18) return 0;
    if (s < 20) return 1;
    if (s < 22) return 2;
    if (s < 25) return 3;
    return 4;
  }

  void setFfmiSex(String s) { ffmiSex = s; notifyListeners(); }

  void bumpFfmiHeight(double d) { ffmiHeight = _clamp(ffmiHeight + d, 100, 250); notifyListeners(); }

  void bumpFfmiWeight(double d) { ffmiWeight = _clamp(ffmiWeight + d, 30, 300); notifyListeners(); }

  void bumpFfmiBf(double d) { ffmiBf = _clamp(ffmiBf + d, 3, 60); notifyListeners(); }

  void bumpWarmupTarget(double d) { warmupTarget = _clamp(warmupTarget + d, 0, null); notifyListeners(); }

  (double, double) get _protPerKg => switch (protGoal) {
        'lose' => (1.8, 2.2),
        'gain' => (1.6, 2.2),
        _ => (1.4, 1.8),
      };

  int get protLow => (protWeight * _protPerKg.$1 / 5).round() * 5;

  int get protHigh => (protWeight * _protPerKg.$2 / 5).round() * 5;

  double get waterLiters => _round1((waterWeight * 35 + waterMinutes * 12) / 1000);

  void setProtGoal(String g) { protGoal = g; notifyListeners(); }

  void bumpProtWeight(double d) { protWeight = _clamp(protWeight + d, 30, 300); notifyListeners(); }

  void bumpWaterWeight(double d) { waterWeight = _clamp(waterWeight + d, 30, 300); notifyListeners(); }

  void bumpWaterMinutes(int d) { waterMinutes = (waterMinutes + d).clamp(0, 300); notifyListeners(); }
}
