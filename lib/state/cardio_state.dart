part of 'fit_state.dart';

/// Cardio sets measured by the sensors and the workout step counter.
/// Spec: CARDIO_STEPS.md.
mixin CardioState on FitCore, SettingsState, LibraryState, WorkoutState {
  int cardioEx = -1;
  int cardioSet = -1;

  bool get cardioTracking => cardioEx >= 0 && cardioSet >= 0;

  bool isTrackingSet(int exIdx, int setIdx) => cardioEx == exIdx && cardioSet == setIdx;

  // CONTRACT: the members below are implemented by the state agent.

  void startCardio(int exIdx, int setIdx) {}

  void stopCardio() {}

  void cancelCardio() {}

  int get cardioLiveSec => 0;

  int? get cardioLiveSteps => null;

  double get cardioLiveKm => 0;

  bool get cardioLiveBySensor => false;

  String cardioKindFor(String exerciseId) => 'strength';

  String get heartActivity => 'strength';

  int? get workoutSteps => null;

  void fileSteps(int steps) {}
}
