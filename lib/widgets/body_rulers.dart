import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import 'ruler_picker.dart';

Future<void> editAge(BuildContext context) async {
  final now = DateTime.now();
  final first = DateTime(now.year - 90, now.month, now.day);
  final last = DateTime(now.year - 10, now.month, now.day);
  final guess = fit.profile.birthdayOrGuess;
  final picked = await showDatePicker(
    context: context,
    initialDate: guess.isBefore(first) ? first : (guess.isAfter(last) ? last : guess),
    firstDate: first,
    lastDate: last,
    initialDatePickerMode: DatePickerMode.year,
    helpText: t.birthDate,
  );
  if (picked != null) fit.updateProfile(birthday: picked);
}

Future<void> editHeight(BuildContext context) async {
  final cm = fit.profile.heightCm;
  if (fit.isInches) {
    String feet(double v) => '${v.round() ~/ 12}′${v.round() % 12}″';
    final v = await askRuler(context,
        title: t.heightLabel,
        value: (cm / 2.54).roundToDouble(),
        min: 40,
        max: 96,
        step: 1,
        majorEvery: 12,
        format: feet,
        tickLabel: feet,
        vertical: true);
    if (v != null) fit.updateProfile(heightDelta: v * 2.54 - cm);
    return;
  }
  final v = await askRuler(context,
      title: t.heightLabel,
      value: cm.roundToDouble(),
      min: 100,
      max: 250,
      step: 1,
      majorEvery: 10,
      unit: 'cm',
      vertical: true);
  if (v != null) fit.updateProfile(heightDelta: v - cm);
}

Future<void> editBodyWeight(BuildContext context) async {
  final kg = fit.profile.weightKg;
  final v = await askRuler(context,
      title: t.weightLabel,
      value: (fit.toDisplayWeight(kg) * 2).round() / 2,
      min: fit.isLb ? 66 : 30,
      max: fit.isLb ? 550 : 250,
      step: fit.isLb ? 1 : 0.5,
      majorEvery: 10,
      unit: fit.units);
  if (v != null) fit.updateProfile(weightDelta: fit.fromDisplayWeight(v) - kg);
}
