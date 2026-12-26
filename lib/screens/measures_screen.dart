import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/measure.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'pressure_screen.dart';
import '../widgets/charts.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/rolling_text.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/svg_icon.dart';
import '../widgets/ui_kit.dart';
import 'trend_screen.dart';

const List<int> _kMeasureRanges = [30, 90, 365, 0];

class MeasuresScreen extends StatefulWidget {
  const MeasuresScreen({super.key});

  @override
  State<MeasuresScreen> createState() => _MeasuresScreenState();
}

class _MeasuresScreenState extends State<MeasuresScreen> {
  late int _range = _kMeasureRanges.firstWhere(
    (days) => fit.allMeasureKeys.any((k) => fit.measureSeries(k, days: days).length >= 3),
    orElse: () => 0,
  );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScreenHeader(
              title: t.measures,
              subtitle: t.measureCount(fit.measures.length),
              onBack: fit.backFromMeasures,
            ),
            const SizedBox(height: 14),
            Text(t.measuresHint, style: AppTheme.s(13, color: gc.textSecondary, height: 1.5)),
            const SizedBox(height: 18),
            const _ReminderRow(),
            const SizedBox(height: 22),
            if (fit.allMeasureKeys.any((k) => fit.measureSeries(k).length > 1)) ...[
              Row(children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, end: 12),
                    child: SectionLabel(t.measureChartsOver),
                  ),
                ),
                SegToggle([
                  for (final days in _kMeasureRanges)
                    SegOption(
                      switch (days) { 30 => t.days30, 90 => t.days90, 365 => t.days365, _ => t.daysAll },
                      days == _range,
                      () => setState(() => _range = days),
                    ),
                ], hPad: 11),
              ]),
              const SizedBox(height: 12),
            ],
            _MeasureGrid(keys: fit.allMeasureKeys, range: _range),
            const SizedBox(height: 4),
            GhostButton(
              label: t.newMeasure,
              icon: PhosphorIconsBold.plus,
              onTap: () => showNewMeasureSheet(context),
            ),
          ],
        ),
      ),
    );
  }
}

const List<int> _kMeasureEvery = [0, 7, 14, 30];

class _ReminderRow extends StatelessWidget {
  const _ReminderRow();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final every = fit.measureEveryDays;
    final left = fit.daysUntilMeasure;
    final due = left != null && left <= 0;
    return Pressable(
      scale: 0.98,
      onTap: () {
        HapticFeedback.selectionClick();
        showAppSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (sheet) => AppSheet(children: [
            SheetTitle(t.measureEvery),
            const SizedBox(height: 18),
            const _MeasureReminder(),
            const SizedBox(height: 18),
            PrimaryButton(label: titleCase(t.done), onTap: () => Navigator.of(sheet).pop(), height: 52),
          ]),
        );
      },
      child: SoftCard(
        radius: 16,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(children: [
          Icon(PhosphorIconsRegular.bell, size: 18, color: gc.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(t.measureEvery, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
          ),
          const SizedBox(width: 10),
          Text(
            every <= 0
                ? t.photoEveryOff
                : due
                    ? t.measureDueNow
                    : t.photoEveryDays(every),
            style: AppTheme.f(13, weight: FontWeight.w600, color: due ? gc.accent : gc.textSecondary),
          ),
          const SizedBox(width: 8),
          Icon(PhosphorIconsBold.caretRight, size: 12, color: gc.textTertiary),
        ]),
      ),
    );
  }
}

class _MeasureReminder extends StatelessWidget {
  const _MeasureReminder();

