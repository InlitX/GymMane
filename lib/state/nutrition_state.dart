part of 'fit_state.dart';

mixin NutritionState on FitCore, ToolsState, StatsState {
  final List<FoodItem> foods = [];
  final List<FoodEntry> foodLog = [];
  final List<WaterSip> waterLog = [];
  final List<Supplement> supplements = [];
  final List<Recipe> recipes = [];
  final Set<String> archivedRecipes = {};
  final Set<String> archivedFoods = {};
  final Set<String> archivedPlans = {};
  final Set<String> archivedSupps = {};
  bool showArchivedFoods = false;
  bool showArchivedPlans = false;
  bool showArchivedSupps = false;
  bool showArchivedRecipes = false;
  final List<Batch> batches = [];
  final List<String> favoriteFoods = [];
  final List<MealPlan> mealPlans = [];
  final Map<int, String> mealWeek = {};
  final List<MealSlot> mealSlots = [...kDefaultMeals];
  final Set<Tracker> trackers = {...Tracker.values}..removeAll(kTrackersOffByDefault);
  final Map<String, Set<String>> supplementsTaken = {};
  NutritionGoals nutritionGoals = const NutritionGoals();
  bool nutritionGoalsSet = false;
  NutritionGoals? restGoals;
  bool addBurned = false;
  bool nutritionBeta = true;
  bool useKj = false;
  bool goalsPercent = false;
  bool vesselMotion = true;
  bool hcFood = false;
  Map<String, int>? _hcFoodSent;
  Timer? _hcFoodTimer;
  bool _hcFoodBusy = false;
  double weightGoalKg = 0;
  int? supplementReminderMin;
  String shakeFoodId = '';
  final List<String> shakeFoods = [];
  DateTime nutritionDay = todayDate();
  DateTime _nutritionSetOn = todayDate();
  int _foodSeq = 0;

  static String _dk(DateTime at) {
    final d = dayOf(at);
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  bool get nutritionOnToday => todayDate() == nutritionDay;

  String _newId(String prefix) => '$prefix${DateTime.now().microsecondsSinceEpoch}-${_foodSeq++}';

  NutritionGoals get activeGoals => nutritionGoalsSet ? nutritionGoals : suggestedGoals;

  double get _nutritionWeight {
    final w = latestBodyweight?.kg ?? profile.weightKg;
    return w > 0 ? w : 75;
  }

  NutritionGoals get suggestedGoals {
    final kg = _nutritionWeight;
    final base = tdee > 0 ? tdee : (kg * 30).round();
    final aim = weightGoalKg <= 0 ? 0.0 : weightGoalKg - kg;
    final cutting = aim < -0.5, bulking = aim > 0.5;
    final kcal = (base + (cutting ? -500 : bulking ? 300 : 0)).clamp(1200, 9000).toInt();
    final protein = (kg * (cutting ? 2.0 : 1.8)).round();
    final fat = (kg * 0.8).round();
    final carbs = math.max(0, ((kcal - protein * 4 - fat * 9) / 4).round());
    final water = ((kg * 35) / 250).round() * 250;
    return NutritionGoals(
      kcal: kcal,
      protein: protein,
      carbs: carbs,
      fat: fat,
      waterMl: water.clamp(1000, 6000),
      glassMl: nutritionGoals.glassMl,
      fiber: (kcal * 14 / 1000).round().clamp(15, 60),
      sugar: nutritionGoals.sugar,
      sodium: nutritionGoals.sodium,
      iron: nutritionGoals.iron,
      potassium: nutritionGoals.potassium,
    );
  }

  void setNutritionGoals(NutritionGoals g) {
    nutritionGoals = g;
    nutritionGoalsSet = true;
    _persistFood();
    notifyListeners();
  }

  void useSuggestedGoals() => setNutritionGoals(suggestedGoals);

  void setRestGoals(NutritionGoals? g) {
    restGoals = g;
    _persistFood();
    notifyListeners();
  }

  void splitRestGoals(bool on) {
    final g = activeGoals;
    final kcal = (g.kcal * 0.85 / 10).round() * 10;
    final carbs = math.max(10, g.carbs - ((g.kcal - kcal) / 4).round());
    setRestGoals(on ? g.copyWith(kcal: kcal, carbs: carbs) : null);
  }

  bool isTrainingDay(DateTime day) {
    final key = _dayKey(day);
    if (_sessionsOnDay(key).isNotEmpty || _sessionsOnDay(shiftDays(key, -1)).any((s) => _dayKey(s.date) == key)) return true;
    if (key.isBefore(todayDate())) return false;
    return hasPlanOn(key);
  }

  NutritionGoals goalsFor(DateTime day) {
    final rest = restGoals;
    if (rest == null || isTrainingDay(day)) return activeGoals;
    final a = activeGoals;
    return rest.copyWith(
        waterMl: a.waterMl,
        glassMl: a.glassMl,
        fiber: a.fiber,
        sugar: a.sugar,
        sodium: a.sodium,
        iron: a.iron,
        potassium: a.potassium);
  }

  int ironGoal(NutritionGoals g) => g.iron > 0 ? g.iron : (profile.sex == 'female' ? 18 : 8);

  int potassiumGoal(NutritionGoals g) => g.potassium > 0 ? g.potassium : (profile.sex == 'female' ? 2600 : 3400);

  ({int known, int total}) mineralsCoverage(DateTime day) {
    final items = entriesOn(day).where((e) => e.total.kcal > 0).toList();
    return (known: items.where((e) => e.total.hasMinerals).length, total: items.length);
  }

  static const double _liftMet = 5;

  int burnedOn(DateTime day) {
    final key = _dayKey(day);
    var kcal = 0.0;
    for (final s in _sessionsOnDay(key)) {
      var cardioSec = 0;
      for (final e in s.exercises) {
        final c = cardioKcal(s, e);
        if (c == null) continue;
        kcal += c.active;
        cardioSec += c.sec;
      }
      kcal += (_liftMet - 1) * _nutritionWeight * math.max(0, s.durationSec - cardioSec) / 3600;
    }
    return kcal.round();
  }

  int kcalBudgetOn(DateTime day) => goalsFor(day).kcal + (addBurned ? burnedOn(day) : 0);

  void setAddBurned(bool on) {
    addBurned = on;
    _persistFood();
    notifyListeners();
  }

  void setVesselMotion(bool on) {
    vesselMotion = on;
    _persistFood();
    notifyListeners();
  }

  void setGoalsPercent(bool on) {
    goalsPercent = on;
    _persistFood();
    notifyListeners();
  }

  void setUseKj(bool on) {
    useKj = on;
    _persistFood();
    notifyListeners();
  }

  int energyOf(num kcal) => (useKj ? kcal * 4.184 : kcal).round();

  double kcalFromShown(double v) => useKj ? v / 4.184 : v;

  String get energyUnit => useKj ? 'kJ' : 'kcal';

  String weightAim = '';

  void setWeightAim(String aim) {
    weightAim = const {'lose', 'gain', 'hold'}.contains(aim) ? aim : '';
    _persistFood();
    notifyListeners();
  }

  String get effectiveWeightAim {
    if (weightAim.isNotEmpty) return weightAim;
    final kg = latestBodyweight?.kg ?? 0;
    if (weightGoalKg <= 0 || kg <= 0) return '';
    final gap = weightGoalKg - kg;
    if (gap.abs() < kg * 0.01) return 'hold';
    return gap < 0 ? 'lose' : 'gain';
  }

  static const paceCorridors = {'lose': (-1.0, -0.5), 'gain': (0.25, 0.5), 'hold': (-0.25, 0.25)};

  ({double kgPerWeek, double pctPerWeek})? get weightPace {
    final now = DateTime.now();
    final from = now.subtract(const Duration(days: 21));
    final pts = [for (final b in bodyweight) if (!b.date.isBefore(from)) b]
      ..sort((a, b) => a.date.compareTo(b.date));
    if (pts.length < 3 || pts.last.date.difference(pts.first.date).inDays < 7) return null;
    final xs = [for (final p in pts) p.date.difference(pts.first.date).inMinutes / 1440];
    final ys = [for (final p in pts) p.kg];
    final mx = xs.reduce((a, b) => a + b) / xs.length;
    final my = ys.reduce((a, b) => a + b) / ys.length;
    var num = 0.0, den = 0.0;
    for (var i = 0; i < xs.length; i++) {
      num += (xs[i] - mx) * (ys[i] - my);
      den += (xs[i] - mx) * (xs[i] - mx);
    }
    if (den <= 0 || my <= 0) return null;
    final perWeek = num / den * 7;
    return (kgPerWeek: perWeek, pctPerWeek: perWeek / my * 100);
  }

  String? get weightPaceStatus {
    final pace = weightPace;
    final band = paceCorridors[effectiveWeightAim];
    if (pace == null || band == null) return null;
    final p = pace.pctPerWeek;
    final (lo, hi) = band;
    if (p >= lo && p <= hi) return 'onPace';
    if (effectiveWeightAim == 'hold') return 'drifting';
    final towards = effectiveWeightAim == 'lose' ? p < 0 : p > 0;
    if (!towards) return 'wrongWay';
    return p.abs() > (effectiveWeightAim == 'lose' ? -lo : hi) ? 'tooFast' : 'tooSlow';
  }

  void setWeightGoal(double kg) {
    weightGoalKg = kg > 0 ? _round3(kg) : 0;
    _persistFood();
    notifyListeners();
  }

  double get nutritionWeightKg => _nutritionWeight;

  ({int days, int kcal, int protein, int kcalMet, int proteinMet})? weekNutrition([DateTime? anyDay]) {
    final ref = anyDay ?? nutritionDay;
    final start = weekStartOf(ref);
    final today = todayDate();
    var days = 0, kcalMet = 0, proteinMet = 0;
    var kcal = 0.0, protein = 0.0;
    for (var i = 0; i < 7; i++) {
      final d = shiftDays(start, i);
      if (d.isAfter(today) || entriesOn(d).isEmpty) continue;
      final total = totalOn(d);
      final goal = goalsFor(d);
      final budget = kcalBudgetOn(d);
      days++;
      kcal += total.kcal;
      protein += total.protein;
      if (budget > 0 && (total.kcal - budget).abs() <= budget * 0.1) kcalMet++;
      if (goal.protein > 0 && total.protein >= goal.protein * 0.9) proteinMet++;
    }
    if (days == 0) return null;
    return (
      days: days,
      kcal: (kcal / days).round(),
      protein: (protein / days).round(),
      kcalMet: kcalMet,
      proteinMet: proteinMet,
    );
  }

  Map<DateTime, List<FoodEntry>>? _foodByDay;
  int _foodByDayLen = -1;
  Map<DateTime, List<WaterSip>>? _waterByDay;
  int _waterByDayLen = -1;

  List<FoodItem>? _byUse;
  List<FoodItem>? _recent;
  int _cacheLen = -1;

  void _dropCaches() {
    _foodByDay = null;
    _waterByDay = null;
    _byUse = null;
    _recent = null;
  }

  (int, int) _cacheRev = (-1, -1);

  void _freshen() {
    final rev = (_dataRev, _foodRev);
    if (_cacheRev == rev) return;
    _cacheRev = rev;
    _byUse = null;
    _recent = null;
    if (_indexCutoff != dayCutoffHour || !listEquals(_foodSeen, foodLog)) {
      _foodByDay = null;
      _foodSeen = List.of(foodLog);
    }
    if (_indexCutoff != dayCutoffHour || !listEquals(_waterSeen, waterLog)) {
      _waterByDay = null;
      _waterSeen = List.of(waterLog);
    }
    _indexCutoff = dayCutoffHour;
  }

  List<FoodEntry> _foodSeen = const [];
  List<WaterSip> _waterSeen = const [];
  int _indexCutoff = -1;

  bool _cacheStale() {
    _freshen();
    if (_cacheLen == foodLog.length) return false;
    _cacheLen = foodLog.length;
    _byUse = null;
    _recent = null;
    return true;
  }

  Map<DateTime, List<FoodEntry>> get _foodIndex {
    _freshen();
    var index = _foodByDay;
    if (index == null || _foodByDayLen != foodLog.length) {
      index = <DateTime, List<FoodEntry>>{};
      for (final e in foodLog) {
        index.putIfAbsent(_dayKey(e.at), () => []).add(e);
      }
      for (final list in index.values) {
        list.sort((a, b) => a.at.compareTo(b.at));
      }
      _foodByDay = index;
      _foodByDayLen = foodLog.length;
    }
    return index;
  }

  List<FoodEntry> entriesOn(DateTime day) => [...?_foodIndex[_dayKey(day)]];

  Macros totalOn(DateTime day) => entriesOn(day).fold(Macros.zero, (s, e) => s + e.total);

  ({double kcal, double protein}) leftAfter(Macros adding, {Macros replacing = Macros.zero}) {
    final day = nutritionDay;
    final eaten = totalOn(day) + replacing * -1 + adding;
    return (kcal: kcalBudgetOn(day) - eaten.kcal, protein: goalsFor(day).protein - eaten.protein);
  }

  double? fillGrams(FoodItem food, {Macros replacing = Macros.zero}) {
    if (!food.byWeight || food.macros.kcal <= 0) return null;
    final left = leftAfter(Macros.zero, replacing: replacing);
    if (left.kcal <= 0) return null;
    final perGram = food.macros * (1 / food.grams);
    var grams = left.kcal / perGram.kcal;
    if (trackerOn(Tracker.protein) && perGram.protein * 100 >= 8 && left.protein > 0) {
      grams = math.min(grams, left.protein / perGram.protein);
    }
    return grams >= 1 ? grams : null;
  }

  int waterOn(DateTime day) => sipsOn(day) + waterFromFoodOn(day);

  int waterFromFoodOn(DateTime day) {
    var ml = 0;
    for (final e in entriesOn(day)) {
      ml += e.waterMl;
    }
    return ml;
  }

  Map<DateTime, List<WaterSip>> get _waterIndex {
    _freshen();
    var index = _waterByDay;
    if (index == null || _waterByDayLen != waterLog.length) {
      index = <DateTime, List<WaterSip>>{};
      for (final w in waterLog) {
        index.putIfAbsent(_dayKey(w.at), () => []).add(w);
      }
      _waterByDay = index;
      _waterByDayLen = waterLog.length;
    }
    return index;
  }

  int sipsOn(DateTime day) {
    var ml = 0;
    for (final w in _waterIndex[_dayKey(day)] ?? const <WaterSip>[]) {
      ml += w.ml;
    }
    return ml;
  }

  Set<String> takenOn(DateTime day) => supplementsTaken[_dk(day)] ?? const {};

  DateTime _stampFor(DateTime day) {
    final now = DateTime.now();
    final key = _dayKey(day);
    return key == _dayKey(now) ? now : DateTime(key.year, key.month, key.day, 12);
  }

  Meal _mealAt(DateTime at) => mealForHour(at.hour < dayCutoffHour ? at.hour + 24 : at.hour, mealSlots);

  Meal get defaultMeal {
    if (nutritionOnToday) return _mealAt(DateTime.now());
    return mealSlots.any((s) => s.meal == Meal.lunch) ? Meal.lunch : mealSlots.first.meal;
  }

  Meal? pickedMeal;

  Meal get openMeal {
    final picked = pickedMeal;
    return picked != null && mealsShown.contains(picked) ? picked : defaultMeal;
  }

  void pickMeal(Meal meal) {
    pickedMeal = meal;
    notifyListeners();
  }

  bool trackerOn(Tracker t) => trackers.contains(t);

  void setTracker(Tracker t, bool on) {
    if (on) {
      trackers.add(t);
    } else {
      trackers.remove(t);
    }
    if (t == Tracker.fasting) _syncFast();
    _persistFood();
    notifyListeners();
  }

  MealSlot? slotOf(Meal m) {
    for (final s in mealSlots) {
      if (s.meal == m) return s;
    }
    return null;
  }

  String mealLabel(Meal m) {
    final custom = slotOf(m)?.name ?? '';
    if (custom.isNotEmpty) return custom;
    if (ramadan && nutritionBeta && trackerOn(Tracker.fasting)) {
      if (m == Meal.breakfast) return t.ramadanSuhoor;
      if (m == Meal.dinner) return t.ramadanIftar;
    }
    return switch (m) {
      Meal.breakfast => t.mealBreakfast,
      Meal.lunch => t.mealLunch,
      Meal.dinner => t.mealDinner,
      Meal.snacks => t.mealSnacks,
      _ => t.mealOther,
    };
  }

  String amountLabel(double grams, bool liquid) {
    final unit = liquid ? 'ml' : 'g';
    if (!isLb) return '${fmt(grams.round().toDouble())} $unit';
    final oz = liquid ? 29.5735 : 28.3495;
    return '${fmt((grams / oz * 10).round() / 10)} ${liquid ? 'fl oz' : 'oz'}';
  }

  String servingLabel(FoodEntry e) {
    if (e.grams > 0) {
      return e.cooked > 0
          ? '${amountLabel(e.shownGrams, e.liquid)} · ${t.cookedLabel.toLowerCase()}'
          : amountLabel(e.totalGrams, e.liquid);
    }
    final serving = foodById(e.foodId)?.serving ?? '';
    if (serving.isEmpty) return e.servings == 1 ? '' : '${fmt(e.servings)} ×';
    return '${e.servings == 1 ? '' : '${fmt(e.servings)} × '}$serving';
  }

  List<Meal> get mealsShown {
    final out = [for (final s in mealSlots) s.meal];
    for (final e in entriesOn(nutritionDay)) {
      if (!out.contains(e.meal)) out.add(e.meal);
    }
    return out;
  }

  MealSlot? addMealSlot(String name) {
    final clean = name.trim();
    if (clean.isEmpty) return null;
    final slot = MealSlot(Meal(_newId('m')), name: clean);
    mealSlots.add(slot);
    _persistFood();
    notifyListeners();
    return slot;
  }

  void renameMealSlot(Meal m, String name) {
    final i = mealSlots.indexWhere((s) => s.meal == m);
    if (i < 0) return;
    mealSlots[i] = mealSlots[i].copyWith(name: name.trim());
    _persistFood();
    notifyListeners();
  }

  void moveMealSlot(Meal m, int dir) {
    final i = mealSlots.indexWhere((s) => s.meal == m);
    final j = i + dir;
    if (i < 0 || j < 0 || j >= mealSlots.length) return;
    final slot = mealSlots.removeAt(i);
    mealSlots.insert(j, slot);
    _persistFood();
    notifyListeners();
  }

  bool removeMealSlot(Meal m) {
    if (mealSlots.length <= 1) return false;
    final i = mealSlots.indexWhere((s) => s.meal == m);
    if (i < 0) return false;
    mealSlots.removeAt(i);
    final into = mealSlots[math.max(0, i - 1)].meal;
    for (var k = 0; k < foodLog.length; k++) {
      if (foodLog[k].meal == m) foodLog[k] = foodLog[k].copyWith(meal: into);
    }
    _foodByDay = null;
    for (var k = 0; k < mealPlans.length; k++) {
      final p = mealPlans[k];
      if (!p.items.any((e) => e.meal == m)) continue;
      mealPlans[k] = p.copyWith(items: [for (final e in p.items) e.meal == m ? e.copyWith(meal: into) : e]);
    }
    _persistFood();
    notifyListeners();
    return true;
  }

  FoodEntry entryFor(FoodItem food, {double servings = 1, Meal? meal, bool cooked = false}) => FoodEntry(
        id: _newId('e'),
        at: _stampFor(nutritionDay),
        meal: meal ?? defaultMeal,
        name: food.name,
        foodId: food.id,
        servings: servings <= 0 ? 1 : servings,
        grams: food.grams,
        liquid: food.liquid,
        cooked: cooked && food.canCook ? food.cookedYield : 0,
        per: food.macros,
        water: food.water,
      );

  FoodEntry logFood(FoodItem food, {double servings = 1, Meal? meal, bool cooked = false}) {
    final e = entryFor(food, servings: servings, meal: meal, cooked: cooked);
    foodLog.add(e);
    _persistFood();
    notifyListeners();
    return e;
  }

  List<FoodEntry> logEntries(Iterable<FoodEntry> items, Meal meal) => _logCopies(items, meal);

  ({int kcal, int protein, int carbs, int fat, int leftKcal, int leftProtein}) mealAiTargets(Meal meal, {required bool day}) {
    final goals = goalsFor(nutritionDay);
    final budget = kcalBudgetOn(nutritionDay);
    final today = entriesOn(nutritionDay);
    final eaten = totalOn(nutritionDay);
    final leftK = math.max(0.0, budget - eaten.kcal);
    final leftP = math.max(0.0, goals.protein - eaten.protein);
    final leftC = math.max(0.0, goals.carbs - eaten.carbs);
    final leftF = math.max(0.0, goals.fat - eaten.fat);
    if (day) {
      return (kcal: budget, protein: goals.protein, carbs: goals.carbs, fat: goals.fat, leftKcal: leftK.round(), leftProtein: leftP.round());
    }
    final empty = mealSlots.where((s) => !today.any((e) => e.meal == s.meal)).length;
    final targetEmpty = !today.any((e) => e.meal == meal);
    final divisor = math.max(1, targetEmpty ? empty : empty + 1);
    final slots = math.max(1, mealSlots.length);
    double share(double left, num goal) => left > 0 ? left / divisor : goal / slots;
    int tidy(double v, int lo, int hi, int step) => ((v / step).round() * step).clamp(lo, hi);
    return (
      kcal: tidy(share(leftK, budget), 80, 1500, 10),
      protein: tidy(share(leftP, goals.protein), 5, 150, 1),
      carbs: tidy(share(leftC, goals.carbs), 5, 300, 1),
      fat: tidy(share(leftF, goals.fat), 3, 150, 1),
      leftKcal: leftK.round(),
      leftProtein: leftP.round(),
    );
  }

  FoodEntry? logQuick(String name, Macros macros, {Meal? meal}) {
    if (macros.isEmpty) return null;
    final e = FoodEntry(
      id: _newId('e'),
      at: _stampFor(nutritionDay),
      meal: meal ?? defaultMeal,
      name: name.trim(),
      per: macros,
    );
    foodLog.add(e);
    _persistFood();
    notifyListeners();
    return e;
  }

  FoodItem? promoteEntry(String id) {
    final i = foodLog.indexWhere((e) => e.id == id);
    if (i < 0) return null;
    final e = foodLog[i];
    final name = e.name.trim();
    if (e.foodId.isNotEmpty || name.isEmpty || e.per.isEmpty) return null;
    final key = name.toLowerCase();
    final same = foods.where((f) => f.name.trim().toLowerCase() == key && f.grams == e.grams).firstOrNull;
    final food = same ?? saveFood(name: name, grams: e.grams, liquid: e.liquid, macros: e.per, water: e.water);
    for (var j = 0; j < foodLog.length; j++) {
      final x = foodLog[j];
      if (x.foodId.isEmpty && x.name.trim().toLowerCase() == key && x.grams == e.grams) {
        foodLog[j] = x.copyWith(foodId: food.id);
      }
    }
    _foodByDay = null;
    _persistFood();
    notifyListeners();
    return food;
  }

  void updateEntry(String id, {double? servings, Meal? meal}) {
    final i = foodLog.indexWhere((e) => e.id == id);
    if (i < 0) return;
    final old = foodLog[i];
    foodLog[i] = old.copyWith(servings: servings != null && servings > 0 ? servings : null, meal: meal);
    _foodByDay = null;
    _batchTake(old.foodId, foodLog[i].totalGrams - old.totalGrams);
    _persistFood();
    notifyListeners();
  }

  void moveEntryToDay(String id, DateTime day) {
    final i = foodLog.indexWhere((e) => e.id == id);
    if (i < 0) return;
    final old = foodLog[i].at;
    final at = atClock(day, old.hour, old.minute).add(Duration(seconds: old.second));
    if (_dayKey(at) == _dayKey(old)) return;
    foodLog[i] = foodLog[i].copyWith(at: at);
    _foodByDay = null;
    _persistFood();
    notifyListeners();
  }

  void editEntryValues(String id, {required String name, required Macros per}) {
    final i = foodLog.indexWhere((e) => e.id == id);
    if (i < 0 || per.isEmpty) return;
    foodLog[i] = foodLog[i].copyWith(name: name.trim().isEmpty ? null : name.trim(), per: per);
    _foodByDay = null;
    _persistFood();
    notifyListeners();
  }

  FoodItem? customOf(String libraryId) {
    for (final f in foods) {
      if (f.photo.isNotEmpty && f.photo == FoodLibrary.byId(libraryId)?.item(appLanguage).photo) return f;
    }
    return null;
  }

  FoodEntry? removeEntry(String id) {
    final i = foodLog.indexWhere((e) => e.id == id);
    if (i < 0) return null;
    final gone = foodLog.removeAt(i);
    _batchTake(gone.foodId, -gone.totalGrams);
    _persistFood();
    notifyListeners();
    return gone;
  }

  void restoreEntry(FoodEntry e) {
    if (foodLog.any((x) => x.id == e.id)) return;
    foodLog.add(e);
    _batchTake(e.foodId, e.totalGrams);
    _persistFood();
    notifyListeners();
  }

  Batch? batchById(String id) {
    for (final b in batches) {
      if (b.id == id) return b;
    }
    return null;
  }

  List<Batch> get activeBatches => [
        for (final b in batches)
          if (!b.finished) b,
      ]..sort((a, b) => b.created.compareTo(a.created));

  void _batchTake(String id, double grams) {
    if (!id.startsWith('p') || grams == 0) return;
    final i = batches.indexWhere((b) => b.id == id);
    if (i < 0) return;
    final b = batches[i];
    batches[i] = b.copyWith(leftGrams: (b.leftGrams - grams).clamp(0, b.totalGrams).toDouble());
  }

  Batch? saveBatch({String? id, required String name, required List<FoodEntry> items, double cookedGrams = 0}) {
    final clean = name.trim();
    if (clean.isEmpty || items.isEmpty) return null;
    final i = id == null ? -1 : batches.indexWhere((b) => b.id == id);
    if (i >= 0) {
      final old = batches[i];
      final eaten = old.totalGrams - old.leftGrams;
      final next = old.copyWith(name: clean, items: items, cookedGrams: cookedGrams);
      if (next.totalGrams <= 0) return null;
      batches[i] = next.copyWith(leftGrams: (next.totalGrams - eaten).clamp(0, next.totalGrams).toDouble());
      _persistFood();
      notifyListeners();
      return batches[i];
    }
    final draft = Batch(id: _newId('p'), name: clean, items: items, created: DateTime.now(), cookedGrams: cookedGrams);
    if (draft.totalGrams <= 0) return null;
    final b = draft.copyWith(leftGrams: draft.totalGrams);
    batches.add(b);
    _persistFood();
    notifyListeners();
    return b;
  }

  FoodEntry? logFromBatch(Batch batch, double grams, {Meal? meal, DateTime? day}) {
    final b = batchById(batch.id);
    if (b == null || grams <= 0 || b.totalGrams <= 0) return null;
    final take = math.min(grams, b.leftGrams);
    if (take <= 0) return null;
    final today = todayDate();
    var on = _dayKey(day ?? nutritionDay);
    final last = shiftDays(today, kNutritionDaysAhead);
    if (on.isAfter(last)) on = last;
    final e = FoodEntry(
      id: _newId('e'),
      at: _stampFor(on),
      meal: meal ?? defaultMeal,
      name: b.name,
      foodId: b.id,
      servings: take / 100,
      grams: 100,
      per: b.per100,
    );
    foodLog.add(e);
    _batchTake(b.id, take);
    _persistFood();
    notifyListeners();
    return e;
  }

  void setBatchLeft(String id, double grams) {
    final i = batches.indexWhere((b) => b.id == id);
    if (i < 0) return;
    final b = batches[i];
    batches[i] = b.copyWith(leftGrams: grams.clamp(0, b.totalGrams).toDouble());
    _persistFood();
    notifyListeners();
  }

  void setBatchPortions(String id, int portions) {
    final i = batches.indexWhere((b) => b.id == id);
    if (i < 0 || batches[i].portions == portions) return;
    batches[i] = batches[i].copyWith(portions: portions);
    _persistFood();
    notifyListeners();
  }

  void deleteBatch(String id) {
    batches.removeWhere((b) => b.id == id);
    _persistFood();
    notifyListeners();
  }

  void addWater([int? ml]) {
    final amount = ml ?? activeGoals.glassMl;
    if (amount <= 0) return;
    waterLog.add(WaterSip(_stampFor(nutritionDay), amount.clamp(1, 5000)));
    _persistFood();
    notifyListeners();
  }

  int takeWidgetLog(String pending) {
    var n = 0;
    final today = todayDate();
    for (final item in pending.split(';')) {
      final p = item.split(',');
      if (p.length != 3) continue;
      final ms = int.tryParse(p[1]);
      if (ms == null) continue;
      final at = DateTime.fromMillisecondsSinceEpoch(ms);
      final day = _dayKey(at);
      if (day.isAfter(today) || daysBetween(day, today) > 7) continue;
      if (p[0] == 'w') {
        final ml = int.tryParse(p[2]) ?? 0;
        if (ml <= 0) continue;
        waterLog.add(WaterSip(at, ml.clamp(1, 5000)));
        n++;
      } else if (p[0] == 's') {
        final food = foodById(p[2]);
        if (food == null) continue;
        foodLog.add(entryFor(food, meal: _mealAt(at)).copyWith(at: at));
        n++;
      }
    }
    if (n > 0) {
      _persistFood();
      notifyListeners();
    }
    return n;
  }

  List<WaterSip> waterSipsOn(DateTime day) => [...?_waterIndex[_dayKey(day)]];

  void removeWaterSip(WaterSip sip) {
    final i = waterLog.indexWhere((w) => identical(w, sip));
    if (i < 0) return;
    waterLog.removeAt(i);
    _persistFood();
    notifyListeners();
  }

  bool undoWater() {
    final key = _dayKey(nutritionDay);
    final i = waterLog.lastIndexWhere((w) => _dayKey(w.at) == key);
    if (i < 0) return false;
    waterLog.removeAt(i);
    _persistFood();
    notifyListeners();
    return true;
  }

  String waterLabel(int ml) {
    if (isLb) return '${(ml / 29.5735).round()} fl oz';
    if (ml >= 1000) return '${fmt((ml / 10).round() / 100)} L';
    return '$ml ml';
  }

  String waterValue(int ml) => isLb ? '${(ml / 29.5735).round()}' : fmt((ml / 10).round() / 100);

  String get waterUnit => isLb ? 'fl oz' : 'L';

  FoodItem? foodById(String id) {
    for (final f in foods) {
      if (f.id == id) return f;
    }
    return FoodLibrary.byId(id)?.item(appLanguage);
  }

  bool isFavoriteFood(String id) => favoriteFoods.contains(id);

  void toggleFavoriteFood(String id) {
    if (!favoriteFoods.remove(id)) favoriteFoods.insert(0, id);
    _persistFood();
    notifyListeners();
  }

  List<FoodItem> get favoriteFoodItems => [for (final id in favoriteFoods) ?foodById(id)];

  Recipe dishRecipe(ReadyDish d) => Recipe(
        id: '$kDishPrefix${d.id}',
        name: d.nameFor(appLanguage),
        items: [
          for (final (slug, grams, cooked) in d.items)
            if (FoodLibrary.byId('$kLibraryPrefix$slug')?.item(appLanguage) case final f?)
              entryFor(f, servings: (cooked && f.canCook ? grams / f.cookedYield : grams) / f.grams, cooked: cooked),
        ],
      );

  List<Recipe> searchDishes(String query) => [for (final d in FoodLibrary.searchDishes(query, appLanguage)) dishRecipe(d)];

  bool isOwnRecipe(String id) => recipes.any((r) => r.id == id);

  void updateRecipe(String id, List<FoodEntry> items) {
    final i = recipes.indexWhere((r) => r.id == id);
    if (i < 0 || items.isEmpty) return;
    recipes[i] = recipes[i].copyWith(items: items);
    _persistFood();
    notifyListeners();
  }

  List<Recipe> searchRecipes(String query) {
    final q = foldText(query.trim());
    return [
      for (final r in activeRecipes)
        if (q.isEmpty || foldText(r.name).contains(q)) r,
    ];
  }

  List<FoodItem> searchFoods(String query, {FoodCat? cat, String? group}) {
    final q = foldText(query.trim());
    return [
      for (final f in foodsByUse)
        if ((q.isEmpty ? !archivedFoods.contains(f.id) : foldText(f.name).contains(q)) &&
            (cat == null || f.cat == cat) &&
            (group == null || f.group == group))
          f,
    ];
  }

  final List<FoodGroup> foodGroups = [];

  FoodGroup? foodGroupById(String id) {
    for (final g in foodGroups) {
      if (g.id == id) return g;
    }
    return null;
  }

  List<FoodItem> foodsInGroup(String id) => [for (final f in foodsByUse) if (f.group == id) f];

  String addFoodGroup(String name) {
    final clean = name.trim();
    if (clean.isEmpty) return '';
    for (final g in foodGroups) {
      if (foldText(g.name) == foldText(clean)) return g.id;
    }
    final g = FoodGroup(_newId('g'), clean.length > 30 ? clean.substring(0, 30) : clean);
    foodGroups.add(g);
    _persistFood();
    notifyListeners();
    return g.id;
  }

  void renameFoodGroup(String id, String name) {
    final g = foodGroupById(id);
    final clean = name.trim();
    if (g == null || clean.isEmpty) return;
    g.name = clean.length > 30 ? clean.substring(0, 30) : clean;
    _persistFood();
    notifyListeners();
  }

  void deleteFoodGroup(String id) {
    foodGroups.removeWhere((g) => g.id == id);
    for (var i = 0; i < foods.length; i++) {
      if (foods[i].group == id) foods[i] = foods[i].copyWith(group: '');
    }
    _dropCaches();
    _persistFood();
    notifyListeners();
  }

  List<FoodItem> get recentLibraryFoods {
    _cacheStale();
    return _recent ??= _computeRecent();
  }

  List<FoodItem> _computeRecent() {
    final seen = <String>{};
    final out = <FoodItem>[];
    for (final e in [...foodLog]..sort((a, b) => b.at.compareTo(a.at))) {
      if (!e.foodId.startsWith(kLibraryPrefix) || !seen.add(e.foodId)) continue;
      final f = foodById(e.foodId);
      if (f != null) out.add(f);
      if (out.length >= 12) break;
    }
    return out;
  }

  Recipe? saveRecipe(String name, List<FoodEntry> items, {String photo = ''}) {
    final clean = name.trim();
    if (clean.isEmpty || items.isEmpty) return null;
    final r = Recipe(
      id: _newId('r'),
      name: clean,
      items: [for (final e in items) e.copyWith(id: _newId('e'))],
      photo: photo,
    );
    recipes.add(r);
    _persistFood();
    notifyListeners();
    return r;
  }

  void setRecipePhoto(String id, String photo) {
    final i = recipes.indexWhere((r) => r.id == id);
    if (i < 0) return;
    final old = recipes[i].photo;
    if (old == photo) return;
    if (old.isNotEmpty && !isAssetPhoto(old)) MediaStore.delete(old);
    recipes[i] = recipes[i].copyWith(photo: photo);
    _persistFood();
    notifyListeners();
  }

  void renameRecipe(String id, String name) {
    final i = recipes.indexWhere((r) => r.id == id);
    if (i < 0 || name.trim().isEmpty) return;
    recipes[i] = recipes[i].copyWith(name: name.trim());
    _persistFood();
    notifyListeners();
  }

  List<Recipe> get activeRecipes => [for (final r in recipes) if (!archivedRecipes.contains(r.id)) r];

  List<Recipe> get archivedRecipeList => [for (final r in recipes) if (archivedRecipes.contains(r.id)) r];

  bool isRecipeArchived(String id) => archivedRecipes.contains(id);

  void setRecipeArchived(String id, bool on) {
    if (on ? !archivedRecipes.add(id) : !archivedRecipes.remove(id)) return;
    if (archivedRecipes.isEmpty) showArchivedRecipes = false;
    _persistFood();
    notifyListeners();
  }

  List<FoodItem> get archivedFoodList => [for (final f in foodsByUse) if (archivedFoods.contains(f.id)) f];

  List<MealPlan> get activeMealPlans => [for (final p in mealPlans) if (!archivedPlans.contains(p.id)) p];

  List<MealPlan> get archivedPlanList => [for (final p in mealPlans) if (archivedPlans.contains(p.id)) p];

  List<Supplement> get activeSupplements => [for (final s in supplements) if (!archivedSupps.contains(s.id)) s];

  List<Supplement> get archivedSuppList => [for (final s in supplements) if (archivedSupps.contains(s.id)) s];

  int setFoodArchived(String id, bool on, {int star = -1}) {
    if (on ? !archivedFoods.add(id) : !archivedFoods.remove(id)) return -1;
    final at = favoriteFoods.indexOf(id);
    if (on) {
      favoriteFoods.remove(id);
    } else if (star >= 0 && at < 0) {
      favoriteFoods.insert(math.min(star, favoriteFoods.length), id);
    }
    if (archivedFoods.isEmpty) showArchivedFoods = false;
    _dropCaches();
    _persistFood();
    notifyListeners();
    return at;
  }

  List<int> setPlanArchived(String id, bool on, {List<int> restore = const []}) {
    if (on ? !archivedPlans.add(id) : !archivedPlans.remove(id)) return const [];
    final days = [for (final e in mealWeek.entries) if (e.value == id) e.key];
    if (on) {
      mealWeek.removeWhere((_, v) => v == id);
    } else {
      for (final d in restore) {
        mealWeek.putIfAbsent(d, () => id);
      }
    }
    if (archivedPlans.isEmpty) showArchivedPlans = false;
    _persistFood();
    notifyListeners();
    return on ? days : const [];
  }

  void setSuppArchived(String id, bool on) {
    if (on ? !archivedSupps.add(id) : !archivedSupps.remove(id)) return;
    if (archivedSupps.isEmpty) showArchivedSupps = false;
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  void toggleArchivedFoods() {
    showArchivedFoods = !showArchivedFoods;
    notifyListeners();
  }

  void toggleArchivedPlans() {
    showArchivedPlans = !showArchivedPlans;
    notifyListeners();
  }

  void toggleArchivedSupps() {
    showArchivedSupps = !showArchivedSupps;
    notifyListeners();
  }

  void toggleArchivedRecipes() {
    showArchivedRecipes = !showArchivedRecipes;
    notifyListeners();
  }

  void deleteRecipe(String id) {
    archivedRecipes.remove(id);
    for (final r in recipes) {
      if (r.id == id && r.photo.isNotEmpty && !isAssetPhoto(r.photo)) MediaStore.delete(r.photo);
    }
    recipes.removeWhere((r) => r.id == id);
    _persistFood();
    notifyListeners();
  }

  List<FoodEntry> _logCopies(Iterable<FoodEntry> items, Meal meal, {double factor = 1}) {
    final at = _stampFor(nutritionDay);
    final added = [
      for (final e in items) e.copyWith(id: _newId('e'), at: at, meal: meal, servings: e.servings * factor),
    ];
    if (added.isEmpty) return added;
    foodLog.addAll(added);
    for (final e in added) {
      _batchTake(e.foodId, e.totalGrams);
    }
    _persistFood();
    notifyListeners();
    return added;
  }

  MealPlan? mealPlanById(String id) {
    for (final p in mealPlans) {
      if (p.id == id) return p;
    }
    return null;
  }

  MealPlan? planOn(DateTime day) => mealPlanById(mealWeek[_dayKey(day).weekday] ?? '');

  List<int> planDays(String id) => [for (final e in mealWeek.entries) if (e.value == id) e.key]..sort();

  MealPlan createMealPlan({String name = '', bool fromDay = false}) {
    final at = DateTime.now();
    final plan = MealPlan(
      id: _newId('mp'),
      name: name.trim().isEmpty ? t.mealPlanDefault(mealPlans.length + 1) : name.trim(),
      color: mealPlans.length,
      items: fromDay ? [for (final e in entriesOn(nutritionDay)) e.copyWith(id: _newId('pe'), at: at)] : const [],
    );
    mealPlans.add(plan);
    _persistFood();
    notifyListeners();
    return plan;
  }

  String newPlanItemId() => _newId('pe');

  MealPlan draftMealPlan({bool fromDay = false}) {
    final at = DateTime.now();
    return MealPlan(
      id: '',
      name: t.mealPlanDefault(mealPlans.length + 1),
      color: mealPlans.length,
      items: fromDay ? [for (final e in entriesOn(nutritionDay)) e.copyWith(id: _newId('pe'), at: at)] : const [],
    );
  }

  MealPlan saveMealPlan(MealPlan plan, Set<int> days) {
    final clean = plan.name.trim();
    final name = clean.isEmpty ? t.mealPlanDefault(mealPlans.length + 1) : clean;
    final i = plan.id.isEmpty ? -1 : mealPlans.indexWhere((p) => p.id == plan.id);
    final saved = i < 0
        ? MealPlan(id: _newId('mp'), name: name, color: mealPlans.length, items: plan.items)
        : plan.copyWith(name: name);
    if (i < 0) {
      mealPlans.add(saved);
    } else {
      mealPlans[i] = saved;
    }
    mealWeek.removeWhere((_, v) => v == saved.id);
    for (final d in days) {
      if (d >= 1 && d <= 7) mealWeek[d] = saved.id;
    }
    _persistFood();
    notifyListeners();
    return saved;
  }

  ({int done, int total}) planProgress(MealPlan plan, DateTime day) {
    final logged = {for (final e in entriesOn(day)) e.meal};
    var done = 0, total = 0;
    for (final slot in mealSlots) {
      if (plan.itemsOf(slot.meal).isEmpty) continue;
      total++;
      if (logged.contains(slot.meal)) done++;
    }
    return (done: done, total: total);
  }

  void _putPlan(MealPlan plan) {
    final i = mealPlans.indexWhere((p) => p.id == plan.id);
    if (i < 0) return;
    mealPlans[i] = plan;
    _persistFood();
    notifyListeners();
  }

  void renameMealPlan(String id, String name) {
    final p = mealPlanById(id);
    if (p != null && name.trim().isNotEmpty) _putPlan(p.copyWith(name: name.trim()));
  }

  void addPlanItem(String id, FoodEntry e) {
    final p = mealPlanById(id);
    if (p != null) _putPlan(p.copyWith(items: [...p.items, e.copyWith(id: _newId('pe'))]));
  }

  void updatePlanItem(String id, FoodEntry e) {
    final p = mealPlanById(id);
    if (p != null) _putPlan(p.copyWith(items: [for (final x in p.items) x.id == e.id ? e : x]));
  }

  void removePlanItem(String id, String entryId) {
    final p = mealPlanById(id);
    if (p != null) _putPlan(p.copyWith(items: [for (final x in p.items) if (x.id != entryId) x]));
  }

  MealPlan? duplicateMealPlan(String id) {
    final p = mealPlanById(id);
    if (p == null) return null;
    final copy = MealPlan(
      id: _newId('mp'),
      name: '${p.name} 2',
      color: mealPlans.length,
      items: [for (final e in p.items) e.copyWith(id: _newId('pe'))],
    );
    mealPlans.add(copy);
    _persistFood();
    notifyListeners();
    return copy;
  }

  void deleteMealPlan(String id) {
    mealPlans.removeWhere((p) => p.id == id);
    archivedPlans.remove(id);
    mealWeek.removeWhere((_, v) => v == id);
    _persistFood();
    notifyListeners();
  }

  void setPlanDay(int weekday, String? id) {
    if (id == null || mealWeek[weekday] == id) {
      mealWeek.remove(weekday);
    } else {
      mealWeek[weekday] = id;
    }
    _persistFood();
    notifyListeners();
  }

  static const mealPlanTag = 'gymmane-meal-plans';

  bool isMealPlanText(String text) => text.contains(mealPlanTag);

  void moveMealPlan(String id, int dir) {
    final i = mealPlans.indexWhere((p) => p.id == id);
    if (i < 0) return;
    final off = archivedPlans.contains(id);
    var j = i + dir;
    while (j >= 0 && j < mealPlans.length && archivedPlans.contains(mealPlans[j].id) != off) {
      j += dir;
    }
    if (j < 0 || j >= mealPlans.length) return;
    final p = mealPlans.removeAt(i);
    mealPlans.insert(j, p);
    _persistFood();
    notifyListeners();
  }

  String exportMealPlansJson(List<MealPlan> chosen) {
    final plans = [for (final p in chosen) mealPlanById(p.id) ?? p];
    final used = {for (final p in plans) for (final e in p.items) e.meal.id};
    return const JsonEncoder.withIndent('  ').convert({
      'kind': mealPlanTag,
      'v': 1,
      'meals': {
        for (final s in mealSlots)
          if (used.contains(s.meal.id) && !s.isDefault) s.meal.id: s.name,
      },
      'plans': [
        for (final p in plans)
          {
            'n': p.name,
            'days': planDays(p.id),
            'i': [for (final e in p.items) e.toJson()..remove('id')..remove('at')],
          },
      ],
    });
  }

  int importMealPlans(String text) {
    final start = text.indexOf('{');
    final end = text.lastIndexOf('}');
    if (start < 0 || end <= start) return 0;
    Map<String, dynamic> data;
    try {
      data = (jsonDecode(text.substring(start, end + 1)) as Map).cast<String, dynamic>();
    } catch (_) {
      return 0;
    }
    if (data['kind'] != mealPlanTag) return 0;
    final slotIds = {for (final s in mealSlots) s.meal.id};
    final mapped = <String, Meal>{};
    final names = (data['meals'] as Map?)?.cast<String, dynamic>() ?? const {};
    names.forEach((id, name) {
      if (slotIds.contains(id) || name is! String || name.trim().isEmpty) return;
      final slot = mealSlots.where((s) => s.name.trim().toLowerCase() == name.trim().toLowerCase()).firstOrNull ??
          addMealSlot(name);
      if (slot != null) mapped[id] = slot.meal;
    });
    final spare = slotIds.contains(Meal.snacks.id) ? Meal.snacks : mealSlots.last.meal;
    var count = 0;
    final at = DateTime.now();
    for (final raw in (data['plans'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final p = raw.cast<String, dynamic>();
      final items = <FoodEntry>[];
      for (final r in (p['i'] as List?) ?? const []) {
        if (r is! Map) continue;
        final e = FoodEntry.fromJson({...r.cast<String, dynamic>(), 'id': _newId('pe'), 'at': at.toIso8601String()});
        final meal = mapped[e.meal.id] ?? (slotIds.contains(e.meal.id) ? e.meal : spare);
        final local = e.foodId.isEmpty || foodById(e.foodId) != null || e.foodId.startsWith('a:');
        items.add(FoodEntry(
          id: e.id,
          at: e.at,
          meal: meal,
          name: e.name,
          foodId: local && !e.foodId.startsWith('p') ? e.foodId : '',
          servings: e.servings,
          grams: e.grams,
          liquid: e.liquid,
          cooked: e.cooked,
          per: e.per,
          water: e.water,
        ));
      }
      final name = (p['n'] as String? ?? '').trim();
      final plan = MealPlan(
        id: _newId('mp'),
        name: name.isEmpty ? t.mealPlanDefault(mealPlans.length + 1) : name,
        color: mealPlans.length,
        items: items,
      );
      mealPlans.add(plan);
      for (final d in (p['days'] as List?) ?? const []) {
        final day = (d as num?)?.toInt();
        if (day != null && day >= 1 && day <= 7 && !mealWeek.containsKey(day)) mealWeek[day] = plan.id;
      }
      count++;
    }
    if (count > 0) {
      _persistFood();
      notifyListeners();
    }
    return count;
  }

  List<FoodEntry> logPlanMeal(MealPlan plan, Meal meal) => _logCopies(plan.itemsOf(meal), meal);

  int logPlanDay(MealPlan plan) {
    var n = 0;
    for (final slot in mealSlots) {
      if (entriesOn(nutritionDay).any((e) => e.meal == slot.meal)) continue;
      n += logPlanMeal(plan, slot.meal).length;
    }
    return n;
  }

  FoodEntry? repeatEntry(FoodEntry e) {
    final added = _logCopies([e], e.meal);
    return added.isEmpty ? null : added.first;
  }

  List<FoodEntry> logRecipe(Recipe r, {Meal? meal, double factor = 1}) =>
      _logCopies(r.items, meal ?? defaultMeal, factor: factor <= 0 ? 1 : factor);

  List<FoodEntry> copyMeal(DateTime from, Meal meal, {Meal? into}) =>
      _logCopies(entriesOn(from).where((e) => e.meal == meal), into ?? meal);

  List<FoodEntry> copyDay(DateTime from) {
    final src = entriesOn(from);
    return [
      for (final m in {for (final e in src) e.meal}) ..._logCopies(src.where((e) => e.meal == m), m),
    ];
  }

  List<FoodEntry> clearMeal(Meal meal) {
    final gone = entriesOn(nutritionDay).where((e) => e.meal == meal).toList();
    for (final e in gone) {
      foodLog.removeWhere((x) => x.id == e.id);
      _batchTake(e.foodId, -e.totalGrams);
    }
    _persistFood();
    notifyListeners();
    return gone;
  }

  void restoreEntries(List<FoodEntry> list) {
    for (final e in list) {
      if (foodLog.any((x) => x.id == e.id)) continue;
      foodLog.add(e);
      _batchTake(e.foodId, e.totalGrams);
    }
    _persistFood();
    notifyListeners();
  }

  Set<String> moveMeal(Meal from, Meal to) {
    if (from == to) return const {};
    return moveEntries({for (final e in entriesOn(nutritionDay)) if (e.meal == from) e.id}, to);
  }

  Set<String> moveEntries(Set<String> ids, Meal to) {
    final moved = <String>{};
    for (var i = 0; i < foodLog.length; i++) {
      if (!ids.contains(foodLog[i].id) || foodLog[i].meal == to) continue;
      foodLog[i] = foodLog[i].copyWith(meal: to);
      moved.add(foodLog[i].id);
    }
    if (moved.isEmpty) return moved;
    _foodByDay = null;
    _persistFood();
    notifyListeners();
    return moved;
  }

  List<DateTime> daysWithMeal(Meal? meal, {int max = 7}) {
    final out = <DateTime>[];
    final seen = <DateTime>{};
    final current = _dayKey(nutritionDay);
    for (final e in [...foodLog]..sort((a, b) => b.at.compareTo(a.at))) {
      final d = _dayKey(e.at);
      if ((meal != null && e.meal != meal) || d == current || !seen.add(d)) continue;
      out.add(d);
      if (out.length >= max) break;
    }
    return out;
  }

  Batch? batchOfEntry(FoodEntry e) => e.foodId.startsWith('p') ? batchById(e.foodId) : null;

  String photoForEntry(FoodEntry e) {
    if (e.foodId.isEmpty) return '';
    final batch = batchOfEntry(e);
    if (batch != null) {
      final items = [...batch.items]..sort((a, b) => b.grams.compareTo(a.grams));
      for (final i in items) {
        final photo = photoForEntry(i);
        if (photo.isNotEmpty) return photo;
      }
      return '';
    }
    return foodById(e.foodId)?.photo ?? '';
  }

  List<FoodItem> get foodsByUse {
    _cacheStale();
    return _byUse ??= _computeByUse();
  }

  List<FoodItem> _computeByUse() {
    final last = <String, DateTime>{};
    for (final e in foodLog) {
      if (e.foodId.isEmpty) continue;
      final seen = last[e.foodId];
      if (seen == null || e.at.isAfter(seen)) last[e.foodId] = e.at;
    }
    final out = [...foods];
    out.sort((a, b) {
      final x = last[a.id], y = last[b.id];
      if (x == null && y == null) return 0;
      if (x == null) return 1;
      if (y == null) return -1;
      return y.compareTo(x);
    });
    return out;
  }

  FoodItem saveFood({
    String? id,
    required String name,
    String photo = '',
    String serving = '',
    double grams = 0,
    bool liquid = false,
    double cookedYield = 0,
    Macros macros = Macros.zero,
    FoodCat? cat,
    int water = 0,
    String group = '',
  }) {
    final clean = name.trim();
    final groupId = foodGroupById(group) == null ? '' : group;
    final i = id == null ? -1 : foods.indexWhere((f) => f.id == id);
    if (i >= 0) {
      final old = foods[i];
      if (old.photo.isNotEmpty && old.photo != photo && !isAssetPhoto(old.photo)) MediaStore.delete(old.photo);
      foods[i] = old.copyWith(
          name: clean,
          photo: photo,
          serving: serving.trim(),
          grams: grams,
          liquid: liquid,
          macros: macros,
          cookedYield: cookedYield,
          cat: () => cat,
          water: water.clamp(0, 5000),
          group: groupId);
      _persistFood();
      notifyListeners();
      return foods[i];
    }
    final food = FoodItem(
      id: _newId('f'),
      name: clean,
      photo: photo,
      serving: serving.trim(),
      grams: grams,
      liquid: liquid,
      cookedYield: cookedYield,
      macros: macros,
      cat: cat,
      water: water.clamp(0, 5000),
      group: groupId,
    );
    foods.add(food);
    _persistFood();
    notifyListeners();
    return food;
  }

  FoodItem? get shakeFood => foodById(shakeFoodId);

  void setShakeFood(String id) {
    shakeFoodId = foodById(id) == null ? '' : id;
    if (shakeFoodId.isNotEmpty && !shakeFoods.contains(id)) shakeFoods.add(id);
    _persistFood();
    notifyListeners();
  }

  bool isShakeFood(String id) => shakeFoods.contains(id);

  List<FoodItem> get shakeFoodItems => [for (final f in foodsByUse) if (shakeFoods.contains(f.id)) f];

  void setShakeTag(String id, bool on) {
    if (on) {
      if (foodById(id) == null || shakeFoods.contains(id)) return;
      shakeFoods.add(id);
      if (shakeFood == null) shakeFoodId = id;
    } else {
      if (!shakeFoods.remove(id)) return;
      if (shakeFoodId == id) {
        final rest = shakeFoodItems;
        shakeFoodId = rest.isEmpty ? '' : rest.first.id;
      }
    }
    _persistFood();
    notifyListeners();
  }

  void deleteFood(String id) {
    final i = foods.indexWhere((f) => f.id == id);
    if (i < 0) return;
    if (shakeFoodId == id) shakeFoodId = '';
    shakeFoods.remove(id);
    favoriteFoods.remove(id);
    archivedFoods.remove(id);
    final gone = foods.removeAt(i);
    if (gone.photo.isNotEmpty && !isAssetPhoto(gone.photo)) MediaStore.delete(gone.photo);
    _persistFood();
    notifyListeners();
  }

  Supplement? addSupplement(
    String name, {
    String dose = '',
    double? amount,
    String unit = '',
    double? stock,
    String photo = '',
    int? at,
    int days = 0,
    int every = 1,
    DateTime? from,
    DateTime? until,
  }) {
    final clean = name.trim();
    if (clean.isEmpty) return null;
    final s = Supplement(
      id: _newId('s'),
      name: clean,
      dose: dose.trim(),
      amount: amount != null && amount > 0 ? amount : null,
      unit: kSuppUnits.contains(unit) ? unit : '',
      stock: stock == null ? null : math.max(0.0, stock),
      photo: photo,
      at: at,
      days: days,
      every: every,
      from: from ?? (every > 1 ? todayDate() : null),
      until: until,
    );
    supplements.add(s);
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
    return s;
  }

  void updateSupplement(
    String id, {
    String? name,
    String? dose,
    double? amount,
    bool clearAmount = false,
    String? unit,
    double? stock,
    bool clearStock = false,
    String? photo,
    int? at,
    bool clearAt = false,
    int? days,
    int? every,
    DateTime? from,
    DateTime? until,
    bool clearUntil = false,
  }) {
    final i = supplements.indexWhere((s) => s.id == id);
    if (i < 0) return;
    final old = supplements[i];
    var next = old.copyWith(
      name: name == null || name.trim().isEmpty ? null : name.trim(),
      dose: dose?.trim(),
      amount: amount != null && amount > 0 ? amount : null,
      clearAmount: clearAmount || (amount != null && amount <= 0),
      unit: unit == null ? null : (kSuppUnits.contains(unit) ? unit : ''),
      stock: stock == null ? null : math.max(0.0, stock),
      clearStock: clearStock,
      photo: photo,
      at: at,
      clearAt: clearAt,
      days: days,
      every: every,
      from: from,
      until: until,
      clearUntil: clearUntil,
    );
    if (next.every > 1 && next.from == null) next = next.copyWith(from: todayDate());
    final yesterday = shiftDays(todayDate(), -1);
    if ((next.days != old.days || next.every != old.every) && !(old.from?.isAfter(yesterday) ?? false)) {
      if (old.past.isEmpty || old.past.last.until.isBefore(yesterday)) {
        next = next.copyWith(past: [...old.past, (until: yesterday, days: old.days, every: old.every)]);
      }
    }
    if (old.photo.isNotEmpty && old.photo != next.photo && !isAssetPhoto(old.photo)) MediaStore.delete(old.photo);
    supplements[i] = next;
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  int? supplementTime(Supplement s) => s.at ?? supplementReminderMin;

  String suppUnitLabel(String unit, double amount) {
    final n = amount == 1 ? 1 : 2;
    return switch (unit) {
      'capsule' => t.suppUnitCapsule(n),
      'pill' => t.suppUnitPill(n),
      'scoop' => t.suppUnitScoop(n),
      'drop' => t.suppUnitDrop(n),
      'serving' => t.suppUnitServing(n),
      'iu' => t.suppUnitIu,
      'g' || 'mg' || 'ml' => unit,
      _ => '',
    };
  }

  String suppAmountLabel(double amount, String unit) {
    final word = suppUnitLabel(unit, amount);
    final n = amount >= 1000 && amount == amount.roundToDouble() ? groupedInt(amount.round()) : fmt((amount * 100).round() / 100);
    return word.isEmpty ? n : '$n $word';
  }

  String suppDoseLabel(Supplement s) => s.amount == null ? s.dose : suppAmountLabel(s.amount!, s.unit);

  int? suppDaysLeft(Supplement s, {DateTime? from}) {
    final stock = s.stock;
    if (stock == null) return null;
    var takes = (stock / s.perTake + 1e-9).floor();
    final today = _dayKey(from ?? todayDate());
    final takenToday = takenOn(today).contains(s.id);
    for (var i = 0; i < 1000; i++) {
      final day = shiftDays(today, i);
      if (s.until != null && day.isAfter(s.until!)) return null;
      if (!s.dueOn(day) || (i == 0 && takenToday)) continue;
      if (takes == 0) return i;
      takes--;
    }
    return null;
  }

  bool suppRunningLow(Supplement s) {
    final left = suppDaysLeft(s);
    return left != null && left <= 7;
  }

  List<Supplement> supplementsDueOn(DateTime day) => [for (final s in activeSupplements) if (s.dueOn(day)) s];

  DateTime? suppStart(Supplement s) {
    DateTime? first;
    for (final e in supplementsTaken.entries) {
      if (!e.value.contains(s.id)) continue;
      final d = DateTime.tryParse(e.key);
      if (d != null && (first == null || d.isBefore(first))) first = d;
    }
    final from = s.from;
    if (from == null) return first == null ? null : _dayKey(first);
    if (first == null) return _dayKey(from);
    return _dayKey(first.isBefore(from) ? first : from);
  }

  List<Supplement> _suppScope(String? id) =>
      [for (final s in supplements) if (id == null ? !archivedSupps.contains(s.id) : s.id == id) s];

  Map<Supplement, DateTime> _suppStarts(String? id) => {
        for (final s in _suppScope(id))
          if (suppStart(s) case final DateTime d) s: d,
      };

  ({int due, int taken}) _suppDay(DateTime d, Map<Supplement, DateTime> starts) {
    final taken = takenOn(d);
    var due = 0, done = 0;
    for (final e in starts.entries) {
      if (d.isBefore(e.value) || !e.key.dueOn(d)) continue;
      due++;
      if (taken.contains(e.key.id)) done++;
    }
    return (due: due, taken: done);
  }

  ({int due, int taken}) suppDayCount(DateTime day, {String? id}) => _suppDay(_dayKey(day), _suppStarts(id));

  ({int current, int best}) suppStreak({String? id, DateTime? today}) {
    final now = _dayKey(today ?? todayDate());
    final starts = _suppStarts(id);
    if (starts.isEmpty) return (current: 0, best: 0);
    var run = 0, best = 0;
    for (var d = starts.values.reduce((a, b) => a.isBefore(b) ? a : b); !d.isAfter(now); d = shiftDays(d, 1)) {
      final c = _suppDay(d, starts);
      if (c.due == 0) continue;
      if (c.taken >= c.due) {
        run++;
        if (run > best) best = run;
      } else if (d != now) {
        run = 0;
      }
    }
    return (current: run, best: best);
  }

  ({int due, int taken}) suppAdherence({String? id, int days = 30, DateTime? today}) {
    final now = _dayKey(today ?? todayDate());
    final starts = _suppStarts(id);
    var due = 0, taken = 0;
    for (var i = 0; i < days; i++) {
      final c = _suppDay(shiftDays(now, -i), starts);
      due += c.due;
      taken += c.taken;
    }
    return (due: due, taken: taken);
  }

  ({int due, int taken}) suppMonth(DateTime month, {String? id, DateTime? today}) {
    final now = _dayKey(today ?? todayDate());
    final starts = _suppStarts(id);
    var due = 0, taken = 0;
    for (var d = DateTime(month.year, month.month, 1); d.month == month.month && !d.isAfter(now); d = shiftDays(d, 1)) {
      final c = _suppDay(d, starts);
      due += c.due;
      taken += c.taken;
    }
    return (due: due, taken: taken);
  }

  List<({int due, int taken})> suppMonthDays(DateTime month, {String? id}) {
    final starts = _suppStarts(id);
    final count = DateTime(month.year, month.month + 1, 0).day;
    return [for (var i = 1; i <= count; i++) _suppDay(DateTime(month.year, month.month, i), starts)];
  }

  int suppTakenTotal(String id) => supplementsTaken.values.where((v) => v.contains(id)).length;

  void removeSupplement(String id) {
    final gone = supplements.where((s) => s.id == id).firstOrNull;
    if (gone != null && gone.photo.isNotEmpty && !isAssetPhoto(gone.photo)) MediaStore.delete(gone.photo);
    supplements.removeWhere((s) => s.id == id);
    archivedSupps.remove(id);
    for (final taken in supplementsTaken.values) {
      taken.remove(id);
    }
    supplementsTaken.removeWhere((_, v) => v.isEmpty);
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  Future<bool> setHcFood(bool on) async {
    if (on && !(await HealthMetrics.grantedKeys()).contains('writeNutrition')) {
      await HealthMetrics.requestKeys(['writeNutrition']);
      if (!(await HealthMetrics.grantedKeys()).contains('writeNutrition')) {
        notifyListeners();
        return false;
      }
    }
    hcFood = on;
    _hcFoodSent = on ? {} : null;
    _persistFood();
    notifyListeners();
    return true;
  }

  @override
  void afterSave() {
    if (!hcFood) return;
    _hcFoodTimer?.cancel();
    _hcFoodTimer = Timer(const Duration(seconds: 2), syncFoodToHealth);
  }

  static bool _hcFoodCounts(FoodEntry e) {
    final m = e.total;
    return m.kcal > 0 || m.protein > 0 || m.carbs > 0 || m.fat > 0;
  }

  static int _hcFoodSig(FoodEntry e) => Object.hash(jsonEncode(e.toJson()), e.at.millisecondsSinceEpoch);

  static Map<String, Object> hcFoodRecord(FoodEntry e) {
    final m = e.total;
    return {
      'id': 'gymmane-food-${e.id}',
      'at': e.at.millisecondsSinceEpoch,
      'name': e.name,
      'meal': e.meal.id,
      'kcal': m.kcal,
      'protein': m.protein,
      'carbs': m.carbs,
      'fat': m.fat,
      'fiber': m.fiber,
      'sugar': m.sugar,
      'sat': m.sat,
      'trans': m.trans,
      'mono': m.mono,
      'poly': m.poly,
      'sodium': m.sodium,
      'chol': m.chol,
      'iron': m.iron,
      'potassium': m.potassium,
    };
  }

  ({List<FoodEntry> put, List<String> gone}) hcFoodChanges(DateTime now) {
    if (!hcFood) return (put: const [], gone: const []);
    final sent = _hcFoodSent ?? const <String, int>{};
    final since = now.subtract(const Duration(days: 30));
    final soon = now.add(const Duration(minutes: 5));
    final kept = <String>{};
    final put = <FoodEntry>[];
    for (final e in foodLog) {
      if (!_hcFoodCounts(e)) continue;
      if (e.at.isAfter(soon) && sent[e.id] != _hcFoodSig(e)) continue;
      kept.add(e.id);
      if (e.at.isBefore(since) || e.at.isAfter(soon) || sent[e.id] == _hcFoodSig(e)) continue;
      put.add(e);
    }
    return (put: put, gone: [for (final id in sent.keys) if (!kept.contains(id)) id]);
  }

  Future<void> syncFoodToHealth() async {
    if (!hcFood) return;
    if (_hcFoodBusy) {
      afterSave();
      return;
    }
    _hcFoodBusy = true;
    try {
      final sent = _hcFoodSent ??= {};
      final (:put, :gone) = hcFoodChanges(DateTime.now());
      for (var i = 0; i < put.length; i += 200) {
        if (!hcFood) return;
        final part = put.sublist(i, math.min(put.length, i + 200));
        if (!await HealthMetrics.writeFoods([for (final e in part) hcFoodRecord(e)])) break;
        for (final e in part) {
          sent[e.id] = _hcFoodSig(e);
        }
      }
      if (gone.isNotEmpty && hcFood && await HealthMetrics.deleteFoods([for (final id in gone) 'gymmane-food-$id'])) {
        gone.forEach(sent.remove);
      }
    } finally {
      _hcFoodBusy = false;
    }
  }

  void reorderSupplements(List<String> ids) {
    final byId = {for (final s in supplements) s.id: s};
    final picked = [for (final id in ids) ?byId[id]];
    if (picked.length != ids.length) return;
    final next = [...picked, for (final s in supplements) if (!ids.contains(s.id)) s];
    if (listEquals([for (final s in next) s.id], [for (final s in supplements) s.id])) return;
    supplements
      ..clear()
      ..addAll(next);
    _persistFood();
    notifyListeners();
  }

  void moveSupplement(int from, int to) {
    final ids = [for (final s in activeSupplements) s.id];
    if (from < 0 || from >= ids.length) return;
    ids.insert((to > from ? to - 1 : to).clamp(0, ids.length - 1), ids.removeAt(from));
    reorderSupplements(ids);
  }

  bool get canSortSuppsByTime {
    final list = activeSupplements;
    final ids = [for (final s in list) s.id];
    return list.any((s) => s.at != null) && !listEquals(ids, _suppIdsByTime(list));
  }

  List<String> _suppIdsByTime(List<Supplement> list) {
    final sorted = [...list.indexed]..sort((a, b) {
        final x = a.$2.at, y = b.$2.at;
        if (x != y) return x == null ? 1 : (y == null ? -1 : x.compareTo(y));
        return a.$1.compareTo(b.$1);
      });
    return [for (final (_, s) in sorted) s.id];
  }

  void sortSupplementsByTime() => reorderSupplements(_suppIdsByTime(activeSupplements));

  int suppMissedSince(String id) {
    final s = supplements.where((s) => s.id == id).firstOrNull;
    final from = s?.from;
    if (s == null || from == null) return 0;
    final today = todayDate();
    var n = 0;
    for (var d = _dayKey(from); d.isBefore(today); d = shiftDays(d, 1)) {
      if (s.dueOn(d) && !takenOn(d).contains(id)) n++;
    }
    return n;
  }

  List<String> markSuppTakenSince(String id) {
    final s = supplements.where((s) => s.id == id).firstOrNull;
    final from = s?.from;
    if (s == null || from == null) return const [];
    final today = todayDate();
    final added = <String>[];
    for (var d = _dayKey(from); d.isBefore(today); d = shiftDays(d, 1)) {
      final key = _dk(d);
      if (s.dueOn(d) && supplementsTaken.putIfAbsent(key, () => <String>{}).add(id)) added.add(key);
    }
    supplementsTaken.removeWhere((_, v) => v.isEmpty);
    if (added.isEmpty) return const [];
    _persistFood();
    notifyListeners();
    return added;
  }

  void unmarkSuppTaken(String id, List<String> days) {
    for (final key in days) {
      supplementsTaken[key]?.remove(id);
    }
    supplementsTaken.removeWhere((_, v) => v.isEmpty);
    _persistFood();
    notifyListeners();
  }

  final Map<String, double> _suppSpent = {};

  void _spendSupp(int i, String day, bool take) {
    final s = supplements[i];
    final stock = s.stock;
    if (stock == null) return;
    final key = '$day ${s.id}';
    if (take) {
      final used = math.min(stock, s.perTake);
      _suppSpent[key] = used;
      supplements[i] = s.copyWith(stock: stock - used);
    } else {
      supplements[i] = s.copyWith(stock: stock + (_suppSpent.remove(key) ?? s.perTake));
    }
  }

  void toggleSupplement(String id) {
    final key = _dk(nutritionDay);
    final taken = supplementsTaken.putIfAbsent(key, () => <String>{});
    final marked = !taken.remove(id);
    if (marked) taken.add(id);
    if (taken.isEmpty) supplementsTaken.remove(key);
    final i = supplements.indexWhere((s) => s.id == id);
    if (i >= 0) _spendSupp(i, key, marked);
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  void takeSupplementsOn(DateTime day, List<String> ids) {
    final key = _dk(day);
    final taken = supplementsTaken.putIfAbsent(key, () => <String>{});
    var changed = false;
    for (final id in ids) {
      final i = supplements.indexWhere((s) => s.id == id);
      if (i < 0 || !taken.add(id)) continue;
      changed = true;
      _spendSupp(i, key, true);
    }
    if (taken.isEmpty) supplementsTaken.remove(key);
    if (!changed) return;
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  void setSupplementReminder(int? minuteOfDay) {
    supplementReminderMin = minuteOfDay?.clamp(0, 24 * 60 - 1);
    syncSupplementReminder();
    _persistFood();
    notifyListeners();
  }

  void syncSupplementReminder() {
    if (!nutritionBeta) {
      SupplementReminder.instance.cancel();
      return;
    }
    final now = DateTime.now();
    final today = _dayKey(now);
    final taken = takenOn(today);
    final due = <({DateTime at, List<Supplement> items})>[];
    for (var i = 0; i < 14; i++) {
      final day = shiftDays(today, i);
      final byTime = <int, List<Supplement>>{};
      for (final s in activeSupplements) {
        final at = supplementTime(s);
        if (at == null || !s.dueOn(day) || (i == 0 && taken.contains(s.id))) continue;
        byTime.putIfAbsent(at, () => []).add(s);
      }
      for (final e in byTime.entries) {
        final when = atClock(day, e.key ~/ 60, e.key % 60);
        if (when.isAfter(now)) due.add((at: when, items: e.value));
      }
    }
    if (due.isEmpty) {
      SupplementReminder.instance.cancel();
      return;
    }
    due.sort((a, b) => a.at.compareTo(b.at));
    SupplementReminder.instance.schedule([
      for (final d in due)
        (
          at: d.at,
          ids: [for (final s in d.items) s.id],
          names: [for (final s in d.items) s.name],
          doses: [
            for (final s in d.items)
              if (suppDoseLabel(s).isNotEmpty || _lowOn(s, d.at) != null)
                [
                  if (suppDoseLabel(s).isNotEmpty) '${s.name} ${suppDoseLabel(s)}',
                  ?_lowOn(s, d.at),
                ].join(' · '),
          ],
        ),
    ]);
  }

  String? _lowOn(Supplement s, DateTime at) {
    final left = suppDaysLeft(s);
    if (left == null) return null;
    final ahead = daysBetween(todayDate(), _dayKey(at));
    final then = left - ahead;
    if (then > 7) return null;
    return then <= 0 ? t.suppRanOut : t.suppLeftFor(then);
  }

  List<DateTime> get nutritionWeek {
    final start = shiftDays(nutritionDay, -((nutritionDay.weekday - weekStartDay + 7) % 7));
    return [for (var i = 0; i < 7; i++) shiftDays(start, i)];
  }

  double kcalPctOn(DateTime day) {
    final goal = kcalBudgetOn(day);
    return goal <= 0 ? 0 : (totalOn(day).kcal / goal).clamp(0, 1.5).toDouble();
  }

  bool get hasNutritionData =>
      foodLog.isNotEmpty || waterLog.isNotEmpty || foods.isNotEmpty || recipes.isNotEmpty || batches.isNotEmpty;

  static const kNutritionDaysAhead = 7;

  void setNutritionDay(DateTime day) {
    final key = _dayKey(day);
    final today = todayDate();
    final last = shiftDays(today, kNutritionDaysAhead);
    nutritionDay = key.isAfter(last) ? last : key;
    _nutritionSetOn = today;
    notifyListeners();
  }

  void rollNutritionDay() {
    final today = todayDate();
    if (_nutritionSetOn == today) return;
    if (nutritionDay == _nutritionSetOn) nutritionDay = today;
    _nutritionSetOn = today;
    notifyListeners();
  }

  void setNutritionBeta(bool on) {
    nutritionBeta = on;
    syncSupplementReminder();
    _syncFast();
    _persistFood();
    notifyListeners();
  }

  void goNutrition() {
    if (!nutritionBeta) return;
    nutritionDay = todayDate();
    _nutritionSetOn = nutritionDay;
    FoodLibrary.load().then((_) => notifyListeners());
    pushRoute('nutrition');
  }

  Set<String> suppFocus = {};
  int _suppFocusTicket = 0;

  void openSupplements(List<String> ids) {
    if (!nutritionBeta) return;
    if (route != 'nutrition') goNutrition();
    suppFocus = ids.toSet();
    final ticket = ++_suppFocusTicket;
    notifyListeners();
    Future.delayed(const Duration(seconds: 6), () {
      if (ticket != _suppFocusTicket) return;
      suppFocus = {};
      notifyListeners();
    });
  }

  void backFromNutrition() => popRoute();

  static const fastPresets = [12, 14, 16, 18, 20, 23];
  int fastGoalHours = 16;
  DateTime? fastStart;
  final List<FastRecord> fasts = [];

  bool get fasting => fastStart != null;

  DateTime? get fastEndsAt => fastStart?.add(Duration(hours: fastGoalHours));

  DateTime? get lastMealAt {
    final now = DateTime.now();
    final since = now.subtract(const Duration(hours: 24));
    DateTime? last;
    for (final e in foodLog) {
      if (e.at.isAfter(now) || e.at.isBefore(since) || e.at.hour == 12 && e.at.minute == 0 && e.at.second == 0) continue;
      if (last == null || e.at.isAfter(last)) last = e.at;
    }
    return last;
  }

  void startFast({DateTime? at}) {
    final now = DateTime.now();
    var start = at ?? now;
    if (start.isAfter(now)) start = now;
    final floor = now.subtract(const Duration(hours: 48));
    if (start.isBefore(floor)) start = floor;
    fastStart = start;
    _syncFast();
    _persistFood();
    notifyListeners();
  }

  void moveFastStart(DateTime at) {
    if (fastStart == null) return;
    startFast(at: at);
  }

  FastRecord? endFast() {
    final start = fastStart;
    if (start == null) return null;
    final end = DateTime.now();
    FastRecord? saved;
    if (end.difference(start).inMinutes >= 10) {
      saved = FastRecord(start, end, fastGoalHours);
      _keepFast(saved);
    }
    fastStart = null;
    _syncFast();
    _persistFood();
    notifyListeners();
    return saved;
  }

  void _keepFast(FastRecord r) {
    fasts.add(r);
    fasts.sort((a, b) => a.start.compareTo(b.start));
    if (fasts.length > 200) fasts.removeRange(0, fasts.length - 200);
  }

  String? fastProblem(DateTime start, DateTime end, {FastRecord? editing}) {
    if (end.isAfter(DateTime.now().add(const Duration(minutes: 1)))) return 'future';
    if (!end.isAfter(start)) return 'order';
    if (end.difference(start).inMinutes < 10) return 'short';
    final live = fastStart;
    if (live != null && end.isAfter(live)) return 'overlap';
    for (final r in fasts) {
      if (identical(r, editing)) continue;
      if (start.isBefore(r.end) && end.isAfter(r.start)) return 'overlap';
    }
    return null;
  }

  FastRecord? saveFast(DateTime start, DateTime end, {FastRecord? replacing}) {
    if (fastProblem(start, end, editing: replacing) != null) return null;
    if (replacing != null && !fasts.remove(replacing)) return null;
    final r = FastRecord(start, end, replacing?.goalHours ?? fastGoalHours);
    _keepFast(r);
    _persistFood();
    notifyListeners();
    return r;
  }

  void cancelFast() {
    if (fastStart == null) return;
    fastStart = null;
    _syncFast();
    _persistFood();
    notifyListeners();
  }

  void removeFast(FastRecord r) {
    if (!fasts.remove(r)) return;
    _persistFood();
    notifyListeners();
  }

  void restoreFast(FastRecord r) {
    if (fasts.contains(r)) return;
    _keepFast(r);
    _persistFood();
    notifyListeners();
  }

  void setFastGoal(int hours) {
    final h = hours.clamp(1, 72);
    if (h == fastGoalHours) return;
    fastGoalHours = h;
    _syncFast();
    _persistFood();
    notifyListeners();
  }

  bool ramadan = false;
  int suhoorMinute = 5 * 60;
  int iftarMinute = 18 * 60 + 30;
  DateTime? ramadanFrom;
  final Set<DateTime> ramadanSkipped = {};

  void setRamadan(bool on) {
    if (ramadan == on) return;
    ramadan = on;
    if (on) {
      ramadanFrom ??= todayDate();
      fastStart = null;
      _syncFast();
    }
    _persistFood();
    notifyListeners();
  }

  void setRamadanTimes({int? suhoor, int? iftar}) {
    if (suhoor != null) suhoorMinute = suhoor.clamp(0, 24 * 60 - 1);
    if (iftar != null) iftarMinute = iftar.clamp(0, 24 * 60 - 1);
    _persistFood();
    notifyListeners();
  }

  void restartRamadan() {
    ramadanFrom = todayDate();
    ramadanSkipped.clear();
    _persistFood();
    notifyListeners();
  }

  DateTime ramadanAt(DateTime day, int minute) => DateTime(day.year, day.month, day.day, minute ~/ 60, minute % 60);

  bool ramadanSkippedOn(DateTime day) => ramadanSkipped.contains(_dayKey(day));

  void toggleRamadanSkip(DateTime day) {
    final key = _dayKey(day);
    if (!ramadanSkipped.remove(key)) ramadanSkipped.add(key);
    _persistFood();
    notifyListeners();
  }

  int get ramadanDay {
    final from = ramadanFrom;
    if (from == null) return 1;
    return daysBetween(from, todayDate()) + 1;
  }

  ({int fasted, int owed}) get ramadanCount {
    final from = ramadanFrom;
    if (from == null) return (fasted: 0, owed: 0);
    final now = DateTime.now();
    final today = _dayKey(now);
    var fasted = 0, owed = 0;
    for (var d = from; !d.isAfter(today); d = shiftDays(d, 1)) {
      if (ramadanSkipped.contains(d)) {
        owed++;
      } else if (d.isBefore(today) || !now.isBefore(ramadanAt(d, iftarMinute))) {
        fasted++;
      }
    }
    return (fasted: fasted, owed: owed);
  }

  int get fastStreak {
    var n = 0;
    for (final r in fasts.reversed) {
      if (!r.reached) break;
      n++;
    }
    return n;
  }

  ({int count, int reached, Duration avg})? get fastWeek {
    final since = DateTime.now().subtract(const Duration(days: 7));
    final recent = [for (final r in fasts) if (r.end.isAfter(since)) r];
    if (recent.isEmpty) return null;
    final total = recent.fold(Duration.zero, (a, r) => a + r.length);
    return (
      count: recent.length,
      reached: recent.where((r) => r.reached).length,
      avg: Duration(minutes: total.inMinutes ~/ recent.length),
    );
  }

  void _syncFast() {
    final start = fastStart, end = fastEndsAt;
    if (!nutritionBeta || !trackerOn(Tracker.fasting) || start == null || end == null) {
      ProgressReminder.instance.cancelFast();
    } else {
      ProgressReminder.instance.showFast(start, end);
    }
  }

  Map<String, dynamic> nutritionJson() => {
        'foods': foods.map((f) => f.toJson()).toList(),
        'log': _stored('log', foodLog, (e) => e.toJson()),
        'water': waterLog.map((w) => w.toJson()).toList(),
        'supps': supplements.map((s) => s.toJson()).toList(),
        'taken': supplementsTaken.map((k, v) => MapEntry(k, v.toList())),
        'goals': nutritionGoals.toJson(),
        'goalsSet': nutritionGoalsSet,
        if (restGoals != null) 'rest': restGoals!.toJson(),
        if (addBurned) 'burned': true,
        if (!nutritionBeta) 'betaOff': true,
        if (useKj) 'kj': true,
        if (goalsPercent) 'gPct': true,
        if (!vesselMotion) 'still': true,
        if (hcFood) 'hcFood': true,
        if (weightGoalKg > 0) 'wGoal': weightGoalKg,
        if (weightAim.isNotEmpty) 'wAim': weightAim,
        'suppAt': ?supplementReminderMin,
        if (recipes.isNotEmpty) 'recipes': recipes.map((r) => r.toJson()).toList(),
        if (archivedRecipes.isNotEmpty) 'recArch': archivedRecipes.toList(),
        if (archivedFoods.isNotEmpty) 'foodArch': archivedFoods.toList(),
        if (archivedPlans.isNotEmpty) 'planArch': archivedPlans.toList(),
        if (archivedSupps.isNotEmpty) 'suppArch': archivedSupps.toList(),
        if (favoriteFoods.isNotEmpty) 'fav': favoriteFoods,
        if (batches.isNotEmpty) 'batches': batches.map((b) => b.toJson()).toList(),
        'meals': mealSlots.map((m) => m.toJson()).toList(),
        if (mealPlans.isNotEmpty) 'plans': mealPlans.map((p) => p.toJson()).toList(),
        if (mealWeek.isNotEmpty) 'planWeek': mealWeek.map((k, v) => MapEntry('$k', v)),
        'trkKnown': [for (final t in Tracker.values) t.name],
        'trackers': [for (final t in Tracker.values) if (trackers.contains(t)) t.name],
        if (shakeFoodId.isNotEmpty) 'shake': shakeFoodId,
        'shakes': shakeFoods,
        if (foodGroups.isNotEmpty) 'groups': foodGroups.map((g) => g.toJson()).toList(),
        if (fastGoalHours != 16 || fastStart != null || fasts.isNotEmpty)
          'fast': {
            'h': fastGoalHours,
            if (fastStart != null) 'on': fastStart!.toIso8601String(),
            if (fasts.isNotEmpty) 'log': fasts.map((r) => r.toJson()).toList(),
          },
        if (ramadan || ramadanFrom != null)
          'ramadan': {
            'on': ramadan,
            's': suhoorMinute,
            'i': iftarMinute,
            if (ramadanFrom != null) 'from': ramadanFrom!.toIso8601String(),
            if (ramadanSkipped.isNotEmpty) 'skip': [for (final d in ramadanSkipped) d.toIso8601String()],
          },
      };

  void loadNutrition(Map<String, dynamic>? j, {Map<String, String>? restored}) {
    _dropCaches();
    List<Map<String, dynamic>> list(String k) => [
          for (final e in (j?[k] as List?) ?? const [])
            if (e is Map) e.cast<String, dynamic>(),
        ];
    foodGroups
      ..clear()
      ..addAll(list('groups').map(FoodGroup.fromJson).nonNulls);
    foods
      ..clear()
      ..addAll(list('foods').map(FoodItem.fromJson).where((f) => f.id.isNotEmpty).map((f) {
        if (restored == null || f.photo.isEmpty || isAssetPhoto(f.photo)) return f;
        return f.copyWith(photo: restored[f.photo] ?? '');
      }));
    foodLog
      ..clear()
      ..addAll(list('log').map(FoodEntry.fromJson).where((e) => e.id.isNotEmpty));
    waterLog
      ..clear()
      ..addAll(list('water').map(WaterSip.fromJson).where((w) => w.ml > 0));
    supplements
      ..clear()
      ..addAll(list('supps').map(Supplement.fromJson).where((s) => s.id.isNotEmpty && s.name.isNotEmpty).map((s) {
        if (restored == null || s.photo.isEmpty || isAssetPhoto(s.photo)) return s;
        return s.copyWith(photo: restored[s.photo] ?? '');
      }));
    supplementsTaken.clear();
    final taken = j?['taken'];
    if (taken is Map) {
      final known = {for (final s in supplements) s.id};
      taken.forEach((k, v) {
        if (k is! String || v is! List) return;
        final ids = v.whereType<String>().where(known.contains).toSet();
        if (ids.isNotEmpty) supplementsTaken[k] = ids;
      });
    }
    nutritionGoals = NutritionGoals.fromJson((j?['goals'] as Map?)?.cast<String, dynamic>());
    nutritionGoalsSet = j?['goalsSet'] as bool? ?? false;
    final rest = j?['rest'];
    restGoals = rest is Map ? NutritionGoals.fromJson(rest.cast<String, dynamic>()) : null;
    addBurned = j?['burned'] as bool? ?? false;
    nutritionBeta = !(j?['betaOff'] as bool? ?? false);
    useKj = j?['kj'] as bool? ?? false;
    goalsPercent = j?['gPct'] as bool? ?? false;
    vesselMotion = !(j?['still'] as bool? ?? false);
    hcFood = j?['hcFood'] == true;
    final soon = DateTime.now().add(const Duration(minutes: 5));
    _hcFoodSent = hcFood
        ? _hcFoodSent ?? {for (final e in foodLog) if (_hcFoodCounts(e) && !e.at.isAfter(soon)) e.id: _hcFoodSig(e)}
        : null;
    final suppAt = (j?['suppAt'] as num?)?.toInt();
    supplementReminderMin = suppAt?.clamp(0, 24 * 60 - 1);
    final wGoal = (j?['wGoal'] as num?)?.toDouble() ?? 0;
    weightGoalKg = wGoal.isFinite && wGoal > 0 && wGoal < 500 ? wGoal : 0;
    final aim = j?['wAim'];
    weightAim = const {'lose', 'gain', 'hold'}.contains(aim) ? aim as String : '';
    recipes
      ..clear()
      ..addAll(list('recipes').map(Recipe.fromJson).where((r) => r.id.isNotEmpty && r.items.isNotEmpty).map((r) {
        if (restored == null || r.photo.isEmpty || isAssetPhoto(r.photo)) return r;
        return r.copyWith(photo: restored[r.photo] ?? '');
      }));
    archivedRecipes
      ..clear()
      ..addAll([for (final id in (j?['recArch'] as List?) ?? const []) if (id is String && recipes.any((r) => r.id == id)) id]);
    showArchivedRecipes = false;
    for (final (set, key) in [(archivedFoods, 'foodArch'), (archivedPlans, 'planArch'), (archivedSupps, 'suppArch')]) {
      set
        ..clear()
        ..addAll([for (final id in (j?[key] as List?) ?? const []) if (id is String) id]);
    }
    showArchivedFoods = false;
    showArchivedPlans = false;
    showArchivedSupps = false;
    batches
      ..clear()
      ..addAll(list('batches').map(Batch.fromJson).nonNulls);
    favoriteFoods
      ..clear()
      ..addAll({...((j?['fav'] as List?) ?? const []).whereType<String>()});
    final slots = list('meals').map(MealSlot.fromJson).nonNulls.toList();
    final ids = <String>{};
    mealSlots
      ..clear()
      ..addAll(slots.isEmpty ? kDefaultMeals : slots.where((s) => ids.add(s.meal.id)));
    mealPlans
      ..clear()
      ..addAll(list('plans').map(MealPlan.fromJson).where((p) => p.id.isNotEmpty));
    mealWeek.clear();
    final week = j?['planWeek'];
    if (week is Map) {
      week.forEach((k, v) {
        final day = int.tryParse('$k');
        if (day != null && day >= 1 && day <= 7 && v is String && mealPlans.any((p) => p.id == v)) mealWeek[day] = v;
      });
    }
    trackers.clear();
    final saved = j?['trackers'];
    if (saved is List) {
      final byName = Tracker.values.asNameMap();
      trackers.addAll(saved.whereType<String>().map((n) => byName[n]).nonNulls);
      final knownList = j?['trkKnown'];
      final known = knownList is List
          ? knownList.whereType<String>().toSet()
          : {for (final t in Tracker.values) if (t != Tracker.plans) t.name};
      trackers.addAll(Tracker.values.where((t) => !known.contains(t.name) && !kTrackersOffByDefault.contains(t)));
    } else {
      trackers.addAll(Tracker.values.where((t) => !kTrackersOffByDefault.contains(t)));
    }
    final shake = j?['shake'] as String? ?? '';
    shakeFoodId = foods.any((f) => f.id == shake) ? shake : '';
    final tagged = j?['shakes'];
    shakeFoods
      ..clear()
      ..addAll(tagged is List
          ? {...tagged.whereType<String>().where((id) => foods.any((f) => f.id == id))}
          : [if (shakeFoodId.isNotEmpty) shakeFoodId]);
    if (!shakeFoods.contains(shakeFoodId)) shakeFoodId = shakeFoods.isEmpty ? '' : shakeFoods.first;
    final fast = j?['fast'];
    final fastMap = fast is Map ? fast.cast<String, dynamic>() : const <String, dynamic>{};
    fastGoalHours = ((fastMap['h'] as num?)?.toInt() ?? 16).clamp(1, 72);
    final on = DateTime.tryParse(fastMap['on'] as String? ?? '');
    fastStart = on != null && !on.isAfter(DateTime.now()) ? on : null;
    fasts
      ..clear()
      ..addAll([
        for (final e in (fastMap['log'] as List?) ?? const [])
          if (e is Map) FastRecord.fromJson(e.cast<String, dynamic>()),
      ].nonNulls)
      ..sort((a, b) => a.start.compareTo(b.start));
    final rm = j?['ramadan'];
    final ram = rm is Map ? rm.cast<String, dynamic>() : const <String, dynamic>{};
    ramadan = ram['on'] == true;
    suhoorMinute = ((ram['s'] as num?)?.toInt() ?? 5 * 60).clamp(0, 24 * 60 - 1);
    iftarMinute = ((ram['i'] as num?)?.toInt() ?? 18 * 60 + 30).clamp(0, 24 * 60 - 1);
    final from = DateTime.tryParse(ram['from'] as String? ?? '');
    ramadanFrom = from == null ? null : _dayKey(from);
    ramadanSkipped
      ..clear()
      ..addAll([
        for (final d in (ram['skip'] as List?) ?? const [])
          if (d is String && DateTime.tryParse(d) != null) _dayKey(DateTime.parse(d)),
      ]);
    nutritionDay = todayDate();
    _nutritionSetOn = nutritionDay;
    syncSupplementReminder();
    _syncFast();
  }
}
