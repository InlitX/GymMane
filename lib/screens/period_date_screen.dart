import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/period.dart';
import '../services/health_metrics.dart';
import '../services/period_date_forecast.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/ui_kit.dart';

class PeriodDateScreen extends StatefulWidget {
  const PeriodDateScreen({super.key});

  @override
  State<PeriodDateScreen> createState() => _PeriodDateScreenState();
}

class _PeriodDateScreenState extends State<PeriodDateScreen> {
  DateTime _selectedDate = _dateOnly(DateTime.now());
  late DateTime _visibleMonth = DateTime(_selectedDate.year, _selectedDate.month);

  static DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = _dateOnly(DateTime.now());
    return SafeArea(
      bottom: false,
      child: ListView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 48),
        children: [
          ScreenHeader(title: t.periodLogTitle, onBack: fit.handleBack, titleSize: 22),
          const SizedBox(height: 6),
          Text(t.periodCalendarIntro, style: AppTheme.f(12.5, color: gc.textSecondary, height: 1.4)),
          const SizedBox(height: 16),
          _calendar(context, gc),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _legend(gc.accent, t.periodLegendLogged),
              if (fit.periodTrackingEnabled && fit.periodForecastEnabled)
                _legend(gc.info, t.periodForecastSwitch, outlined: true),
              if (fit.hcPeriodsRead) _legend(gc.textSecondary, t.periodFromHealthConnect),
            ],
          ),
          const SizedBox(height: 12),
          _selectedDateCard(gc, today),
          if (HealthMetrics.supportsPeriodSync) ...[const SizedBox(height: 12), _healthConnectCard(gc)],
          if (fit.periodTrackingEnabled) ...[
            const SizedBox(height: 12),
            _forecastCard(gc, today),
            const SizedBox(height: 12),
            _adviceCard(gc),
          ],
          const SizedBox(height: 18),
          _recentEntries(gc),
        ],
      ),
    );
  }

  Widget _calendar(BuildContext context, GymColors gc) {
    final forecastWindows = <PeriodForecastWindow>[];
    if (fit.periodTrackingEnabled && fit.periodForecastEnabled) {
      final ongoing = PeriodDateForecast.ongoingWindow(entries: fit.periodEntries);
      final next = PeriodDateForecast.nextWindow(entries: fit.periodEntries);
      if (ongoing != null) forecastWindows.add(ongoing);
      if (next != null) forecastWindows.add(next);
    }
    final firstOfMonth = DateTime(_visibleMonth.year, _visibleMonth.month);
    final firstDayIndex = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    final leadingDays = (firstOfMonth.weekday % 7 - firstDayIndex + 7) % 7;
    final firstCell = firstOfMonth.subtract(Duration(days: leadingDays));
    return SoftCard(
      key: const ValueKey('period-date-calendar'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                key: const ValueKey('period-month-previous'),
                onPressed: () => _changeMonth(-1),
                icon: const Icon(PhosphorIconsRegular.caretLeft),
                tooltip: MaterialLocalizations.of(context).previousMonthTooltip,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    MaterialLocalizations.of(context).formatMonthYear(_visibleMonth),
                    style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
                  ),
                ),
              ),
              IconButton(
                key: const ValueKey('period-month-next'),
                onPressed: () => _changeMonth(1),
                icon: const Icon(PhosphorIconsRegular.caretRight),
                tooltip: MaterialLocalizations.of(context).nextMonthTooltip,
              ),
            ],
          ),
          Row(
            children: [
              for (var index = 0; index < 7; index++)
                Expanded(
                  child: Center(
                    child: Text(
                      MaterialLocalizations.of(context).narrowWeekdays[(firstDayIndex + index) % 7],
                      style: AppTheme.f(10, weight: FontWeight.w600, color: gc.textTertiary),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 42,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 48,
            ),
            itemBuilder: (context, index) {
              final date = firstCell.add(Duration(days: index));
              final inMonth = date.month == _visibleMonth.month;
              final logged = fit.periodTrackingEnabled && fit.isPeriodDay(date);
              final projected = !logged && forecastWindows.any((window) => window.includes(date));
              final selected = _sameDay(date, _selectedDate);
              final dateLabel = MaterialLocalizations.of(context).formatFullDate(date);
              final semanticLabel = logged
                  ? '$dateLabel, ${t.periodLegendLogged}'
                  : projected
                  ? '$dateLabel, ${t.periodForecastSwitch}'
                  : dateLabel;
              return Semantics(
                button: true,
                selected: selected,
                label: semanticLabel,
                child: Tooltip(
                  message: semanticLabel,
                  child: InkWell(
                    key: ValueKey('period-date-${_dayKey(date)}'),
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _selectDate(date),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: logged
                            ? gc.accent.withValues(alpha: .12)
                            : projected
                            ? gc.info.withValues(alpha: .06)
                            : null,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected
                              ? gc.info
                              : logged
                              ? gc.accent
                              : projected
                              ? gc.info
                              : gc.border,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: AppTheme.f(
                              12,
                              weight: selected ? FontWeight.w700 : FontWeight.w500,
                              color: inMonth ? gc.text : gc.textTertiary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          if (logged)
                            Container(
                              key: ValueKey('period-date-marker-${_dayKey(date)}'),
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle),
                            ),
                          if (projected)
                            Container(
                              key: ValueKey('period-date-forecast-${_dayKey(date)}'),
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: gc.info, width: 1.2),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _selectedDateCard(GymColors gc, DateTime today) {
    final ongoing = _ongoingEntry;
    final hasPeriod = fit.isPeriodDay(_selectedDate);
    final canLogSelectedDate = !_selectedDate.isAfter(today);
    return SoftCard(
      key: const ValueKey('period-selected-date'),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.periodSelectedDay, style: AppTheme.f(11.5, color: gc.textSecondary)),
          const SizedBox(height: 3),
          Text(
            MaterialLocalizations.of(context).formatFullDate(_selectedDate),
            style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
          ),
          const SizedBox(height: 12),
          if (ongoing != null && !_selectedDate.isBefore(_dateOnly(ongoing.startDate)))
            PrimaryButton(
              key: const ValueKey('period-end'),
              label: t.periodEndOnSelectedDay,
              onTap: canLogSelectedDate ? _markPeriodEnd : null,
            )
          else if (hasPeriod)
            Text(t.periodAlreadyRecorded, style: AppTheme.f(12, color: gc.textSecondary))
          else if (ongoing == null)
            PrimaryButton(
              key: const ValueKey('period-start'),
              label: t.periodStartOnSelectedDay,
              onTap: canLogSelectedDate ? _markPeriodStart : null,
            ),
        ],
      ),
    );
  }

  Widget _healthConnectCard(GymColors gc) => SoftCard(
    key: const ValueKey('period-health-connect-read'),
    radius: 18,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.periodFromHealthConnect,
          style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
        ),
        Material(
          color: Colors.transparent,
          child: SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(t.healthLinkReadPeriods),
            subtitle: Text(t.periodHealthReadOnly),
            value: fit.hcPeriodsRead,
            onChanged: _setHealthConnectRead,
          ),
        ),
      ],
    ),
  );

  Widget _forecastCard(GymColors gc, DateTime today) {
    final window = PeriodDateForecast.nextWindow(entries: fit.periodEntries, fromDate: today);
    return SoftCard(
      key: const ValueKey('period-forecast-settings'),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.periodForecastTitle,
            style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
          ),
          Material(
            color: Colors.transparent,
            child: SwitchListTile.adaptive(
              key: const ValueKey('period-forecast-setting'),
              contentPadding: EdgeInsets.zero,
              title: Text(t.periodForecastSwitch),
              subtitle: Text(t.periodForecastHint),
              value: fit.periodForecastEnabled,
              onChanged: (enabled) {
                fit.setPeriodForecastEnabled(enabled);
                setState(() {});
              },
            ),
          ),
          if (fit.periodForecastEnabled)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                window == null
                    ? t.periodForecastNoHistory
                    : t.periodForecastNextWindow(
                        MaterialLocalizations.of(context).formatMediumDate(window.startDate),
                        MaterialLocalizations.of(context).formatMediumDate(window.endDate),
                      ),
                style: AppTheme.f(12, color: gc.textSecondary, height: 1.4),
              ),
            ),
        ],
      ),
    );
  }

  Widget _adviceCard(GymColors gc) => SoftCard(
    key: const ValueKey('period-advice-settings'),
    radius: 18,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.periodAdviceTitle,
          style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
        ),
        Material(
          color: Colors.transparent,
          child: SwitchListTile.adaptive(
            key: const ValueKey('period-advice-setting'),
            contentPadding: EdgeInsets.zero,
            title: Text(t.periodAdviceSwitch),
            subtitle: Text(t.periodAdviceHint),
            value: fit.periodAdviceEnabled,
            onChanged: (enabled) {
              fit.setPeriodAdviceEnabled(enabled);
              setState(() {});
            },
          ),
        ),
      ],
    ),
  );

  Widget _recentEntries(GymColors gc) {
    final entries = [...fit.periodEntries]..sort((a, b) => b.startDate.compareTo(a.startDate));
    return Column(
      key: const ValueKey('period-recent-entries'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(t.periodRecentEntries),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(t.periodNoEntries, style: AppTheme.f(12.5, color: gc.textSecondary, height: 1.4)),
          ),
        for (final entry in entries.take(8)) ...[
          Padding(padding: const EdgeInsets.only(bottom: 8), child: _entryCard(gc, entry)),
        ],
      ],
    );
  }

  Widget _entryCard(GymColors gc, PeriodEntry entry) {
    final imported = entry.id.startsWith('hc-period-');
    final start = MaterialLocalizations.of(context).formatMediumDate(entry.startDate);
    final end = entry.endDate == null
        ? t.periodEntryOngoing
        : MaterialLocalizations.of(context).formatMediumDate(entry.endDate!);
    return SoftCard(
      key: ValueKey('period-entry-${entry.id}'),
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(
            imported ? PhosphorIconsRegular.heartbeat : PhosphorIconsRegular.drop,
            color: gc.accent,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.periodEntryRange(start, end),
                  style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.text),
                ),
                if (imported)
                  Text(t.periodFromHealthConnect, style: AppTheme.f(10.5, color: gc.textTertiary)),
              ],
            ),
          ),
          if (!imported)
            IconButton(
              key: ValueKey('period-delete-${entry.id}'),
              tooltip: t.deleteEntry,
              onPressed: () => _deleteEntry(entry),
              icon: Icon(PhosphorIconsRegular.trash, size: 17, color: gc.textSecondary),
            ),
        ],
      ),
    );
  }

  Widget _legend(Color color, String label, {bool outlined = false}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: outlined ? null : color,
          shape: BoxShape.circle,
          border: outlined ? Border.all(color: color, width: 1.2) : null,
        ),
      ),
      const SizedBox(width: 5),
      Text(label, style: AppTheme.f(10.5, color: context.gc.textSecondary)),
    ],
  );

  PeriodEntry? get _ongoingEntry {
    for (final entry in fit.periodEntries.reversed) {
      if (entry.endDate == null) return entry;
    }
    return null;
  }

  void _markPeriodStart() {
    if (_selectedDate.isAfter(_dateOnly(DateTime.now())) ||
        fit.periodEntries.any((entry) => entry.endDate == null)) {
      return;
    }
    fit.addPeriodEntry(startDate: _selectedDate);
    setState(() {});
  }

  void _markPeriodEnd() {
    final entry = _ongoingEntry;
    if (entry == null ||
        _selectedDate.isBefore(_dateOnly(entry.startDate)) ||
        _selectedDate.isAfter(_dateOnly(DateTime.now()))) {
      return;
    }
    fit.updatePeriodEntry(PeriodEntry(id: entry.id, startDate: entry.startDate, endDate: _selectedDate));
    setState(() {});
  }

  Future<void> _setHealthConnectRead(bool enabled) async {
    final granted = await fit.setHcPeriodsRead(enabled);
    if (!mounted) return;
    setState(() {});
    if (enabled && !granted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.periodHealthPermissionDenied)));
    }
  }

  Future<void> _deleteEntry(PeriodEntry entry) async {
    final confirmed = await askConfirm(
      context,
      title: t.deleteEntry,
      body: t.periodDeleteEntryBody,
      confirmLabel: t.delete,
      danger: true,
    );
    if (confirmed) fit.removePeriodEntry(entry.id);
  }

  void _selectDate(DateTime date) => setState(() {
    _selectedDate = _dateOnly(date);
    _visibleMonth = DateTime(date.year, date.month);
  });

  void _changeMonth(int amount) => setState(() {
    _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month + amount);
  });

  bool _sameDay(DateTime first, DateTime second) =>
      first.year == second.year && first.month == second.month && first.day == second.day;

  String _dayKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
