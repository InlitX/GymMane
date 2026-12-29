import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart' show Bidi;

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/steps_card.dart' show stepCount;

class StepsWidget {
  const StepsWidget._();

  static const provider = 'StepsWidgetProvider';

  static Map<String, String> values({required GymColors day, required GymColors night}) {
    final at = fit.stepsReadAt;
    return {
      'steps_on': fit.stepsOn ? '1' : '0',
      'steps_goal': '${fit.stepsGoal}',
      'steps_of': t.stepsOfGoal(stepCount(fit.stepsGoal)),
      'steps_off': t.stepsWidgetOff,
      'steps_names': [for (var d = 1; d <= 7; d++) t.weekdayInitial(d)].join(','),
      'steps_locale': intlLocale.replaceAll('_', '-'),
      'steps_rtl': Bidi.isRtlLanguage(intlLocale) ? '1' : '0',
      'steps_tones': tones(day),
      'steps_tones_night': tones(night),
      if (at != null) 'steps_at': '${at.millisecondsSinceEpoch}',
      if (at != null) 'steps_days': [for (final d in fit.stepsWeekDays) '${_stamp(d)}=${fit.stepsOnDay(d)}'].join(','),
    };
  }

  static String tones(GymColors gc) => [
        gc.text,
        gc.textSecondary,
        gc.textTertiary,
        gc.border,
        gc.accent,
        gc.sage,
      ].map((c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}').join(',');

  static Future<void> save({required GymColors day, required GymColors night}) async {
    for (final e in values(day: day, night: night).entries) {
      await HomeWidget.saveWidgetData<String>(e.key, e.value);
    }
  }

  static String _stamp(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
