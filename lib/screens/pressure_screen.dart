import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/measure.dart';
import '../services/health_metrics.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/app_background.dart';
import '../widgets/charts.dart';
import '../widgets/dialogs.dart';
import '../widgets/rolling_text.dart';
import '../widgets/ui_kit.dart';
import 'measures_screen.dart' show showMeasureSheet;

enum BpLevel { normal, elevated, stage1, stage2, crisis }

BpLevel bpLevel(int sys, int dia) {
  if (sys > 180 || dia > 120) return BpLevel.crisis;
  if (sys >= 140 || dia >= 90) return BpLevel.stage2;
  if (sys >= 130 || dia >= 80) return BpLevel.stage1;
  if (sys >= 120) return BpLevel.elevated;
  return BpLevel.normal;
}

class BpReading {
  const BpReading(this.at, this.sys, this.dia, {this.pulse, this.note = '', this.own});

  final DateTime at;
  final int sys;
  final int dia;
  final int? pulse;
  final String note;
  final BodyMeasure? own;

  bool get synced => own == null;
  BpLevel get level => bpLevel(sys, dia);
}

List<BpReading> bpReadings() {
  final out = <BpReading>[
    for (final m in fit.measures)
      if (m.key == 'bp' && m.low != null)
        BpReading(m.date, m.value.round(), m.low!.round(), pulse: m.pulse, note: m.note, own: m),
  ];
  final synced = fit.healthByDay[HealthMetric.bloodPressure] ?? const {};
  for (final e in synced.entries) {
    if (e.value.length < 2) continue;
    final day = DateTime.tryParse(e.key);
    if (day == null) continue;
    out.add(BpReading(DateTime(day.year, day.month, day.day, 12), e.value[0].round(), e.value[1].round()));
  }
  out.sort((a, b) => a.at.compareTo(b.at));
  return out;
}

String bpLevelName(BpLevel l) => switch (l) {
      BpLevel.normal => t.bpNormal,
      BpLevel.elevated => t.bpElevated,
      BpLevel.stage1 => t.bpStage1,
      BpLevel.stage2 => t.bpStage2,
      BpLevel.crisis => t.bpCrisis,
    };

Color bpLevelColor(GymColors gc, BpLevel l) => switch (l) {
      BpLevel.normal => gc.sage,
      BpLevel.elevated => gc.textSecondary,
      BpLevel.stage1 || BpLevel.stage2 => gc.accent,
      BpLevel.crisis => gc.danger,
    };

Future<void> openPressureScreen(BuildContext context) {
  HapticFeedback.selectionClick();
  return Navigator.of(context).push(PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 320),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, _, _) => const PressureScreen(),
    transitionsBuilder: (_, a, _, child) {
      final curve = CurvedAnimation(parent: a, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
      return FadeTransition(
        opacity: curve,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.04), end: Offset.zero).animate(curve),
          child: child,
        ),
      );
    },
  ));
}

class PressureScreen extends StatefulWidget {
  const PressureScreen({super.key});

  @override
  State<PressureScreen> createState() => _PressureScreenState();
}

class _PressureScreenState extends State<PressureScreen> {
  static const _ranges = [7, 30, 90, 0];
  int? _range;
  int? _touch;

  int _bestRange(List<BpReading> all) {
    final now = DateTime.now();
    for (final r in _ranges) {
      if (_since(all, r, now).length >= 3) return r;
    }
    return 0;
  }

  List<BpReading> _since(List<BpReading> all, int days, DateTime now) {
    if (days <= 0) return all;
    final from = DateTime(now.year, now.month, now.day - (days - 1));
    return [for (final r in all) if (!r.at.isBefore(from)) r];
  }

  String _rangeLabel(int r) => switch (r) {
        7 => t.days7,
        30 => t.days30,
        90 => t.days90,
        _ => t.daysAll,
      };

