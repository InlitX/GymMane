import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/start_sheet.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'glass.dart';
import 'ui_kit.dart';

IconData dayOffIcon(String reason) => switch (reason) {
      'sick' => PhosphorIconsRegular.thermometerSimple,
      'travel' => PhosphorIconsRegular.airplaneTilt,
      'injury' => PhosphorIconsRegular.bandaids,
      _ => PhosphorIconsRegular.bed,
    };

IconData dayOffFill(String reason) => switch (reason) {
      'sick' => PhosphorIconsFill.thermometerSimple,
      'travel' => PhosphorIconsFill.airplaneTilt,
      'injury' => PhosphorIconsFill.bandaids,
      _ => PhosphorIconsFill.bed,
    };

Color dayOffTint(GymColors gc, String reason) => switch (reason) {
      'sick' => gc.warn,
      'travel' => gc.info,
      'injury' => Color.lerp(gc.danger, gc.accent, 0.6)!,
      _ => gc.sage,
    };

String dayOffLabel(String reason) => switch (reason) {
      'sick' => t.dayOffSick,
      'travel' => t.dayOffTravel,
      'injury' => t.dayOffInjury,
      _ => t.dayOffRest,
    };

void showDayOffSheet(BuildContext context, DateTime day) {
  final future = dayOf(day).isAfter(todayDate());
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) {
      final now = fit.dayOffOn(day);
      final checked = fit.isCheckedIn(day);
      void pick(VoidCallback act) {
        HapticFeedback.selectionClick();
        act();
        Navigator.of(sheet).pop();
      }

      final gc = sheet.gc;
      return AppSheet(children: [
        SheetTitle(t.longDate(day), subtitle: t.dayOffHint),
        const SizedBox(height: 16),
        OptionGroup([
          if (dayOf(day).isBefore(todayDate()))
            OptionItem(
              titleCase(t.logWorkoutAction),
              icon: PhosphorIconsRegular.barbell,
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.of(sheet).pop();
                showStartSheet(context, day: day);
              },
            ),
          if (!future)
            OptionItem(
              t.dayOffTrained,
              icon: PhosphorIconsRegular.checkCircle,
              selected: checked,
              onTap: () {
                pick(() => fit.setCheckedIn(day, !checked));
                if (!checked && !fit.isSessionActive) showStartSheet(context, day: day, marked: true);
              },
            ),
          for (final r in StatsState.dayOffReasons)
            OptionItem(
              dayOffLabel(r),
              leading: now == r ? Icon(dayOffFill(r), size: 19, color: dayOffTint(gc, r)) : null,
              icon: dayOffIcon(r),
              selected: now == r,
              onTap: () => pick(() => fit.setDayOff(day, now == r ? null : r)),
            ),
        ]),
      ]);
    },
  );
}
