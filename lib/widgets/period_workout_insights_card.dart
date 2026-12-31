import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/period_workout_insights.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

class PeriodWorkoutInsightsCard extends StatelessWidget {
  const PeriodWorkoutInsightsCard({super.key, required this.insights});

  final PeriodWorkoutInsights insights;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final period = insights.onLoggedPeriodDates;
    final other = insights.onOtherWorkoutDates;
    return SoftCard(
      key: const ValueKey('period-workout-insights-card'),
      radius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.periodInsightsTitle,
            style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text),
          ),
          const SizedBox(height: 4),
          Text(t.periodInsightsIntro, style: AppTheme.f(11.5, color: gc.textSecondary, height: 1.4)),
          const SizedBox(height: 12),
          if (period.sessions == 0 && other.sessions == 0)
            Text(t.periodInsightsNoData, style: AppTheme.f(12, color: gc.textSecondary, height: 1.4))
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _groupHeader(gc, t.periodInsightsOnPeriodDates, period)),
                const SizedBox(width: 10),
                Expanded(child: _groupHeader(gc, t.periodInsightsOtherDates, other)),
              ],
            ),
            const SizedBox(height: 14),
            _metricRow(gc, t.periodInsightsVolume, period.averageVolume, other.averageVolume, kind: 'volume'),
            _metricRow(
              gc,
              t.periodInsightsSetCount,
              period.averageWorkingSets,
              other.averageWorkingSets,
              kind: 'sets',
            ),
            _metricRow(
              gc,
              t.periodInsightsDuration,
              period.averageDurationMinutes,
              other.averageDurationMinutes,
              kind: 'duration',
            ),
          ],
          const Divider(height: 22),
          Text(t.periodInsightsAssociationNote, style: AppTheme.f(11, color: gc.textTertiary, height: 1.4)),
        ],
      ),
    );
  }

  Widget _groupHeader(GymColors gc, String label, PeriodWorkoutGroup group) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.text),
      ),
      const SizedBox(height: 3),
      Text(
        t.periodInsightsSessionDays(group.sessions, group.workoutDays),
        style: AppTheme.f(10, color: gc.textTertiary),
      ),
    ],
  );

  Widget _metricRow(
    GymColors gc,
    String label,
    PeriodWorkoutMetricSummary? period,
    PeriodWorkoutMetricSummary? other, {
    required String kind,
  }) {
    final maximum = math.max(period?.average ?? 0, other?.average ?? 0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(child: _metricValue(gc, period, maximum, gc.accent, kind)),
              const SizedBox(width: 10),
              Expanded(child: _metricValue(gc, other, maximum, gc.sage, kind)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metricValue(
    GymColors gc,
    PeriodWorkoutMetricSummary? summary,
    double maximum,
    Color color,
    String kind,
  ) {
    final value = summary == null ? null : _formatValue(summary.average, kind);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value ?? '—',
          style: AppTheme.f(11, weight: FontWeight.w700, color: gc.text),
        ),
        const SizedBox(height: 3),
        LinearProgressIndicator(
          value: summary == null || maximum <= 0 ? 0 : (summary.average / maximum).clamp(0, 1).toDouble(),
          minHeight: 5,
          borderRadius: BorderRadius.circular(4),
          backgroundColor: gc.bgRaised2,
          color: summary == null ? gc.bgRaised2 : color,
        ),
        const SizedBox(height: 2),
        Text(
          summary == null ? t.periodInsightsNoMetric : t.periodInsightsValue(value!, summary.observations),
          style: AppTheme.f(9.5, color: gc.textTertiary),
        ),
      ],
    );
  }

  String _formatValue(double value, String kind) => switch (kind) {
    'volume' => '${fit.volumeValue(value)} ${fit.volumeUnit}',
    'duration' => '${value.toStringAsFixed(1)} min',
    _ => value.toStringAsFixed(1),
  };
}