  void _setRange(int r) {
    if (r == _range) return;
    HapticFeedback.selectionClick();
    setState(() {
      _range = r;
      _touch = null;
    });
  }

  void _setTouch(int? i) {
    if (i == _touch) return;
    if (i != null) HapticFeedback.selectionClick();
    setState(() => _touch = i);
  }

  String _day(DateTime d, {bool time = false}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(d.year, d.month, d.day);
    final name = day == today
        ? t.noteToday
        : day == DateTime(today.year, today.month, today.day - 1)
            ? t.noteYesterday
            : (d.year == now.year ? t.shortDate(d) : t.shortDateYear(d));
    return time ? '$name · ${t.clockTime(d)}' : name;
  }

  List<BpReading> _demo() {
    final now = DateTime.now();
    const values = [[124, 82], [121, 80], [126, 83], [119, 78], [122, 79], [117, 76], [120, 78], [116, 75]];
    return [
      for (final (i, v) in values.indexed) BpReading(DateTime(now.year, now.month, now.day - (values.length - 1 - i) * 3), v[0], v[1]),
    ];
  }

  String _pair(num sys, num dia) => '${sys.round()}/${dia.round()}';

  Future<void> _delete(BpReading r) async {
    final own = r.own;
    if (own == null) return;
    final ok = await askConfirm(context,
        title: t.bpDeleteTitle,
        body: '${_pair(r.sys, r.dia)} mmHg · ${_day(r.at, time: true)}',
        confirmLabel: t.delete,
        danger: true);
    if (!ok || !mounted) return;
    setState(() => _touch = null);
    fit.deleteMeasure(own);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: fit, builder: (context, _) => _body(context));
  }

  Widget _body(BuildContext context) {
    final gc = context.gc;
    final all = bpReadings();
    final range = _range ?? _bestRange(all);
    final shown = _since(all, range, DateTime.now());
    final touch = _touch == null || _touch! >= shown.length ? null : _touch;
    final focus = shown.isEmpty ? (all.isEmpty ? null : all.last) : shown[touch ?? shown.length - 1];
    final height = MediaQuery.sizeOf(context).height;
    final chartH = (height * 0.3).clamp(200.0, 280.0);
    final synced = all.any((r) => r.synced);

    final head = <Widget>[
      const SizedBox(height: 14),
      if (focus != null) ...[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _hero(gc, focus, touch != null),
        ),
        const SizedBox(height: 14),
      ],
      SizedBox(
        height: chartH,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: KeyedSubtree(
            key: ValueKey(range),
            child: shown.isEmpty
                ? IgnorePointer(child: Opacity(opacity: 0.3, child: _PressureChart(readings: _demo(), touch: null, onTouch: (_) {})))
                : _PressureChart(readings: shown, touch: touch, onTouch: _setTouch),
          ),
        ),
      ),
      const SizedBox(height: 12),
      if (shown.isEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 2, 32, 4),
          child: Text(all.isEmpty ? t.bpEmpty : t.trendNeedMore,
              textAlign: TextAlign.center,
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textTertiary, height: 1.45)),
        ),
      if (all.isNotEmpty)
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SegToggle([
              for (final r in _ranges) SegOption(_rangeLabel(r), r == range, () => _setRange(r)),
            ]),
          ),
        ),
      const SizedBox(height: 18),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: GhostButton(
          label: t.healthAddReading,
          icon: PhosphorIconsBold.plus,
          highlight: true,
          onTap: () => showMeasureSheet(context, 'bp'),
        ),
      ),
      if (shown.isNotEmpty) ...[
        const SizedBox(height: 22),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _summary(gc, shown, range)),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 20, 10),
          child: Text(sentenceCase(t.historyTitle), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
        ),
      ],
    ];
    final rows = math.min(shown.length, 200);

    return Material(
      color: gc.bg,
      child: Stack(children: [
        Positioned.fill(child: AppBackground(pattern: fit.bgPattern, photo: fit.bgPhotoPath, dim: fit.bgDim)),
        SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: ScreenHeader(
                  title: t.healthBloodPressure,
                  subtitle: synced ? '${t.bpReadings(all.length)} · ${health('Health Connect')}' : t.bpReadings(all.length),
                  onBack: () => Navigator.of(context).maybePop(),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.only(bottom: 24 + MediaQuery.paddingOf(context).bottom),
                  itemCount: head.length + rows,
                  itemBuilder: (context, i) {
                    if (i < head.length) return head[i];
                    final k = i - head.length;
                    final idx = shown.length - 1 - k;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _row(gc, shown[idx], first: k == 0, last: k == rows - 1, on: touch == idx,
                          onTap: () => _setTouch(touch == idx ? null : idx)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _hero(GymColors gc, BpReading? r, bool touched) {
    final level = r?.level;
    final meta = [
      if (r?.pulse != null) '${r!.pulse} ${t.healthBpm}',
      if (r != null) r.synced ? '${_day(r.at)} · ${health('Health Connect')}' : _day(r.at, time: true),
    ].join(' · ');
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Ltr(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              RollingText(r == null ? '—' : _pair(r.sys, r.dia),
                  style: AppTheme.d(44, weight: FontWeight.w800, color: gc.text, height: 1.05)),
              if (r != null) ...[
                const SizedBox(width: 6),
                Text('mmHg', style: AppTheme.f(16, weight: FontWeight.w700, color: gc.textSecondary)),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: 6),
      Text.rich(
        TextSpan(children: [
          if (level != null)
            TextSpan(
              text: '${bpLevelName(level)}   ',
              style: AppTheme.f(13, weight: FontWeight.w800, color: bpLevelColor(gc, level)),
            ),
          TextSpan(
            text: ltr(meta),
            style: AppTheme.f(13, weight: FontWeight.w600, color: touched ? gc.text : gc.textTertiary),
          ),
        ]),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ]);
  }

  Widget _summary(GymColors gc, List<BpReading> shown, int range) {
    double mean(Iterable<num> xs) => xs.fold(0.0, (a, b) => a + b) / xs.length;
    final low = shown.reduce((a, b) => a.sys <= b.sys ? a : b);
    final high = shown.reduce((a, b) => a.sys >= b.sys ? a : b);
    final pulses = [for (final r in shown) ?r.pulse];
    final normal = shown.where((r) => r.level == BpLevel.normal).length;
    final avgSys = mean(shown.map((r) => r.sys)), avgDia = mean(shown.map((r) => r.dia));
    final avgLevel = bpLevel(avgSys.round(), avgDia.round());
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
        child: Column(children: [
          for (final (i, row) in [
            _line(gc, '${t.recapAvgLabel} · ${_rangeLabel(range).toLowerCase()}', '${_pair(avgSys, avgDia)} mmHg',
                tag: bpLevelName(avgLevel), tagColor: bpLevelColor(gc, avgLevel)),
            _line(gc, t.healthLow, '${_pair(low.sys, low.dia)} mmHg'),
            _line(gc, t.healthHigh, '${_pair(high.sys, high.dia)} mmHg'),
            if (pulses.isNotEmpty) _line(gc, t.bpAvgPulse, '${mean(pulses).round()} ${t.healthBpm}'),
            _line(gc, t.bpInNormal, t.bpShare(normal, shown.length)),
          ].indexed) ...[
            if (i > 0) Divider(height: 1, thickness: 1, color: gc.border.withValues(alpha: 0.6)),
            row,
          ],
        ]),
      ),
      const SizedBox(height: 8),
      Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: Text(t.bpGuide, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary, height: 1.35)),
      ),
    ]);
  }

  Widget _line(GymColors gc, String label, String value, {String? tag, Color? tagColor}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(children: [
          Expanded(
            child: Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(ltr(value), maxLines: 1, style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)),
            if (tag != null) Text(tag, style: AppTheme.f(11.5, weight: FontWeight.w700, color: tagColor ?? gc.textTertiary)),
          ]),
        ]),
      );

  Widget _row(GymColors gc, BpReading r,
      {required bool first, required bool last, required bool on, required VoidCallback onTap}) {
    const radius = Radius.circular(22);
    final sub = [
      if (r.pulse != null) '${r.pulse} ${t.healthBpm}',
      if (r.synced) health('Health Connect'),
    ].join(' · ');
    return Pressable(
      scale: 0.99,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
        decoration: BoxDecoration(
          color: on ? gc.bgRaised2 : gc.bgRaised,
          borderRadius: BorderRadius.vertical(top: first ? radius : Radius.zero, bottom: last ? radius : Radius.zero),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            border: first ? null : Border(top: BorderSide(color: gc.border.withValues(alpha: 0.6))),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.synced ? _day(r.at) : _day(r.at, time: true),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                if (sub.isNotEmpty || r.note.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text([if (sub.isNotEmpty) sub, if (r.note.isNotEmpty) r.note].join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary, height: 1.3)),
                ],
              ]),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(ltr(_pair(r.sys, r.dia)), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
              Text(bpLevelName(r.level),
                  style: AppTheme.f(11.5, weight: FontWeight.w700, color: bpLevelColor(gc, r.level))),
            ]),
            if (r.own != null)
              Semantics(
                button: true,
                label: t.delete,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _delete(r),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Icon(PhosphorIconsRegular.trash, size: 16, color: gc.textTertiary),
                  ),
                ),
              )
            else
              const SizedBox(width: 36),
          ]),
        ),
      ),
    );
  }
}

