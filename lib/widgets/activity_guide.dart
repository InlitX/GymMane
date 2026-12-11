import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class ActivityGuide extends StatelessWidget {
  const ActivityGuide({super.key, required this.value, required this.onPick});

  final double value;
  final ValueChanged<double> onPick;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final hint = AppTheme.s(12, color: gc.textTertiary, height: 1.4);
    final suggested = fit.suggestedActivity;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text('${t.activityHint(value)} · ×${decimalText('$value')}', style: hint),
        if (suggested != null && suggested != value)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onPick(suggested),
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: '${t.activityFromWorkouts(t.activityName(t.activityKey(suggested)))}  '),
                  TextSpan(
                    text: t.activityUse,
                    style: AppTheme.f(12, weight: FontWeight.w700, color: gc.accent),
                  ),
                ]),
                style: hint,
              ),
            ),
          ),
      ],
    );
  }
}