  Future<void> _custom(BuildContext context) async {
    final current = fit.measureEveryDays;
    final days = await askNumber(context,
        title: t.measureEvery, initial: '${current > 0 ? current : 21}', decimal: false);
    if (days != null) fit.setMeasureEvery(days.round());
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: fit, builder: (context, _) => _body(context));
  }

  Widget _body(BuildContext context) {
    final gc = context.gc;
    final current = fit.measureEveryDays;
    final custom = current > 0 && !_kMeasureEvery.contains(current);
    final left = fit.daysUntilMeasure;
    final due = left != null && left <= 0;
    Widget tab(String label, bool on, VoidCallback onTap) => Expanded(
          child: Semantics(
            button: true,
            selected: on,
            label: label,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                onTap();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: on ? gc.ember : Colors.transparent,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(label,
                        maxLines: 1,
                        style: AppTheme.f(13, weight: FontWeight.w600, color: on ? gc.onEmber : gc.textSecondary)),
                  ),
                ),
              ),
            ),
          ),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: SectionLabel(t.intervalDays),
          ),
        ),
        if (left != null)
          Text(due ? t.measureDueNow : t.measureNextIn(left),
              style: AppTheme.f(12, weight: FontWeight.w600, color: due ? gc.accent : gc.textTertiary)),
      ]),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
        child: Row(children: [
          for (final days in _kMeasureEvery)
            tab(days <= 0 ? t.photoEveryOff : '$days', current == days, () => fit.setMeasureEvery(days)),
          tab(custom ? '$current' : t.custom, custom, () => _custom(context)),
        ]),
      ),
    ]);
  }
}

class _MeasureGrid extends StatelessWidget {
  const _MeasureGrid({required this.keys, required this.range});

  final List<String> keys;
  final int range;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (var i = 0; i < keys.length; i += 2)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(child: _MeasureTile(key: ValueKey(keys[i]), measureKey: keys[i], range: range)),
              const SizedBox(width: 10),
              Expanded(
                child: i + 1 < keys.length
                    ? _MeasureTile(key: ValueKey(keys[i + 1]), measureKey: keys[i + 1], range: range)
                    : const SizedBox.shrink(),
              ),
            ]),
          ),
        ),
    ]);
  }
}

class _MeasureTile extends StatelessWidget {
  const _MeasureTile({super.key, required this.measureKey, required this.range});

  final String measureKey;
  final int range;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final latest = fit.latestMeasure(measureKey);
    final change = fit.measureChange(measureKey, days: range);
    final series = fit.measureSeries(measureKey, days: range);

