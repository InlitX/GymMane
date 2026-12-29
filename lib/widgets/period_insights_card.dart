import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/period.dart';
import '../services/period_insights.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

enum _InsightsAxis { phase, cycleDay }

class PeriodInsightsCard extends StatefulWidget {
  const PeriodInsightsCard({super.key, required this.result});

  final PeriodInsightsResult result;

  @override
  State<PeriodInsightsCard> createState() => _PeriodInsightsCardState();
}

class _PeriodInsightsCardState extends State<PeriodInsightsCard> {
  PeriodInsightMetric _metric = PeriodInsightMetric.dailyEnergy;
  _InsightsAxis _axis = _InsightsAxis.phase;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final series = widget.result.forMetric(_metric);
    final isDaily = _isDaily(_metric);
    return SoftCard(
      key: const ValueKey('period-insights-card'),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            t.periodInsightsTitle,
            style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text),
          ),
          const SizedBox(height: 5),
          Text(t.periodInsightsIntro, style: AppTheme.f(12, color: gc.textSecondary, height: 1.4)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _summaryChip(
                context,
                Icons.calendar_today_outlined,
                t.periodInsightsDailyDays(widget.result.loggedWellbeingDays),
              ),
              _summaryChip(
                context,
                Icons.fitness_center_outlined,
                t.periodInsightsRatedSessions(widget.result.ratedWorkoutSessions),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            t.periodInsightsDailySection,
            style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _metricChoice(PeriodInsightMetric.dailyEnergy, t.checkInEnergy),
              _metricChoice(PeriodInsightMetric.dailySleep, t.checkInSleep),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            t.periodInsightsWorkoutSection,
            style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _metricChoice(PeriodInsightMetric.workoutEnergy, t.periodInsightsWorkoutEnergy),
              _metricChoice(PeriodInsightMetric.workoutSleep, t.periodInsightsWorkoutSleep),
              _metricChoice(PeriodInsightMetric.workoutStrain, t.periodInsightsWorkoutStrain),
              _metricChoice(PeriodInsightMetric.workoutFeel, t.periodInsightsWorkoutFeel),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [
              _axisChoice(_InsightsAxis.phase, t.periodInsightsByPhase),
              _axisChoice(_InsightsAxis.cycleDay, t.periodInsightsByCycleDay),
            ],
          ),
          const SizedBox(height: 10),
          if (!widget.result.hasObservations)
            _notice(context, t.periodInsightsNoData)
          else if (series.observations == 0)
            _notice(context, t.periodInsightsNoMetric)
          else if (_axis == _InsightsAxis.phase)
            _phaseChart(context, series)
          else
            _cycleDayChart(context, series),
          if (series.observations > 0) ...[
            const SizedBox(height: 8),
            Text(
              isDaily
                  ? t.periodInsightsDailyMetricCount(series.observations)
                  : t.periodInsightsWorkoutMetricCount(series.observations),
              style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary),
            ),
            if (series.observations < 3)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  t.periodInsightsLowSample,
                  style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.35),
                ),
              ),
            if (_axis == _InsightsAxis.phase && series.unassignedPhaseObservations > 0)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  t.periodInsightsUnassignedPhase(series.unassignedPhaseObservations),
                  style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.35),
                ),
              ),
            if (_axis == _InsightsAxis.cycleDay && series.unassignedCycleDayObservations > 0)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  t.periodInsightsUnassignedCycleDay(series.unassignedCycleDayObservations),
                  style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.35),
                ),
              ),
          ],
          const Divider(height: 22),
          Text(t.periodInsightsEstimatedNote, style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.4)),
          const SizedBox(height: 4),
          Text(t.periodInsightsAssociationNote, style: AppTheme.f(10.5, color: gc.textTertiary, height: 1.4)),
        ],
      ),
    );
  }

  Widget _metricChoice(PeriodInsightMetric metric, String label) => ChoiceChip(
    key: ValueKey('period-insight-metric-${metric.name}'),
    label: Text(label),
    selected: _metric == metric,
    onSelected: (_) => setState(() => _metric = metric),
  );

  Widget _axisChoice(_InsightsAxis axis, String label) => ChoiceChip(
    key: ValueKey('period-insight-axis-${axis.name}'),
    label: Text(label),
    selected: _axis == axis,
    onSelected: (_) => setState(() => _axis = axis),
  );

  Widget _phaseChart(BuildContext context, PeriodInsightSeries series) {
    if (series.byPhase.isEmpty) {
      return _notice(context, t.periodInsightsNoPhase);
    }
    final gc = context.gc;
    return Column(
      key: const ValueKey('period-insight-phase-chart'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(t.periodInsightsPhaseScale, style: AppTheme.f(10.5, color: gc.textTertiary)),
        ),
        for (final phase in PeriodPhase.values) _phaseRow(gc, phase, series.byPhase[phase]),
      ],
    );
  }

  Widget _phaseRow(GymColors gc, PeriodPhase phase, PeriodInsightBucket? bucket) {
    final value = bucket?.mean;
    final phaseName = _phaseLabel(phase);
    final semanticLabel = value == null
        ? t.periodInsightsPhasePointEmpty(phaseName)
        : t.periodInsightsPhasePoint(phaseName, value.toStringAsFixed(1), bucket!.observations);
    return Semantics(
      label: semanticLabel,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            SizedBox(
              width: 84,
              child: Text(
                phaseName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(11, color: gc.textSecondary),
              ),
            ),
            Expanded(
              child: LinearProgressIndicator(
                value: ((value ?? 0) / 5).clamp(0, 1).toDouble(),
                minHeight: 8,
                borderRadius: BorderRadius.circular(5),
                backgroundColor: gc.bgRaised2,
                color: value == null ? gc.bgRaised2 : gc.accent,
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 34,
              child: Text(
                value?.toStringAsFixed(1) ?? '—',
                textAlign: TextAlign.end,
                style: AppTheme.f(11, weight: FontWeight.w700, color: gc.text),
              ),
            ),
            const SizedBox(width: 5),
            SizedBox(
              width: 28,
              child: Text(
                bucket == null ? '' : t.periodInsightsCount(bucket.observations),
                textAlign: TextAlign.end,
                style: AppTheme.f(9.5, color: gc.textTertiary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cycleDayChart(BuildContext context, PeriodInsightSeries series) {
    if (series.byCycleDay.isEmpty) {
      return _notice(context, t.periodInsightsNoCycleDays);
    }
    final gc = context.gc;
    final points = series.byCycleDay.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
    return Column(
      key: const ValueKey('period-insight-cycle-day-chart'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.periodInsightsCycleDayScale, style: AppTheme.f(10.5, color: gc.textTertiary)),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final point in points)
                Semantics(
                  label: t.periodInsightsCycleDayPoint(
                    point.key,
                    point.value.mean.toStringAsFixed(1),
                    point.value.observations,
                  ),
                  child: SizedBox(
                    width: 48,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          point.value.mean.toStringAsFixed(1),
                          style: AppTheme.f(10, weight: FontWeight.w700, color: gc.text),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          height: 66,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: 18,
                              height: 66 * (point.value.mean / 5).clamp(0, 1).toDouble(),
                              decoration: BoxDecoration(
                                color: gc.accent,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.periodInsightsCycleDayLabel(point.key),
                          style: AppTheme.f(9.5, color: gc.textSecondary),
                        ),
                        Text(
                          t.periodInsightsCount(point.value.observations),
                          style: AppTheme.f(9, color: gc.textTertiary),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryChip(BuildContext context, IconData icon, String label) => Chip(
    avatar: Icon(icon, size: 14, color: context.gc.textSecondary),
    label: Text(label),
    visualDensity: VisualDensity.compact,
  );

  Widget _notice(BuildContext context, String message) => Container(
    key: const ValueKey('period-insights-notice'),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: context.gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
    child: Text(message, style: AppTheme.f(11.5, color: context.gc.textSecondary, height: 1.4)),
  );

  String _phaseLabel(PeriodPhase phase) => switch (phase) {
    PeriodPhase.menstrual => t.periodPhaseMenstrual,
    PeriodPhase.follicular => t.periodPhaseFollicular,
    PeriodPhase.ovulatory => t.periodPhaseOvulatory,
    PeriodPhase.luteal => t.periodPhaseLuteal,
  };

  bool _isDaily(PeriodInsightMetric metric) =>
      metric == PeriodInsightMetric.dailyEnergy || metric == PeriodInsightMetric.dailySleep;
}
