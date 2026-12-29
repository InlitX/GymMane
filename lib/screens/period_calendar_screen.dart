import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/period.dart';
import '../services/health_metrics.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart';
import '../widgets/check_in.dart';
import '../widgets/period_product_editor.dart';
import '../widgets/period_product_timer_card.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/ui_kit.dart';

class PeriodScreen extends StatefulWidget {
  const PeriodScreen({super.key});

  @override
  State<PeriodScreen> createState() => _PeriodScreenState();
}

class _PeriodScreenState extends State<PeriodScreen> {
  DateTime _selectedDate = _dateOnly(DateTime.now());
  DateTime _visibleMonth = DateTime(DateTime.now().year, DateTime.now().month);
  PeriodFlow? _flow;
  PeriodClotLevel? _clotLevel;
  int? _painLevel;
  int? _energy;
  int? _sleep;
  String? _productProfileId;
  final Set<String> _symptoms = {};
  PeriodCervicalMucus? _cervicalMucus;
  PeriodProduct? _product;
  List<PeriodProductEvent> _productEvents = [];
  final _notesController = TextEditingController();
  StateSetter? _dayEditorSetState;

  static const _symptomOptions = [
    'cramps',
    'bloating',
    'headache',
    'fatigue',
    'lowMood',
    'nausea',
    'backPain',
    'breastTenderness',
    'diarrhea',
    'cravings',
    'insomnia',
    'dizziness',
  ];