    return Pressable(
      onTap: () => fit.isPressure(measureKey) ? openPressureScreen(context) : showMeasureSheet(context, measureKey),
      child: SoftCard(
        radius: 16,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                child: Text(fit.measureTitle(measureKey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.s(12, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
              ),
              if (latest == null) Icon(PhosphorIconsRegular.plusCircle, size: 18, color: gc.textTertiary),
            ]),
            const SizedBox(height: 8),
            if (latest == null)
              Text('—', style: AppTheme.d(22, weight: FontWeight.w700, color: gc.textTertiary))
            else
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Ltr(child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(fit.measureHeadline(latest),
                        style: AppTheme.d(22, weight: FontWeight.w700, color: gc.text)),
                    const SizedBox(width: 3),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(fit.measureUnit(measureKey),
                          style: AppTheme.d(12, weight: FontWeight.w600, color: gc.textSecondary)),
                    ),
                    if (change != null && change != 0) ...[
                      const SizedBox(width: 8),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text('${change > 0 ? '+' : ''}${fmt(change)}',
                            style: AppTheme.s(12,
                                weight: FontWeight.w600, color: change > 0 ? gc.sage : gc.accent)),
                      ),
                    ],
                  ],
                )),
              ),
            const Spacer(),
            if (series.length > 1) ...[
              const SizedBox(height: 10),
              Sparkline(
                values: series,
                height: 26,
                color: gc.accent,
                scale: fmt,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<void> showMeasureSheet(BuildContext context, String key) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MeasureSheet(measureKey: key),
    );

class _MeasureSheet extends StatefulWidget {
  const _MeasureSheet({required this.measureKey});

  final String measureKey;

  @override
  State<_MeasureSheet> createState() => _MeasureSheetState();
}

class _Field {
  _Field(this.label, this.value, this.lo, this.hi, this.step, this.major, {this.on = true});

  final String label;
  double value;
  double lo;
  double hi;
  final double step;
  final int major;
  bool on;
}

class _MeasureSheetState extends State<_MeasureSheet> {
  static const _rangesCm = {
    'neck': (15.0, 80.0, 38.0),
    'shoulders': (25.0, 200.0, 115.0),
    'chest': (40.0, 200.0, 100.0),
    'arm': (10.0, 80.0, 34.0),
    'forearm': (10.0, 60.0, 28.0),
    'waist': (30.0, 200.0, 84.0),
    'abdomen': (30.0, 200.0, 88.0),
    'hips': (40.0, 200.0, 98.0),
    'thigh': (20.0, 120.0, 56.0),
    'calf': (15.0, 80.0, 38.0),
  };

  final _note = TextEditingController();

  String get _key => widget.measureKey;
  bool get _pct => fit.isPercent(_key);
  bool get _free => fit.isFreeMeasure(_key);
  bool get _bp => fit.isPressure(_key);
  bool get _sided => fit.isSidedMeasure(_key);
  double get _step => 0.1;
  int get _major => 10;

  (double, double) get _baseRange {
    if (_free) return (0, 100);
    if (_pct) return (3, 60);
    final r = _rangesCm[_key] ?? (10.0, 200.0, 50.0);
    return (_snap(fit.toDisplayCm(r.$1)), _snap(fit.toDisplayCm(r.$2)));
  }

  double get _typedMax => _free ? 99999 : (_pct ? 100 : _snap(fit.toDisplayCm(400)));

  double _snap(double v) => (v / _step).round() * _step;

  double _start(double? raw) {
    if (raw != null && raw > 0) return _snap(fit.toDisplayMeasure(_key, raw));
    if (_free) return 50.0;
    if (_pct) return 20.0;
    return _snap(fit.toDisplayCm((_rangesCm[_key] ?? (10.0, 200.0, 50.0)).$3));
  }

  _Field _length(String label, double value) {
    final (lo, hi) = _around(value);
    return _Field(label, value, lo, hi, _step, _major);
  }

  late final BodyMeasure? _latest = fit.latestMeasure(_key);

  late final _Field _single = _length('', _start(_latest?.value));
  late final List<_Field> _sides = [
    _length(t.measureLeft, _start(_latest?.left ?? _latest?.value)),
    _length(t.measureRight, _start(_latest?.right ?? _latest?.value)),
  ];
  late final List<_Field> _pressure = [
    _Field(t.bpHigh, _latest?.value ?? 120, 60, 250, 1, 10),
    _Field(t.bpLow, _latest?.low ?? 80, 30, 160, 1, 10),
    _Field(t.bpPulse, (_latest?.pulse ?? 70).toDouble(), 30, 220, 1, 10, on: _latest?.pulse != null),
  ];

  int _active = 0;

  List<_Field> get _fields => _bp ? _pressure : (_sided ? _sides : [_single]);

  _Field get _field => _fields[_active.clamp(0, _fields.length - 1)];

  String _show(double v) =>
      _bp ? '${v.round()}' : decimalText(v.toStringAsFixed(1));

  (double, double) _around(double v) {
    final (lo, hi) = _baseRange;
    if (_free) {
      final top = math.max(hi, (v * 1.6 / 10).ceil() * 10.0);
      return (0, top);
    }
    return (math.min(lo, v), math.max(hi, v));
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _rename() async {
    final c = fit.customMeasure(_key);
    if (c == null) return;
    final name = await askText(context, title: t.measureRename, initial: c.name, hint: t.measureNameHint);
    if (name == null || name.trim().isEmpty || !mounted) return;
    fit.editCustomMeasure(_key, name: name);
    setState(() {});
  }

  Future<void> _delete() async {
    final c = fit.customMeasure(_key);
    if (c == null) return;
    final ok = await askConfirm(context,
        title: t.measureDeleteTitle(c.name), body: t.measureDeleteBody, confirmLabel: t.delete, danger: true);
    if (!ok || !mounted) return;
    Navigator.of(context).pop();
    fit.deleteCustomMeasure(_key);
  }

  void _save() {
    final note = _note.text;
    if (_bp) {
      final pulse = _pressure[2];
      fit.addPressure(_pressure[0].value.round(), _pressure[1].value.round(),
          pulse: pulse.on ? pulse.value.round() : null, note: note);
    } else if (_sided) {
      fit.addMeasure(_key, 0, left: _sides[0].value, right: _sides[1].value, note: note);
    } else {
      if (_single.value <= 0) return;
      fit.addMeasure(_key, _single.value, note: note);
    }
    Navigator.of(context).pop();
  }

  Future<void> _type() async {
    final f = _field;
    final typed = await askNumber(context,
        title: f.label.isEmpty ? fit.measureTitle(_key) : f.label, initial: _show(f.value), decimal: !_bp);
    if (typed == null || !mounted || typed <= 0) return;
    setState(() {
      if (_bp) {
        f.value = typed.round().clamp(f.lo, f.hi).toDouble();
      } else {
        f.value = math.max(_step, _snap(typed.clamp(_step, _typedMax)));
        final (lo, hi) = _around(f.value);
        f.lo = lo;
        f.hi = hi;
      }
      f.on = true;
    });
  }

  void _pick(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      _active = i;
      _fields[i].on = true;
    });
  }

  void _setSided(bool on) {
    if (on == _sided) return;
    setState(() {
      fit.toggleSidedMeasure(_key);
      _active = 0;
    });
  }

  Widget _bigValue(GymColors gc) => Center(
        child: Ltr(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              RollingText(_show(_single.value),
                  style: AppTheme.f(54, weight: FontWeight.w800, color: gc.text, height: 1.1)),
              const SizedBox(width: 6),
              Text(fit.measureUnit(_key), style: AppTheme.f(18, weight: FontWeight.w700, color: gc.textSecondary)),
            ],
          ),
        ),
      );

  Widget _tile(GymColors gc, int i) {
    final f = _fields[i];
    final on = i == _active;
    final unit = _bp ? '' : fit.measureUnit(_key);
    final value = unit.isEmpty ? _show(f.value) : '${_show(f.value)} $unit';
    return Semantics(
      button: true,
      selected: on,
      label: f.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pick(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: on ? gc.bgRaised2 : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: on ? gc.accent.withValues(alpha: 0.5) : gc.border.withValues(alpha: 0.6)),
          ),
          child: Column(children: [
            Text(f.label.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
            const SizedBox(height: 4),
            SizedBox(
              height: 32,
              child: Center(
                child: f.on
                    ? Ltr(
                        child: FitText(value,
                            style: AppTheme.f(26, weight: FontWeight.w800, color: on ? gc.text : gc.textSecondary)),
                      )
                    : Text(t.bpPulseAdd, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _noteField(GymColors gc) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
        child: TextField(
          controller: _note,
          maxLength: 200,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: gc.accent,
          style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: t.measureNoteHint,
            hintStyle: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textTertiary),
            counterText: '',
          ),
        ),
      );

  Widget _iconButton(GymColors gc, IconData icon, String label, VoidCallback onTap, double size) => Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(icon, size: size, color: gc.textSecondary),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final history = fit.measureHistory(_key);
    final f = _field;

    return Container(
      decoration: sheetDecoration(gc),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SheetHandle(margin: const EdgeInsets.symmetric(vertical: 12)),
            Flexible(
              child: SheetScroll(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(children: [
                      Expanded(
                        child: Text(fit.measureTitle(_key),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                      ),
                      if (fit.isCustomMeasure(_key))
                        _iconButton(gc, PhosphorIconsRegular.pencilSimple, t.measureRename, _rename, 19),
                      _iconButton(gc, PhosphorIconsRegular.keyboard, fit.measureTitle(_key), _type, 20),
                    ]),
                    if (fit.canSide(_key)) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: SegToggle([
                          SegOption(t.measureOneValue, !_sided, () => _setSided(false)),
                          SegOption(t.eachSide, _sided, () => _setSided(true)),
                        ]),
                      ),
                    ],
                    const SizedBox(height: 10),
                    if (_fields.length == 1)
                      _bigValue(gc)
                    else
                      Row(children: [
                        for (var i = 0; i < _fields.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(child: _tile(gc, i)),
                        ],
                      ]),
                    const SizedBox(height: 14),
                    RulerPicker(
                      key: ValueKey('${_fields.length}-$_active'),
                      value: f.value.clamp(f.lo, f.hi),
                      min: f.lo,
                      max: f.hi,
                      step: f.step,
                      majorEvery: f.major,
                      label: (v) => '${v.round()}',
                      onChanged: (v) => setState(() {
                        f.value = v;
                        f.on = true;
                      }),
                    ),
                    const SizedBox(height: 14),
                    _noteField(gc),
                    const SizedBox(height: 14),
                    PrimaryButton(label: t.save, onTap: _save, height: 52),
                    if (history.isNotEmpty && !_bp) ...[
                      const SizedBox(height: 22),
                      Text(t.measureHistory,
                          style: AppTheme.d(12, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 2)),
                      const SizedBox(height: 10),
                      for (final m in history.take(history.length > 8 ? 5 : 8)) _MeasureRow(entry: m, onDeleted: () => setState(() {})),
                      if (history.length > 1) ...[
                        const SizedBox(height: 12),
                        Row(children: [
                          if (history.length > 8) ...[
                            Expanded(child: _more(gc, t.seeAllCount(history.length), PhosphorIconsRegular.listBullets, _openHistory)),
                            const SizedBox(width: 8),
                          ],
                          Expanded(child: _more(gc, t.measureChart, PhosphorIconsRegular.chartLine, _openTrend)),
                        ]),
                      ],
                    ],
                    if (fit.isCustomMeasure(_key)) ...[
                      const SizedBox(height: 10),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: _delete,
                        child: SizedBox(
                          height: 44,
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(PhosphorIconsRegular.trash, size: 16, color: gc.danger),
                            const SizedBox(width: 8),
                            Text(t.measureDelete, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.danger)),
                          ]),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openHistory() async {
    HapticFeedback.selectionClick();
    await showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _HistorySheet(measureKey: _key),
    );
    if (mounted) setState(() {});
  }

  void _openTrend() => openTrendScreen(context, title: fit.measureTitle(_key), series: [
        TrendSeries(
          name: fit.measureTitle(_key),
          unit: fit.measureUnit(_key),
          points: [
            for (final m in fit.measureHistory(_key).reversed) (date: m.date, value: fit.toDisplayMeasure(_key, m.value)),
          ],
          format: (v) => fmt((v * 10).round() / 10),
          judged: false,
        ),
      ]);

  Widget _more(GymColors gc, String label, IconData icon, VoidCallback onTap) => Pressable(
        scale: 0.98,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 16, color: gc.textSecondary),
              const SizedBox(width: 8),
              Text(label, maxLines: 1, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
            ]),
          ),
        ),
      );
}