class _PressureChart extends StatelessWidget {
  const _PressureChart({required this.readings, required this.touch, required this.onTouch});

  final List<BpReading> readings;
  final int? touch;
  final ValueChanged<int?> onTouch;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final scaler = MediaQuery.textScalerOf(context);
    return LayoutBuilder(builder: (context, box) {
      final width = box.maxWidth;
      final first = readings.first.at, last = readings.last.at;
      final span = last.difference(first).inMinutes.toDouble();
      const side = 28.0;
      double xOf(DateTime d) => span <= 0 ? width / 2 : side + (width - side * 2 - 40) * d.difference(first).inMinutes / span;
      final xs = [for (final r in readings) xOf(r.at)];
      final long = last.difference(first).inDays > 300;
      String day(DateTime d) => long ? t.shortMonthYear(d) : t.shortDate(d);
      int nearest(double x) {
        var best = 0;
        var gap = double.infinity;
        for (var i = 0; i < xs.length; i++) {
          final g = (xs[i] - x).abs();
          if (g < gap) {
            gap = g;
            best = i;
          }
        }
        return best;
      }

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (d) => onTouch(nearest(d.localPosition.dx)),
        onHorizontalDragStart: (d) => onTouch(nearest(d.localPosition.dx)),
        onHorizontalDragUpdate: (d) => onTouch(nearest(d.localPosition.dx)),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 820),
          curve: Curves.easeOutCubic,
          builder: (_, reveal, _) => TweenAnimationBuilder<double>(
            key: ValueKey(touch),
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutBack,
            builder: (_, pick, _) => CustomPaint(
            size: Size.infinite,
            painter: _PressurePainter(
              pick: pick,
              xs: xs,
              sys: [for (final r in readings) r.sys.toDouble()],
              dia: [for (final r in readings) r.dia.toDouble()],
              reveal: reveal,
              ink: gc.text,
              accent: gc.accent,
              bg: gc.bg,
              grid: gc.border,
              label: AppTheme.f(10.5, weight: FontWeight.w600, color: gc.textTertiary),
              scaler: scaler,
              touch: touch,
              dates: [day(first), day(last)],
              legend: (t.bpHigh, t.bpLow),
            ),
          ),
          ),
        ),
      );
    });
  }
}

