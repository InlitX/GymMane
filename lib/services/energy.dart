import '../models/workout.dart';

class EnergyEstimate {
  const EnergyEstimate({required this.active, required this.source, this.perExercise = const {}});

  final int active;
  final String source;
  final Map<int, int> perExercise;
}

EnergyEstimate? estimateEnergy({
  required LoggedSession session,
  required double weightKg,
  double? heightCm,
  int? age,
  bool? male,
  double? watchKcal,
}) =>
    null;