class _HistorySheet extends StatefulWidget {
  const _HistorySheet({required this.measureKey});

  final String measureKey;

  @override
  State<_HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<_HistorySheet> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _gone() {
    if (fit.measureHistory(widget.measureKey).isEmpty) {
      Navigator.of(context).pop();
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final history = fit.measureHistory(widget.measureKey);
    bool opens(int i) =>
        i == 0 || history[i].date.month != history[i - 1].date.month || history[i].date.year != history[i - 1].date.year;
    return AppSheet(scroll: false, bottom: 0, children: [
      SheetTitle(fit.measureTitle(widget.measureKey), subtitle: t.measureCount(history.length)),
      const SizedBox(height: 8),
      Flexible(
        child: ScrollFade(
          controller: _scroll,
          child: ListView.builder(
            controller: _scroll,
            shrinkWrap: history.length < 40,
            padding: const EdgeInsets.only(bottom: 28),
            itemCount: history.length,
            itemBuilder: (context, i) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (opens(i))
                Padding(
                  padding: const EdgeInsets.only(top: 14, bottom: 6),
                  child: SectionLabel(t.monthYear(history[i].date)),
                ),
              _MeasureRow(entry: history[i], onDeleted: _gone),
            ]),
          ),
        ),
      ),
    ]);
  }
}