class _PressurePainter extends CustomPainter {
  _PressurePainter({
    required this.xs,
    required this.sys,
    required this.dia,
    required this.reveal,
    required this.ink,
    required this.accent,
    required this.bg,
    required this.grid,
    required this.label,
    required this.scaler,
    required this.touch,
    required this.dates,
    required this.legend,
    required this.pick,
  });

  final double pick;

  final List<String> dates;
  final (String, String) legend;
  final List<double> xs;
  final List<double> sys;
  final List<double> dia;
  final double reveal;
  final Color ink;
  final Color accent;
  final Color bg;
  final Color grid;
  final TextStyle label;
  final TextScaler scaler;
  final int? touch;

  TextPainter _text(String s, [TextStyle? style]) =>
      TextPainter(text: TextSpan(text: s, style: style ?? label), textDirection: TextDirection.ltr, textScaler: scaler)
        ..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final n = xs.length;
    final lo = (math.min(dia.reduce(math.min), 70.0) / 10).floor() * 10 - 6.0;
    final hi = (math.max(sys.reduce(math.max), 130.0) / 10).ceil() * 10 + 6.0;
    final labelH = _text('0').height;
    final top = 14.0, bottom = size.height - labelH - 22;
    double yOf(double v) => bottom - (v - lo) / (hi - lo) * (bottom - top);
    final full = Offset.zero & size;