  @override
  void initState() {
    super.initState();
    _loadDay(_selectedDate);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _loadDay(DateTime date) {
    final log = fit.localPeriodDayLog(date);
    _flow = log?.flow;
    _clotLevel = log?.clotLevel;
    _painLevel = log?.painLevel;
    _energy = log?.energy;
    _sleep = log?.sleep;
    _symptoms
      ..clear()
      ..addAll(log?.symptoms ?? const []);
    _cervicalMucus = log?.cervicalMucus;
    _product = log?.product;
    _productEvents = [...?log?.productEvents];
    _productProfileId = null;
    for (final event in _productEvents.reversed) {
      if (event.product == _product && event.profileId != null) {
        _productProfileId = event.profileId;
        break;
      }
    }
    _notesController.text = log?.notes ?? '';
  }

  void _selectDay(DateTime date) {
    final day = _dateOnly(date);
    setState(() {
      _selectedDate = day;
      _visibleMonth = DateTime(day.year, day.month);
      _loadDay(day);
    });
  }

  void _changeMonth(int delta) {
    final month = DateTime(_visibleMonth.year, _visibleMonth.month + delta);
    setState(() {
      _visibleMonth = month;
      if (_selectedDate.year != month.year ||
          _selectedDate.month != month.month) {
        _selectedDate = DateTime(month.year, month.month, 1);
        _loadDay(_selectedDate);
      }
    });
  }

  void _saveDay() {
    fit.savePeriodDayLog(
      PeriodDayLog(
        id: 'local-period-day-${_dayKey(_selectedDate)}',
        date: _selectedDate,
        flow: _flow,
        clotLevel: _clotLevel,
        painLevel: _painLevel,
        energy: _energy,
        sleep: _sleep,
        symptoms: _symptoms.toList()..sort(),
        cervicalMucus: _cervicalMucus,
        product: _product,
        productEvents: [..._productEvents]
          ..sort((a, b) => a.at.compareTo(b.at)),
        notes: _notesController.text.trim(),
      ),
    );
    setState(() {});
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(t.periodDaySaved)));
    Navigator.of(context).pop();
  }

  void _deleteDayLog() {
    final log = fit.localPeriodDayLog(_selectedDate);
    if (log == null) return;
    fit.removePeriodDayLog(log.id);
    setState(() => _loadDay(_selectedDate));
    Navigator.of(context).pop();
  }


  void _setDayEditorState(VoidCallback action) {
    final setSheetState = _dayEditorSetState;
    if (setSheetState == null) {
      setState(action);
    } else {
      setSheetState(action);
    }
  }

  Future<void> _openDayLogEditor() async {
    final gc = context.gc;
    await showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) {
          _dayEditorSetState = setSheetState;
          final imported = fit
              .periodDayLogsFor(_selectedDate)
              .where((entry) => entry.source == PeriodDayLogSource.healthConnect)
              .toList();
          final local = fit.localPeriodDayLog(_selectedDate);
          return AppSheet(
            maxHeight: .92,
            bottom: 12,
            scroll: false,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      MaterialLocalizations.of(sheetContext)
                          .formatFullDate(_selectedDate),
                      style: AppTheme.f(
                        17,
                        weight: FontWeight.w700,
                        color: gc.text,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('period-close-day-log'),
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    icon: const Icon(PhosphorIconsRegular.x),
                    tooltip: MaterialLocalizations.of(sheetContext)
                        .closeButtonTooltip,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.viewInsetsOf(sheetContext).bottom + 12,
                  ),
                  child: _dayEditor(gc, imported),
                ),
              ),
              const SizedBox(height: 10),
              PrimaryButton(
                key: const ValueKey('period-save-day'),
                label: t.save,
                onTap: _saveDay,
              ),
              if (local != null) ...[
                const SizedBox(height: 2),
                Center(
                  child: TextButton.icon(
                    key: const ValueKey('period-delete-day'),
                    onPressed: _deleteDayLog,
                    icon: const Icon(PhosphorIconsRegular.trash, size: 17),
                    label: Text(t.deleteEntry),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
    _dayEditorSetState = null;
  }

  PeriodEntry? get _ongoingEntry {
    for (final entry in fit.periodEntries.reversed) {
      if (entry.endDate == null &&
          !_dateOnly(entry.startDate).isAfter(_selectedDate)) {
        return entry;
      }
    }
    return null;
  }

  void _markPeriodStart() {
    final date = _selectedDate;
    if (!date.isAfter(_dateOnly(DateTime.now())) &&
        !fit.isPeriodDay(date) &&
        !fit.periodEntries.any((entry) => entry.endDate == null)) {
      fit.addPeriodEntry(
        startDate: date,
        cycleLength: fit.avgCycleLength ?? 28,
      );
    }
    setState(() {});
  }

  void _markPeriodEnd() {
    final entry = _ongoingEntry;
    if (entry == null || _selectedDate.isBefore(_dateOnly(entry.startDate))) {
      return;
    }
    fit.updatePeriodEntry(
      PeriodEntry(
        id: entry.id,
        startDate: entry.startDate,
        endDate: _selectedDate,
        cycleLength: entry.cycleLength,
        notes: entry.notes,
        symptoms: entry.symptoms,
      ),
    );
    setState(() {});
  }

  Future<void> _editCycleDetails(PeriodEntry entry) async {
    final notes = TextEditingController(text: entry.notes);
    final symptoms = {...entry.symptoms};
    var cycleLength = entry.cycleLength ?? fit.avgCycleLength ?? 28;
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.gc.bgRaised,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              MediaQuery.viewInsetsOf(context).bottom + 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  t.periodCycleDetails,
                  style: AppTheme.f(
                    19,
                    weight: FontWeight.w700,
                    color: context.gc.text,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: notes,
                  minLines: 2,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: t.periodCycleNotes,
                    filled: true,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  t.periodCycleLength,
                  style: AppTheme.f(
                    13,
                    weight: FontWeight.w600,
                    color: context.gc.textSecondary,
                  ),
                ),
                StepperControl(
                  value: t.periodDays(cycleLength),
                  minWidth: 92,
                  onDec: () => setSheetState(
                    () => cycleLength = (cycleLength - 1).clamp(15, 60),
                  ),
                  onInc: () => setSheetState(
                    () => cycleLength = (cycleLength + 1).clamp(15, 60),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final id in _symptomOptions)
                      _periodChoice(
                        key: ValueKey('period-cycle-symptom-$id'),
                        label: _symptomLabel(id),
                        semanticLabel: '${t.periodSymptoms}: ${_symptomLabel(id)}',
                        selected: symptoms.contains(id),
                        onTap: () => setSheetState(() {
                          if (!symptoms.add(id)) symptoms.remove(id);
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: t.save,
                  onTap: () => Navigator.pop(sheetContext, true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final editedNotes = notes.text.trim();
    notes.dispose();
    if (saved != true) return;
    fit.updatePeriodEntry(
      PeriodEntry(
        id: entry.id,
        startDate: entry.startDate,
        endDate: entry.endDate,
        cycleLength: cycleLength,
        notes: editedNotes,
        symptoms: symptoms.toList()..sort(),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _setHealthConnectRead(bool enabled) async {
    final granted = await fit.setHcPeriodsRead(enabled);
    if (!mounted) return;
    setState(() {});
    if (enabled && !granted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.periodHealthPermissionDenied)));
    }
  }

  Future<void> _setHealthConnectWrite(bool enabled) async {
    final granted = await fit.setHcPeriodsWrite(enabled);
    if (!mounted) return;
    setState(() {});
    if (enabled && !granted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.periodHealthPermissionDenied)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final projected = fit.projectedPeriod;
    final fertile = fit.estimatedFertileWindow;
    final phase = fit.phaseOn(_selectedDate);
    final selectedLog = fit.localPeriodDayLog(_selectedDate);
    final imported = fit
        .periodDayLogsFor(_selectedDate)
        .where((entry) => entry.source == PeriodDayLogSource.healthConnect)
        .toList();
    final today = _dateOnly(DateTime.now());

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScreenHeader(
              title: t.periodLogTitle,
              onBack: fit.handleBack,
              titleSize: 22,
            ),
            const SizedBox(height: 6),
            Text(
              t.periodCalendarIntro,
              style: AppTheme.f(12.5, color: gc.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 18),
            _phaseSummary(gc, phase),
            const SizedBox(height: 12),
            PeriodProductTimerCard(
              timer: fit.periodProductTimer,
              remindersEnabled: fit.periodProductRemindersEnabled,
              leadMinutes: fit.periodProductReminderLeadMinutes,
              targetPercent: fit.periodProductReminderTargetPercent,
              fallbackIntervalHours: fit.periodProductFallbackIntervalHours,
              onRemindersChanged: (enabled) {
                fit.setPeriodProductRemindersEnabled(enabled);
                setState(() {});
              },
              onLeadMinutesChanged: (minutes) {
                fit.setPeriodProductReminderLeadMinutes(minutes);
                setState(() {});
              },
              onTargetPercentChanged: (percent) {
                fit.setPeriodProductReminderTargetPercent(percent);
                setState(() {});
              },
              onFallbackChanged: (hours) {
                fit.setPeriodProductFallbackIntervalHours(hours);
                setState(() {});
              },
            ),
            const SizedBox(height: 20),
            _calendar(gc, projected, fertile),
            const SizedBox(height: 10),
            _calendarLegend(gc, projected, fertile),
            const SizedBox(height: 16),
            _forecastTile(
              gc,
              title: t.periodShowPeriodForecast,
              enabled: fit.periodForecastEnabled,
              onChanged: fit.setPeriodForecastEnabled,
              content: fit.periodForecastEnabled
                  ? (projected == null
                        ? t.periodForecastNeedsHistory
                        : '${t.periodNextExpected}: ${MaterialLocalizations.of(context).formatMediumDate(projected.start)}–${MaterialLocalizations.of(context).formatMediumDate(projected.end)}')
                  : null,
            ),
            const SizedBox(height: 8),
            _forecastTile(
              gc,
              title: t.periodShowFertilityForecast,
              enabled: fit.fertilityForecastEnabled,
              onChanged: fit.setFertilityForecastEnabled,
              content: fit.fertilityForecastEnabled
                  ? (fertile == null
                        ? t.periodForecastNeedsHistory
                        : '${MaterialLocalizations.of(context).formatMediumDate(fertile.start)}–${MaterialLocalizations.of(context).formatMediumDate(fertile.end)}')
                  : null,
            ),
            if (fit.periodForecastEnabled || fit.fertilityForecastEnabled) ...[
              const SizedBox(height: 8),
              Text(
                t.periodEstimateDisclaimer,
                style: AppTheme.f(11.5, color: gc.textTertiary, height: 1.35),
              ),
            ],
            const SizedBox(height: 20),
            _cycleActions(gc, today),
            const SizedBox(height: 12),
            _dailyLogAction(gc, selectedLog, imported),
            if (HealthMetrics.supportsPeriodSync) ...[
              const SizedBox(height: 18),
              _healthConnectCard(gc),
            ],
            const SizedBox(height: 22),
            _recentEntries(gc),
          ],
        ),
      ),
    );
  }

  Widget _phaseSummary(GymColors gc, PeriodPhase? phase) {
    final cycleLength = fit.avgCycleLength;
    return SoftCard(
      key: const ValueKey('period-summary'),
      radius: 20,
      child: Row(
        children: [
          Icon(PhosphorIconsFill.drop, color: gc.accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.periodEstimatedPhase,
                  style: AppTheme.f(11.5, color: gc.textSecondary),
                ),
                Text(
                  phase == null
                      ? t.periodForecastNeedsHistory
                      : _phaseLabel(phase),
                  style: AppTheme.f(
                    14,
                    weight: FontWeight.w700,
                    color: gc.text,
                  ),
                ),
                if (cycleLength != null)
                  Text(
                    t.periodDays(cycleLength),
                    style: AppTheme.f(11.5, color: gc.textSecondary),
                  ),
              ],
            ),
          ),
          TextButton(
            onPressed: _showPhaseGuide,
            child: Text(t.periodLearnPhases),
          ),
        ],
      ),
    );
  }

  Widget _dailyLogAction(
    GymColors gc,
    PeriodDayLog? local,
    List<PeriodDayLog> imported,
  ) {
    final details = <String>[
      if (local?.flow != null) _flowLabel(local!.flow!),
      if (local?.painLevel != null)
        '${t.periodPainLevel}: ${local!.painLevel}',
      if (local?.symptoms.isNotEmpty == true)
        local!.symptoms.map(_symptomLabel).join(', '),
      if (local?.notes.trim().isNotEmpty == true) local!.notes.trim(),
    ];
    return SoftCard(
      key: const ValueKey('period-daily-log-action'),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            t.periodSelectedDay,
            style: AppTheme.f(11.5, color: gc.textSecondary),
          ),
          const SizedBox(height: 3),
          Text(
            MaterialLocalizations.of(context).formatFullDate(_selectedDate),
            style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text),
          ),
          const SizedBox(height: 5),
          Text(
            details.isNotEmpty
                ? details.join(' · ')
                : imported.isNotEmpty
                    ? t.periodFromHealthConnect
                    : t.periodNotRecorded,
            style: AppTheme.f(12, color: gc.textSecondary, height: 1.35),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            key: const ValueKey('period-open-day-log'),
            label: t.periodDailyDetailsTitle,
            onTap: _openDayLogEditor,
          ),
        ],
      ),
    );
  }

  Widget _recentEntries(GymColors gc) {
    final cycles = [...fit.periodEntries]
      ..sort((a, b) => b.startDate.compareTo(a.startDate));
    final daily = [...fit.periodDayLogs]
      ..sort((a, b) => b.date.compareTo(a.date));
    return Column(
      key: const ValueKey('period-recent-entries'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(t.recoveryRecent),
        const SizedBox(height: 8),
        if (cycles.isEmpty && daily.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              t.periodForecastNeedsHistory,
              style: AppTheme.f(12.5, color: gc.textSecondary, height: 1.4),
            ),
          ),
        for (final entry in cycles.take(5)) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _cycleEntryCard(gc, entry),
          ),
        ],
        for (final log in daily.take(5)) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _recentDayLogCard(gc, log),
          ),
        ],
      ],
    );
  }

  Widget _recentDayLogCard(GymColors gc, PeriodDayLog log) {
    final details = <String>[
      if (log.flow != null) _flowLabel(log.flow!),
      if (log.painLevel != null) '${t.periodPainLevel}: ${log.painLevel}',
      if (log.symptoms.isNotEmpty)
        log.symptoms.map(_symptomLabel).join(', '),
      if (log.cervicalMucus != null)
        '${t.periodCervicalMucus}: ${_mucusLabel(log.cervicalMucus!)}',
    ];
    return SoftCard(
      key: ValueKey('period-recent-day-${_dayKey(log.date)}'),
      radius: 16,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          _selectDay(log.date);
          _openDayLogEditor();
        },
        child: Row(
          children: [
            Icon(
              log.source == PeriodDayLogSource.healthConnect
                  ? PhosphorIconsRegular.heartbeat
                  : PhosphorIconsRegular.notepad,
              color: gc.textSecondary,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MaterialLocalizations.of(context)
                        .formatMediumDate(log.date),
                    style: AppTheme.f(
                      13,
                      weight: FontWeight.w700,
                      color: gc.text,
                    ),
                  ),
                  Text(
                    details.isEmpty
                        ? t.periodFromHealthConnect
                        : details.join(' · '),
                    style: AppTheme.f(
                      11.5,
                      color: gc.textSecondary,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              PhosphorIconsRegular.caretRight,
              size: 16,
              color: gc.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _calendar(
    GymColors gc,
    ({DateTime start, DateTime end})? projected,
    ({DateTime start, DateTime end})? fertile,
  ) {
    final firstOfMonth = DateTime(_visibleMonth.year, _visibleMonth.month);
    final firstDayIndex = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    final leadingDays = (firstOfMonth.weekday % 7 - firstDayIndex + 7) % 7;
    final firstCell = firstOfMonth.subtract(Duration(days: leadingDays));
    return SoftCard(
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
                    MaterialLocalizations.of(context)
                        .formatMonthYear(_visibleMonth),
                    style: AppTheme.f(
                      16,
                      weight: FontWeight.w700,
                      color: gc.text,
                    ),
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
                      MaterialLocalizations.of(context)
                          .narrowWeekdays[(firstDayIndex + index) % 7],
                      style: AppTheme.f(
                        10,
                        weight: FontWeight.w600,
                        color: gc.textTertiary,
                      ),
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
              final actual = fit.isPeriodDay(date);
              final predicted =
                  fit.periodForecastEnabled && _inRange(date, projected);
              final fertileDay =
                  fit.fertilityForecastEnabled && _inRange(date, fertile);
              final selected = _sameDay(date, _selectedDate);
              final dayLogs = fit.periodDayLogsFor(date);
              final hasLog = dayLogs.isNotEmpty;
              final hasWellbeing = dayLogs.any(
                (entry) => entry.energy != null || entry.sleep != null,
              );
              final hasProductEvents = dayLogs.any(
                (entry) => entry.productEvents.isNotEmpty,
              );
              final tooltip = [
                MaterialLocalizations.of(context).formatFullDate(date),
                if (hasLog) t.periodLegendDetails,
                if (hasWellbeing) t.periodLegendWellbeing,
                if (hasProductEvents) t.periodLegendProduct,
              ].join('\n');
              final color = actual
                  ? gc.accent
                  : predicted
                  ? gc.info
                  : fertileDay
                  ? gc.warn
                  : gc.text;
              return Tooltip(
                message: tooltip,
                child: InkWell(
                  key: ValueKey('period-day-${_dayKey(date)}'),
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => _selectDay(date),
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: actual
                          ? gc.accent.withValues(alpha: .18)
                          : predicted
                          ? gc.info.withValues(alpha: .12)
                          : null,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected
                            ? gc.info
                            : actual
                            ? gc.accent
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
                            weight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: inMonth ? color : gc.textTertiary,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (actual) _dot(gc.accent),
                            if (predicted)
                              _dot(
                                gc.info,
                                hollow: true,
                                key: ValueKey(
                                  'period-predicted-marker-${_dayKey(date)}',
                                ),
                              ),
                            if (fertileDay) _dot(gc.warn),
                            if (hasLog)
                              _dot(
                                gc.textSecondary,
                                key: ValueKey('period-details-marker-${_dayKey(date)}'),
                              ),
                            if (hasWellbeing)
                              _dot(
                                gc.sage,
                                key: ValueKey('period-wellbeing-marker-${_dayKey(date)}'),
                              ),
                            if (hasProductEvents)
                              _dot(
                                gc.brass,
                                key: ValueKey('period-product-marker-${_dayKey(date)}'),
                              ),
                          ],
                        ),
                      ],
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

  Widget _calendarLegend(
    GymColors gc,
    ({DateTime start, DateTime end})? projected,
    ({DateTime start, DateTime end})? fertile,
  ) => Wrap(
    spacing: 14,
    runSpacing: 8,
    children: [
      _legend(gc.accent, t.periodLegendLogged),
      if (fit.periodForecastEnabled && projected != null)
        _legend(gc.info, t.periodLegendProjected),
      if (fit.fertilityForecastEnabled && fertile != null)
        _legend(gc.warn, t.periodLegendFertile),
      _legend(gc.textSecondary, t.periodLegendDetails),
      _legend(gc.sage, t.periodLegendWellbeing),
      _legend(gc.brass, t.periodLegendProduct),
    ],
  );

  Widget _legend(Color color, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _dot(color),
      const SizedBox(width: 5),
      Text(label, style: AppTheme.f(10.5, color: context.gc.textSecondary)),
    ],
  );

  Widget _dot(Color color, {bool hollow = false, Key? key}) => Container(
    key: key,
    width: 5,
    height: 5,
    margin: const EdgeInsets.symmetric(horizontal: 1),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: hollow ? Colors.transparent : color,
      border: Border.all(color: color, width: 1),
    ),
  );

  Widget _forecastTile(
    GymColors gc, {
    required String title,
    required bool enabled,
    required ValueChanged<bool> onChanged,
    String? content,
  }) => SoftCard(
    radius: 16,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    child: Column(
      children: [
        Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          clipBehavior: Clip.antiAlias,
          child: SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(
              title,
              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text),
            ),
            value: enabled,
            onChanged: (value) => setState(() => onChanged(value)),
          ),
        ),
        if (content != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                content,
                style: AppTheme.f(12, color: gc.textSecondary, height: 1.35),
              ),
            ),
          ),
      ],
    ),
  );

  Widget _cycleActions(GymColors gc, DateTime today) {
    final ongoing = _ongoingEntry;
    final hasPeriod = fit.isPeriodDay(_selectedDate);
    final canLogSelectedDate = !_selectedDate.isAfter(today);
    return SoftCard(
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.periodSelectedDay,
            style: AppTheme.f(11.5, color: gc.textSecondary),
          ),
          const SizedBox(height: 3),
          Text(
            MaterialLocalizations.of(context).formatFullDate(_selectedDate),
            style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
          ),
          const SizedBox(height: 12),
          if (ongoing != null)
            PrimaryButton(
              key: const ValueKey('period-end'),
              label: t.periodEndOnSelectedDay,
              onTap: canLogSelectedDate ? _markPeriodEnd : null,
            )
          else if (!hasPeriod)
            PrimaryButton(
              key: const ValueKey('period-start'),
              label: t.periodStartOnSelectedDay,
              onTap: canLogSelectedDate ? _markPeriodStart : null,
            )
          else
            Text(
              t.periodAlreadyRecorded,
              style: AppTheme.f(12, color: gc.textSecondary),
            ),
        ],
      ),
    );
  }

  Widget _dayEditor(
    GymColors gc,
    List<PeriodDayLog> imported,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (imported.isNotEmpty) ...[
        SoftCard(
          radius: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    PhosphorIconsRegular.heartbeat,
                    size: 17,
                    color: gc.info,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    t.periodFromHealthConnect,
                    style: AppTheme.f(
                      12.5,
                      weight: FontWeight.w700,
                      color: gc.text,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final entry in imported) ...[
                if (entry.flow != null)
                  Text(
                    '${t.periodFlow}: ${_flowLabel(entry.flow!)}',
                    style: AppTheme.f(12, color: gc.textSecondary),
                  ),
                if (entry.cervicalMucus != null)
                  Text(
                    '${t.periodCervicalMucus}: ${_mucusLabel(entry.cervicalMucus!)}',
                    style: AppTheme.f(12, color: gc.textSecondary),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
      SoftCard(
        radius: 18,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _choiceField<PeriodFlow>(
              id: 'flow',
              label: t.periodFlowIntensity,
              value: _flow,
              options: [
                (PeriodFlow.spotting, t.periodFlowSpotting),
                (PeriodFlow.light, t.periodFlowLight),
                (PeriodFlow.medium, t.periodFlowMedium),
                (PeriodFlow.heavy, t.periodFlowHeavy),
              ],
              onChanged: (value) => _setDayEditorState(() => _flow = value),
            ),
            const SizedBox(height: 18),
            _painField(gc),
            const SizedBox(height: 18),
            Text(
              t.periodDailyWellbeing,
              style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
            ),
            const SizedBox(height: 4),
            Text(
              t.periodDailyWellbeingHint,
              style: AppTheme.f(11.5, color: gc.textSecondary),
            ),
            const SizedBox(height: 12),
            CheckInRow(
              key: const ValueKey('period-day-sleep'),
              icon: PhosphorIconsRegular.moon,
              label: t.checkInSleep,
              value: _sleep,
              color: gc.sage,
              onPick: (value) => _setDayEditorState(() => _sleep = value),
            ),
            const SizedBox(height: 12),
            CheckInRow(
              key: const ValueKey('period-day-energy'),
              icon: PhosphorIconsRegular.lightning,
              label: t.checkInEnergy,
              value: _energy,
              color: gc.brass,
              onPick: (value) => _setDayEditorState(() => _energy = value),
            ),
            const SizedBox(height: 18),
            _symptomChoices(gc),
          ],
        ),
      ),
      const SizedBox(height: 10),
      SoftCard(
        radius: 18,
        padding: EdgeInsets.zero,
        child: Material(
          color: gc.bgRaised,
          borderRadius: BorderRadius.circular(18),
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              key: const ValueKey('period-more-details'),
              initiallyExpanded: _clotLevel != null ||
                  _cervicalMucus != null ||
                  _product != null ||
                  _productEvents.isNotEmpty ||
                  _notesController.text.isNotEmpty,
              maintainState: true,
              tilePadding: const EdgeInsets.symmetric(horizontal: 16),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              title: Text(
                t.periodOptional,
                style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
              ),
              subtitle: Text(
                t.periodDailyDetailsTitle,
                style: AppTheme.f(11.5, color: gc.textSecondary),
              ),
              children: [_optionalDayFields(gc)],
            ),
          ),
        ),
      ),
    ],
  );

  Widget _painField(GymColors gc) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              t.periodPainLevel,
              style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
            ),
          ),
          Text(
            _painLevel == null ? t.periodNotRecorded : '$_painLevel/10',
            style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary),
          ),
        ],
      ),
      const SizedBox(height: 8),
      RulerPicker(
        key: const ValueKey('period-pain-ruler'),
        value: (_painLevel ?? 0).toDouble(),
        min: 0,
        max: 10,
        step: 1,
        majorEvery: 2,
        label: (value) => value.round().toString(),
        height: 72,
        onChanged: (value) =>
            _setDayEditorState(() => _painLevel = value.round()),
      ),
      Align(
        alignment: AlignmentDirectional.centerEnd,
        child: TextButton(
          key: const ValueKey('period-pain-not-recorded'),
          onPressed: () => _setDayEditorState(() => _painLevel = null),
          child: Text(t.periodNotRecorded),
        ),
      ),
    ],
  );

  Widget _optionalDayFields(GymColors gc) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _choiceField<PeriodClotLevel>(
        id: 'clots',
        label: t.periodClots,
        value: _clotLevel,
        options: [
          (PeriodClotLevel.none, t.periodClotsNone),
          (PeriodClotLevel.small, t.periodClotsSmall),
          (PeriodClotLevel.medium, t.periodClotsMedium),
          (PeriodClotLevel.large, t.periodClotsLarge),
        ],
        onChanged: (value) => _setDayEditorState(() => _clotLevel = value),
      ),
      const SizedBox(height: 16),
      _choiceField<PeriodCervicalMucus>(
        id: 'mucus',
        label: t.periodCervicalMucus,
        value: _cervicalMucus,
        options: [
          (PeriodCervicalMucus.dry, t.periodMucusDry),
          (PeriodCervicalMucus.sticky, t.periodMucusSticky),
          (PeriodCervicalMucus.creamy, t.periodMucusCreamy),
          (PeriodCervicalMucus.watery, t.periodMucusWatery),
          (PeriodCervicalMucus.eggWhite, t.periodMucusEggWhite),
        ],
        onChanged: (value) =>
            _setDayEditorState(() => _cervicalMucus = value),
      ),
      const SizedBox(height: 16),
      _choiceField<PeriodProduct>(
        id: 'product',
        label: t.periodProduct,
        value: _product,
        options: [
          (PeriodProduct.pad, t.periodProductPad),
          (PeriodProduct.tampon, t.periodProductTampon),
          (PeriodProduct.cup, t.periodProductCup),
          (PeriodProduct.disc, t.periodProductDisc),
          (PeriodProduct.other, t.periodProductOther),
        ],
        onChanged: (value) => _setDayEditorState(() {
          _product = value;
          _productProfileId = null;
        }),
      ),
      if (_product != null)
        PeriodProductEditor(
          product: _product!,
          eventDate: _selectedDate,
          profiles: fit.periodProductProfiles,
          selectedProfileId: _productProfileId,
          events: _productEvents,
          onProfileSelected: (id) =>
              _setDayEditorState(() => _productProfileId = id),
          onProfileSaved: (profile) {
            fit.savePeriodProductProfile(profile);
            _setDayEditorState(() => _productProfileId = profile.id);
          },
          onProfileRemoved: (id) {
            fit.removePeriodProductProfile(id);
            if (_productProfileId == id) {
              _setDayEditorState(() => _productProfileId = null);
            }
          },
          onEventAdded: (event) => _setDayEditorState(
            () => _productEvents = [..._productEvents, event],
          ),
          onEventRemoved: (id) => _setDayEditorState(
            () => _productEvents.removeWhere((event) => event.id == id),
          ),
        ),
      const SizedBox(height: 16),
      TextField(
        controller: _notesController,
        minLines: 2,
        maxLines: 5,
        decoration: InputDecoration(
          labelText: t.periodPrivateNotes,
          hintText: t.periodOptional,
          filled: true,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        t.periodHealthConnectHint,
        style: AppTheme.f(11, color: gc.textTertiary, height: 1.4),
      ),
    ],
  );

  Widget _cycleEntryCard(GymColors gc, PeriodEntry entry) => SoftCard(
    radius: 18,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                t.periodCycleRecord,
                style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
              ),
            ),
            if (entry.id.startsWith('hc-period-'))
              Text(
                t.periodFromHealthConnect,
                style: AppTheme.f(10.5, color: gc.info),
              )
            else ...[
              IconButton(
                key: const ValueKey('period-edit-cycle'),
                tooltip: t.periodEditCycle,
                onPressed: () => _editCycleDetails(entry),
                icon: const Icon(PhosphorIconsRegular.pencilSimple, size: 18),
              ),
              IconButton(
                key: const ValueKey('period-delete-cycle'),
                tooltip: t.deleteEntry,
                onPressed: () =>
                    setState(() => fit.removePeriodEntry(entry.id)),
                icon: const Icon(PhosphorIconsRegular.trash, size: 18),
              ),
            ],
          ],
        ),
        Text(
          '${t.periodStarted}: ${MaterialLocalizations.of(context).formatMediumDate(entry.startDate)}',
          style: AppTheme.f(12, color: gc.textSecondary),
        ),
        if (entry.endDate != null)
          Text(
            '${t.periodEnded}: ${MaterialLocalizations.of(context).formatMediumDate(entry.endDate!)}',
            style: AppTheme.f(12, color: gc.textSecondary),
          ),
        if (entry.cycleLength != null)
          Text(
            t.periodDays(entry.cycleLength!),
            style: AppTheme.f(12, color: gc.textSecondary),
          ),
        if (entry.symptoms.isNotEmpty)
          Text(
            '${t.periodSymptoms}: ${entry.symptoms.map(_symptomLabel).join(', ')}',
            style: AppTheme.f(12, color: gc.textSecondary),
          ),
        if (entry.notes.isNotEmpty)
          Text(entry.notes, style: AppTheme.f(12, color: gc.textSecondary)),
      ],
    ),
  );

  Widget _healthConnectCard(GymColors gc) => SoftCard(
    radius: 18,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.periodFromHealthConnect,
          style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
        ),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(t.healthLinkReadPeriods),
          subtitle: Text(t.healthLinkReadPeriodsHint),
          value: fit.hcPeriodsRead,
          onChanged: _setHealthConnectRead,
        ),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(t.healthLinkWritePeriods),
          subtitle: Text(t.healthLinkWritePeriodsHint),
          value: fit.hcPeriodsWrite,
          onChanged: _setHealthConnectWrite,
        ),
      ],
    ),
  );

  Widget _choiceField<T extends Object>({
    required String id,
    required String label,
    required T? value,
    required List<(T, String)> options,
    required ValueChanged<T?> onChanged,
  }) {
    final choices = <(T?, String)>[(null, t.periodNotRecorded), ...options];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.f(13, weight: FontWeight.w700, color: context.gc.text),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < choices.length; i++)
              _periodChoice(
                key: ValueKey('period-$id-choice-$i'),
                label: choices[i].$2,
                semanticLabel: '$label: ${choices[i].$2}',
                selected: value == choices[i].$1,
                onTap: () => onChanged(choices[i].$1),
              ),
          ],
        ),
      ],
    );
  }

  Widget _symptomChoices(GymColors gc) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        t.periodSymptoms,
        style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
      ),
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final symptom in _symptomOptions)
            _periodChoice(
              key: ValueKey('period-symptom-$symptom'),
              label: _symptomLabel(symptom),
              semanticLabel: '${t.periodSymptoms}: ${_symptomLabel(symptom)}',
              selected: _symptoms.contains(symptom),
              onTap: () => _setDayEditorState(() {
                if (!_symptoms.add(symptom)) _symptoms.remove(symptom);
              }),
            ),
        ],
      ),
    ],
  );

  Widget _periodChoice({
    required Key key,
    required String label,
    required String semanticLabel,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final gc = context.gc;
    return Semantics(
      key: key,
      button: true,
      selected: selected,
      label: semanticLabel,
      child: SizedBox(
        height: 48,
        child: Pill(
          label: label,
          bg: selected ? gc.ember : gc.bgRaised2,
          fg: selected ? gc.onEmber : gc.textSecondary,
          onTap: onTap,
          hPad: 12,
          vPad: 10,
          fontSize: 12.5,
        ),
      ),
    );
  }

  Future<void> _showPhaseGuide() => showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.gc.bgRaised,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.periodPhasesTitle,
              style: AppTheme.f(
                20,
                weight: FontWeight.w700,
                color: context.gc.text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.periodPhasesIntro,
              style: AppTheme.f(
                13,
                color: context.gc.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            for (final phase in PeriodPhase.values) ...[
              Text(
                _phaseLabel(phase),
                style: AppTheme.f(
                  14,
                  weight: FontWeight.w700,
                  color: context.gc.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _phaseDescription(phase),
                style: AppTheme.f(
                  12.5,
                  color: context.gc.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(
              t.periodPhaseCaveat,
              style: AppTheme.f(
                12,
                color: context.gc.textTertiary,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  String _flowLabel(PeriodFlow flow) => switch (flow) {
    PeriodFlow.spotting => t.periodFlowSpotting,
    PeriodFlow.light => t.periodFlowLight,
    PeriodFlow.medium => t.periodFlowMedium,
    PeriodFlow.heavy => t.periodFlowHeavy,
  };

  String _mucusLabel(PeriodCervicalMucus mucus) => switch (mucus) {
    PeriodCervicalMucus.dry => t.periodMucusDry,
    PeriodCervicalMucus.sticky => t.periodMucusSticky,
    PeriodCervicalMucus.creamy => t.periodMucusCreamy,
    PeriodCervicalMucus.watery => t.periodMucusWatery,
    PeriodCervicalMucus.eggWhite => t.periodMucusEggWhite,
  };


  String _symptomLabel(String id) => switch (id) {
    'cramps' => t.periodSymptomCramps,
    'bloating' => t.periodSymptomBloating,
    'headache' => t.periodSymptomHeadache,
    'fatigue' => t.periodSymptomFatigue,
    'lowMood' => t.periodSymptomLowMood,
    'nausea' => t.periodSymptomNausea,
    'backPain' => t.periodSymptomBackPain,
    'breastTenderness' => t.periodSymptomBreastTenderness,
    'diarrhea' => t.periodSymptomDiarrhea,
    'cravings' => t.periodSymptomCravings,
    'insomnia' => t.periodSymptomInsomnia,
    'dizziness' => t.periodSymptomDizziness,
    _ => id,
  };

  String _phaseLabel(PeriodPhase phase) => switch (phase) {
    PeriodPhase.menstrual => t.periodPhaseMenstrual,
    PeriodPhase.follicular => t.periodPhaseFollicular,
    PeriodPhase.ovulatory => t.periodPhaseOvulatory,
    PeriodPhase.luteal => t.periodPhaseLuteal,
  };

  String _phaseDescription(PeriodPhase phase) => switch (phase) {
    PeriodPhase.menstrual => t.periodPhaseMenstrualInfo,
    PeriodPhase.follicular => t.periodPhaseFollicularInfo,
    PeriodPhase.ovulatory => t.periodPhaseOvulatoryInfo,
    PeriodPhase.luteal => t.periodPhaseLutealInfo,
  };

  bool _inRange(DateTime day, ({DateTime start, DateTime end})? range) =>
      range != null &&
      !_dateOnly(day).isBefore(_dateOnly(range.start)) &&
      !_dateOnly(day).isAfter(_dateOnly(range.end));

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool _sameDay(DateTime a, DateTime b) => _dateOnly(a) == _dateOnly(b);

  static String _dayKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}