class _MeasureRow extends StatelessWidget {
  const _MeasureRow({required this.entry, required this.onDeleted});

  final BodyMeasure entry;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(children: [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${t.shortDateYear(entry.date)} · ${t.clockTime(entry.date)}',
                style: AppTheme.s(12.5, color: gc.textSecondary)),
            if (entry.note.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(entry.note, style: AppTheme.s(12.5, color: gc.textTertiary, height: 1.35)),
            ],
          ]),
        ),
      ),
      const SizedBox(width: 10),
      Ltr(child: Text(fit.measureEntryLabel(entry), style: AppTheme.s(13.5, weight: FontWeight.w600, color: gc.text))),
      Semantics(
        button: true,
        label: t.delete,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () async {
            final ok = await askConfirm(context,
                title: t.deleteEntry,
                body: '${fit.measureEntryLabel(entry)} · ${t.shortDateYear(entry.date)}',
                confirmLabel: t.delete,
                danger: true);
            if (!ok) return;
            fit.deleteMeasure(entry);
            if (context.mounted) onDeleted();
          },
          child: SizedBox(
            width: 36,
            height: 36,
            child: Align(alignment: AlignmentDirectional.centerEnd, child: SvgPathIcon(Ic.close, size: 12, color: gc.textTertiary)),
          ),
        ),
      ),
    ]);
  }
}