    canvas.saveLayer(full, Paint());
    final faint = Paint()
      ..color = grid.withValues(alpha: 0.35)
      ..strokeWidth = 1;
    for (var v = (lo / 20).ceil() * 20.0; v <= hi; v += 20) {
      if (v == 80 || v == 120) continue;
      canvas.drawLine(Offset(0, yOf(v)), Offset(size.width, yOf(v)), faint);
    }
    canvas.drawRect(
      full,
      Paint()
        ..blendMode = BlendMode.dstIn
        ..shader = const LinearGradient(
          colors: [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
          stops: [0.0, 0.12, 0.88, 1.0],
        ).createShader(full),
    );
    canvas.restore();

    for (final ref in const [120.0, 80.0]) {
      final y = yOf(ref);
      final dash = Paint()
        ..color = ink.withValues(alpha: 0.22)
        ..strokeWidth = 1
        ..strokeCap = StrokeCap.round;
      final end = 8 + (size.width - 54) * Curves.easeOutCubic.transform((reveal * 1.6).clamp(0.0, 1.0));
      for (var x = 8.0; x < end; x += 8) {
        canvas.drawLine(Offset(x, y), Offset(math.min(x + 3, end), y), dash);
      }
      final tp = _text('${ref.round()}', label.copyWith(color: label.color?.withValues(alpha: (label.color?.a ?? 1) * reveal.clamp(0.0, 1.0))));
      tp.paint(canvas, Offset(size.width - tp.width - 12, y - tp.height / 2));
    }

    final up = [for (var i = 0; i < n; i++) Offset(xs[i], yOf(sys[i]))];
    final down = [for (var i = 0; i < n; i++) Offset(xs[i], yOf(dia[i]))];
    final crowded = n > 45;
    if (n > 1) {
      canvas.save();
      canvas.clipRect(Rect.fromLTRB(0, 0, xs.first + (xs.last - xs.first) * reveal + 1, size.height));
      final upper = smoothPath(up);
      final lower = smoothPath(down.reversed.toList());
      final band = Path.from(upper)
        ..extendWithPath(lower, Offset.zero)
        ..close();
      final bandBox = Rect.fromLTRB(0, yOf(sys.reduce(math.max)), size.width, yOf(dia.reduce(math.min)));
      canvas.drawPath(
        band,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ink.withValues(alpha: 0.075), ink.withValues(alpha: 0.015)],
          ).createShader(bandBox),
      );
      final line = Paint()
        ..color = ink.withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3;
      canvas.drawPath(upper, line);
      canvas.drawPath(smoothPath(down), line);
      canvas.restore();
    }

    final r = crowded ? 2.6 : 4.2;
    final stem = crowded ? 1.2 : 1.8;
    for (var i = 0; i < n; i++) {
      final on = touch == i;
      final dim = touch != null && !on;
      final raw = ((reveal - i / math.max(n, 1) * 0.5) / 0.5).clamp(0.0, 1.0);
      final appear = Curves.easeOutBack.transform(raw);
      if (raw <= 0) continue;
      final fade = pick.clamp(0.0, 1.0);
      final color = on
          ? Color.lerp(ink, accent, fade)!
          : ink.withValues(alpha: dim ? 0.92 - 0.62 * fade : 0.92);
      final mid = (up[i].dy + down[i].dy) / 2;
      final a = Offset(xs[i], mid + (up[i].dy - mid) * appear);
      final b = Offset(xs[i], mid + (down[i].dy - mid) * appear);
      canvas.drawLine(
        a,
        b,
        Paint()
          ..color = color.withValues(alpha: color.a * (on ? 0.7 : 0.45))
          ..strokeWidth = on ? stem + 0.8 : stem
          ..strokeCap = StrokeCap.round,
      );
      if (on) {
        final halo = Paint()..color = accent.withValues(alpha: 0.18 * fade);
        canvas.drawCircle(a, (r + 6) * pick, halo);
        canvas.drawCircle(b, (r + 6) * pick, halo);
      }
      canvas.drawCircle(a, r * appear, Paint()..color = color);
      canvas.drawCircle(b, r * appear, Paint()..color = bg);
      canvas.drawCircle(
        b,
        (r - 0.8) * appear,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = crowded ? 1.3 : 1.8,
      );
    }

    final dim = label.copyWith(color: label.color?.withValues(alpha: 0.8));
    final y = size.height - labelH - 2;
    final a = _text(dates[0], dim), b = _text(dates[1], dim);
    a.paint(canvas, Offset(14, y));
    if (dates[1] != dates[0]) b.paint(canvas, Offset(size.width - b.width - 14, y));
    final hiText = _text(legend.$1, dim), loText = _text(legend.$2, dim);
    final dot = 3.6;
    final legendW = dot * 2 + 6 + hiText.width + 14 + dot * 2 + 6 + loText.width;
    var x = (size.width - legendW) / 2;
    final cy = y + labelH / 2;
    canvas.drawCircle(Offset(x + dot, cy), dot, Paint()..color = ink.withValues(alpha: 0.8));
    x += dot * 2 + 6;
    hiText.paint(canvas, Offset(x, y));
    x += hiText.width + 14;
    canvas.drawCircle(
      Offset(x + dot, cy),
      dot - 0.6,
      Paint()
        ..color = ink.withValues(alpha: 0.8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    x += dot * 2 + 6;
    loText.paint(canvas, Offset(x, y));

    final t = touch;
    if (t == null || t >= n) return;
    final guide = Paint()
      ..color = accent.withValues(alpha: 0.35 * pick.clamp(0.0, 1.0))
      ..strokeWidth = 1;
    final reach = pick.clamp(0.0, 1.0);
    final topEnd = up[t].dy - r - 8, botStart = down[t].dy + r + 8;
    canvas.drawLine(Offset(xs[t], topEnd - topEnd * reach), Offset(xs[t], topEnd), guide);
    canvas.drawLine(Offset(xs[t], botStart), Offset(xs[t], botStart + (bottom + 6 - botStart) * reach), guide);
  }

  @override
  bool shouldRepaint(_PressurePainter o) =>
      o.touch != touch || o.reveal != reveal || o.pick != pick || o.sys != sys || o.dia != dia || o.xs != xs || o.ink != ink || o.bg != bg;
}
