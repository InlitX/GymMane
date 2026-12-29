import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/period_product_timer.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

class PeriodProductTimerCard extends StatelessWidget {
  const PeriodProductTimerCard({
    super.key,
    required this.timer,
    required this.remindersEnabled,
    required this.leadMinutes,
    required this.targetPercent,
    required this.fallbackIntervalHours,
    required this.onRemindersChanged,
    required this.onLeadMinutesChanged,
    required this.onTargetPercentChanged,
    required this.onFallbackChanged,
  });

  final PeriodProductTimerResult timer;
  final bool remindersEnabled;
  final int leadMinutes;
  final int targetPercent;
  final int? fallbackIntervalHours;
  final ValueChanged<bool> onRemindersChanged;
  final ValueChanged<int> onLeadMinutesChanged;
  final ValueChanged<int> onTargetPercentChanged;
  final ValueChanged<int?> onFallbackChanged;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final localizations = MaterialLocalizations.of(context);
    final dueAt = timer.dueAt;
    final currentPercent = timer.currentFullnessPercent;
    final status = _status;
    final remaining = dueAt == null || timer.state == PeriodProductTimerState.overdue
        ? null
        : dueAt.difference(DateTime.now());

    return SoftCard(
      key: const ValueKey('period-product-timer-card'),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.timer_outlined, color: gc.accent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  t.periodProductTimerTitle,
                  style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text),
                ),
              ),
              if (timer.profileName != null)
                Flexible(
                  child: Text(
                    timer.profileName!,
                    textAlign: TextAlign.end,
                    style: AppTheme.f(11, color: gc.textSecondary),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(status, style: AppTheme.f(12.5, color: gc.textSecondary, height: 1.4)),
          if (currentPercent != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: (currentPercent / 100).clamp(0, 1).toDouble(),
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(4),
                    backgroundColor: gc.bgRaised2,
                    color: gc.accent,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '${currentPercent.round()}%',
                  style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text),
                ),
              ],
            ),
          ],
          if (dueAt != null) ...[
            const SizedBox(height: 8),
            Text(
              t.periodProductDueAt(localizations.formatTimeOfDay(TimeOfDay.fromDateTime(dueAt))),
              style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text),
            ),
            if (remaining != null)
              Text(
                t.periodProductCountdown(remaining.inHours, remaining.inMinutes.remainder(60)),
                style: AppTheme.f(11.5, color: gc.textSecondary),
              ),
          ],
          const SizedBox(height: 6),
          Text(t.periodProductEstimateCaveat, style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.4)),
          const Divider(height: 24),
          Material(
            color: Colors.transparent,
            child: SwitchListTile.adaptive(
              key: const ValueKey('period-product-reminder-toggle'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                t.periodProductReminderSettings,
                style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
              ),
              subtitle: Text(t.periodProductReminderHint, style: AppTheme.f(11, color: gc.textSecondary)),
              value: remindersEnabled,
              onChanged: onRemindersChanged,
            ),
          ),
          if (remindersEnabled) ...[
            const SizedBox(height: 4),
            _leadSetting(context),
            const SizedBox(height: 8),
            Text(
              t.periodProductReminderTarget(targetPercent),
              style: AppTheme.f(12, weight: FontWeight.w600, color: gc.text),
            ),
            Slider(
              key: const ValueKey('period-product-target-slider'),
              min: 50,
              max: 100,
              divisions: 10,
              value: targetPercent.toDouble().clamp(50, 100).toDouble(),
              label: '$targetPercent%',
              onChanged: (value) => onTargetPercentChanged((value / 5).round() * 5),
            ),
            const SizedBox(height: 4),
            _fallbackSetting(context),
            const SizedBox(height: 4),
            Text(t.periodProductFallbackHint, style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.35)),
          ],
        ],
      ),
    );
  }

  String get _status => switch (timer.state) {
    PeriodProductTimerState.none => t.periodProductTimerNone,
    PeriodProductTimerState.stopped => t.periodProductTimerStopped,
    PeriodProductTimerState.active || PeriodProductTimerState.overdue => switch (timer.source) {
      PeriodProductTimerSource.modeled =>
        timer.state == PeriodProductTimerState.overdue
            ? t.periodProductTimerOverdue
            : t.periodProductTimerModeled(timer.readingsUsed),
      PeriodProductTimerSource.fallback =>
        timer.state == PeriodProductTimerState.overdue
            ? t.periodProductTimerOverdue
            : t.periodProductTimerFallback,
      PeriodProductTimerSource.insufficientData => t.periodProductTimerInsufficient,
      PeriodProductTimerSource.none => t.periodProductTimerInsufficient,
    },
  };

  Widget _leadSetting(BuildContext context) => Row(
    children: [
      Expanded(child: Text(t.periodProductReminderLead, style: AppTheme.f(12))),
      DropdownButton<int>(
        key: const ValueKey('period-product-lead-picker'),
        value: leadMinutes,
        items: [
          for (final minutes in [15, 30, 45, 60])
            DropdownMenuItem(value: minutes, child: Text(t.periodProductLeadMinutes(minutes))),
        ],
        onChanged: (value) {
          if (value != null) onLeadMinutesChanged(value);
        },
      ),
    ],
  );

  Widget _fallbackSetting(BuildContext context) => Row(
    children: [
      Expanded(child: Text(t.periodProductReminderFallback, style: AppTheme.f(12))),
      DropdownButton<String>(
        key: const ValueKey('period-product-fallback-picker'),
        value: fallbackIntervalHours?.toString() ?? 'none',
        items: [
          DropdownMenuItem(value: 'none', child: Text(t.periodProductNoFallback)),
          for (final hours in List.generate(24, (index) => index + 1))
            DropdownMenuItem(value: hours.toString(), child: Text(t.periodProductFallbackHours(hours))),
        ],
        onChanged: (value) => onFallbackChanged(int.tryParse(value ?? '')),
      ),
    ],
  );
}