Future<void> showNewMeasureSheet(BuildContext context) async {
  final id = await showAppSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _NewMeasureSheet(),
  );
  if (id != null && id.isNotEmpty && context.mounted) showMeasureSheet(context, id);
}

class _NewMeasureSheet extends StatefulWidget {
  const _NewMeasureSheet();

  @override
  State<_NewMeasureSheet> createState() => _NewMeasureSheetState();
}

class _NewMeasureSheetState extends State<_NewMeasureSheet> {
  final _name = TextEditingController();
  final _unit = TextEditingController();
  bool _length = true;

  @override
  void dispose() {
    _name.dispose();
    _unit.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) {
      HapticFeedback.heavyImpact();
      return;
    }
    final id = fit.addCustomMeasure(_name.text, unit: _unit.text, length: _length);
    Navigator.of(context).pop(id);
  }

  Widget _field(GymColors gc, TextEditingController c, String hint, {bool autofocus = false, int max = 40}) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
        child: TextField(
          controller: c,
          autofocus: autofocus,
          maxLength: max,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: gc.accent,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _save(),
          style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: AppTheme.f(15, weight: FontWeight.w500, color: gc.textTertiary),
            counterText: '',
          ),
        ),
      );

  Widget _kind(GymColors gc, bool length, String title, String hint) {
    final on = _length == length;
    return Expanded(
      child: Semantics(
        button: true,
        selected: on,
        label: title,
        child: Pressable(
          scale: 0.97,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _length = length);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: on ? gc.accent.withValues(alpha: 0.12) : gc.bgRaised2,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: on ? gc.accent : Colors.transparent, width: 1.5),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 3),
              Text(hint, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ready = _name.text.trim().isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        padding: sheetPad(context),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.newMeasure, subtitle: t.newMeasureHint),
              const SizedBox(height: 18),
              _field(gc, _name, t.measureNameHint, autofocus: true),
              const SizedBox(height: 12),
              IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  _kind(gc, true, t.measureKindLength, t.measureKindLengthHint),
                  const SizedBox(width: 8),
                  _kind(gc, false, t.measureKindOther, t.measureKindOtherHint),
                ]),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: _length
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: _field(gc, _unit, '${t.measureUnit} · ${t.measureUnitHint}', max: 8),
                      ),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                label: t.save,
                bg: ready ? null : gc.bgRaised2,
                fg: ready ? null : gc.textTertiary,
                onTap: _save,
                height: 52,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
