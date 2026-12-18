part of 'fit_state.dart';

/// Cardio sets measured by the sensors and the workout step counter.
/// Spec: CARDIO_STEPS.md.
mixin CardioState on FitCore, SettingsState, LibraryState, WorkoutState {
  int cardioEx = -1;
  int cardioSet = -1;

  // Baselines taken when tracking starts.
  Object? _cardioKey;
  int _cardioSecBase = 0;
  int? _cardioStepsBase;
  double _cardioMetersBase = 0;

  /// Tracking belongs to the workout it started in: a discarded or finished
  /// workout, or a new one, is never "tracking".
  bool get cardioTracking {
    final s = session;
    return cardioEx >= 0 && cardioSet >= 0 && s != null && !s.complete && s.liveKey == _cardioKey;
  }

  bool isTrackingSet(int exIdx, int setIdx) => cardioTracking && cardioEx == exIdx && cardioSet == setIdx;

  void startCardio(int exIdx, int setIdx) {
    final s = session;
    if (s == null || exIdx < 0 || exIdx >= s.exercises.length) return;
    if (setIdx < 0 || setIdx >= s.exercises[exIdx].sets.length) return;
    cardioEx = exIdx;
    cardioSet = setIdx;
    _cardioKey = s.liveKey;
    _cardioSecBase = sessionElapsed;
    _cardioStepsBase = workoutSteps;
    _cardioMetersBase = Motion.instance.meters.value ?? 0;
    notifyListeners();
  }

  /// Writes the measured time and distance into the set; does not tick it.
  void stopCardio() {
    if (!cardioTracking) return;
    final s = session;
    final ex = cardioEx, st = cardioSet;
    final sec = cardioLiveSec;
    final km = _liveKm;
    _clearCardio();
    if (s != null && ex < s.exercises.length && st < s.exercises[ex].sets.length) {
      final set = s.exercises[ex].sets[st];
      set.sec = sec;
      if (km != null) set.km = (km * 100).round() / 100;
    }
    persistNow();
    notifyListeners();
  }

  void cancelCardio() {
    if (!cardioTracking) return;
    _clearCardio();
    notifyListeners();
  }

  void _clearCardio() {
    cardioEx = -1;
    cardioSet = -1;
    _cardioKey = null;
  }

  int get cardioLiveSec => cardioTracking ? math.max(0, sessionElapsed - _cardioSecBase) : 0;

  int? get cardioLiveSteps {
    final n = workoutSteps;
    if (!cardioTracking || n == null) return null;
    // The counter may only start reporting after tracking began.
    final base = _cardioStepsBase ??= n;
    return math.max(0, n - base);
  }

  double get cardioLiveKm => _liveKm ?? 0;

  bool get cardioLiveBySensor => _sensorKm != null;

  /// Distance in km from the watch sensors, or null when there is none.
  double? get _sensorKm {
    if (!cardioTracking) return null;
    final m = Motion.instance.meters.value;
    if (m == null || m - _cardioMetersBase <= 0) return null;
    return (m - _cardioMetersBase) / 1000;
  }

  /// Distance in km: sensor first, else steps × stride, else null.
  double? get _liveKm {
    final sensor = _sensorKm;
    if (sensor != null) return sensor;
    final s = session;
    final steps = cardioLiveSteps;
    if (s == null || steps == null || cardioEx >= s.exercises.length) return null;
    final factor = switch (cardioKindFor(s.exercises[cardioEx].id)) {
      'walk' || 'hike' => switch (profile.sex) {
          'male' => 0.415,
          'female' => 0.413,
          _ => 0.414,
        },
      'run' || 'run_treadmill' => 0.65,
      _ => null,
    };
    if (factor == null) return null;
    return steps * (profile.heightCm / 100 * factor) / 1000;
  }

  String cardioKindFor(String exerciseId) {
    switch (exerciseId) {
      case 'walking':
      case 'treadmill-incline-walk':
      case 'outdoor-walk':
        return 'walk';
      case 'hiking':
      case 'outdoor-hike':
        return 'hike';
      case 'running':
        return 'run_treadmill';
      case 'outdoor-run':
        return 'run';
      case 'cycling':
      case 'assault-bike':
        return 'bike_stationary';
      case 'outdoor-cycling':
        return 'bike';
      case 'elliptical':
        return 'elliptical';
      case 'rowing':
        return 'rowing';
      case 'stair-climber':
        return 'stairs';
    }
    return isCardio(exerciseId) ? 'cardio' : 'strength';
  }

  String get heartActivity {
    final s = session;
    if (!cardioTracking || s == null || cardioEx >= s.exercises.length) return 'strength';
    return cardioKindFor(s.exercises[cardioEx].id);
  }

  int? get workoutSteps {
    final a = Motion.instance.steps.value, b = Motion.peer.steps.value;
    if (a == null) return b;
    if (b == null) return a;
    return math.max(a, b);
  }

  void fileSteps(int steps) {
    final s = filedSession;
    if (s == null || (s.steps ?? 0) >= steps) return;
    s.steps = steps;
    _persist();
    notifyListeners();
  }

  @override
  void toggleSet(int exIdx, int setIdx) {
    if (isTrackingSet(exIdx, setIdx)) stopCardio();
    super.toggleSet(exIdx, setIdx);
  }

  @override
  void finishSession() {
    _clearCardio();
    super.finishSession();
  }

  @override
  void saveAndExit() {
    _clearCardio();
    super.saveAndExit();
  }
}
