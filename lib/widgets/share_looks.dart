import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/route_track.dart';
import '../models/workout.dart';
import '../catalog/body_svg.dart';
import '../state/fit_state.dart';
import 'body_map.dart';
import 'route_view.dart';
import 'svg_icon.dart';
import 'ui_kit.dart';

const kShareClassic = 6;
const kShareMotionSeconds = 3.6;
const kShareVideoSeconds = 5.0;

enum _Look { line, grid, relief, splits, serif, giant, day, report, profile, trail, best, list, week, sets, body }

const _routeLooks = [_Look.line, _Look.grid, _Look.relief, _Look.splits, _Look.serif, _Look.giant, _Look.day, _Look.report, _Look.profile, _Look.trail];
const _liftLooks = [_Look.grid, _Look.best, _Look.list, _Look.week, _Look.serif, _Look.giant, _Look.day, _Look.report, _Look.sets, _Look.body];
bool shareLookTakesMotion(LoggedSession s, int look) =>
    shareHasRoute(s) && look >= kShareClassic && const {_Look.giant, _Look.day}.contains(_lookOf(s, look));

const _moving = {_Look.giant, _Look.day, _Look.report, _Look.profile, _Look.trail, _Look.sets, _Look.body};

int shareLookCount(LoggedSession s) => kShareClassic + (shareHasRoute(s) ? _routeLooks : _liftLooks).length;

_Look _lookOf(LoggedSession s, int look) {
  final list = shareHasRoute(s) ? _routeLooks : _liftLooks;
  return list[(look - kShareClassic).clamp(0, list.length - 1)];
}

bool shareHasRoute(LoggedSession s) => fit.routesOn && s.route != null;

bool shareLookMoves(LoggedSession s, int look) => look >= kShareClassic && _moving.contains(_lookOf(s, look));

enum RouteMotion { draw, comet, rise }

double shareStep(double t, double from, double to, [Curve curve = Curves.easeOutCubic]) {
  if (t <= from) return 0;
  if (t >= to) return 1;
  return curve.transform((t - from) / (to - from));
}

class ShareFacts {
  ShareFacts._(this.session, this.prs, this.stats, this.shape);

  final LoggedSession session;
  final int prs;
  final RouteStats? stats;
  final RouteShape? shape;

  static final _cache = Expando<ShareFacts>();

  static ShareFacts of(LoggedSession s, int prs) {
    final hit = _cache[s];
    if (hit != null && hit.prs == prs && (hit.stats != null) == shareHasRoute(s)) return hit;
    final route = shareHasRoute(s);
    return _cache[s] = ShareFacts._(s, prs, route ? RouteStats.of(s) : null, route ? RouteShape.of(s.route!) : null);
  }

  DateTime get start => session.day;
  String get weekday => t.weekday(start.weekday);
  String get clock => t.clockTime(start);

  String get title {
    final e = stats?.exercise;
    if (e != null) return t.catalogName(e.id, e.name);
    return fit.sessionHeading(session);
  }

  String get duration => routeClock(session.durationSec);
  String get volume => fit.volumeLabel(session.volume);
  double get volumeValue => session.volume;
  int get sets => session.setCount;

  late final List<int> splits = stats == null ? const [] : session.route!.splitsFor(stats!.miles);

  late final List<double> splitMarks = () {
    final shape = this.shape;
    if (shape == null || splits.isEmpty) return const <double>[];
    final unit = stats!.miles ? 1000 * kKmPerMile : 1000.0;
    final total = shape.lengths.last;
    if (total <= 0) return const <double>[];
    final scale = stats!.km * 1000 / total;
    return [for (var k = 1; k <= splits.length; k++) (k * unit / scale / total).clamp(0.0, 1.0)];
  }();

  String splitClock(int sec) => '${sec ~/ 60}:${(sec % 60).toString().padLeft(2, '0')}';

  late final List<double>? elevation = () {
    final shape = this.shape;
    if (shape == null || !shape.hasClimb) return null;
    return _resample(shape.lengths, shape.ele!, 90);
  }();

  late final List<double>? speed = () {
    final track = session.route;
    final shape = this.shape;
    if (track == null || shape == null || !track.hasTime || shape.lengths.last <= 0) return null;
    final times = [for (final p in track.points) p.t!.toDouble()];
    final timeAt = _resample(shape.lengths, times, 61);
    final step = shape.lengths.last / 60;
    final raw = <double>[];
    for (var i = 1; i < timeAt.length; i++) {
      final dt = timeAt[i] - timeAt[i - 1];
      raw.add(dt <= 0 ? 0 : step / dt);
    }
    final sorted = [...raw]..sort();
    final cap = sorted[(sorted.length * 0.95).floor().clamp(0, sorted.length - 1)];
    final floor = sorted[(sorted.length * 0.05).floor()];
    final clamped = [for (final v in raw) v.clamp(floor, cap)];
    return [
      for (var i = 0; i < clamped.length; i++)
        [for (var k = math.max(0, i - 2); k <= math.min(clamped.length - 1, i + 2); k++) clamped[k]]
                .reduce((a, b) => a + b) /
            (math.min(clamped.length - 1, i + 2) - math.max(0, i - 2) + 1),
    ];
  }();

  List<LoggedExercise> get lifts => [for (final e in session.exercises) if (e.sets.isNotEmpty) e];

  int get number {
    final i = fit.sessions.indexOf(session);
    return i < 0 ? fit.sessions.length : i + 1;
  }

  late final Map<String, double> muscles = () {
    final out = <String, double>{};
    for (final e in session.exercises) {
      final ex = fit.exerciseById(e.id);
      if (ex == null || !fit.countsForMuscles(e.id)) continue;
      final n = e.workingSets.length.toDouble();
      if (n <= 0) continue;
      out[ex.primary] = (out[ex.primary] ?? 0) + n;
      for (final m in ex.secondary) {
        out[m] = (out[m] ?? 0) + n / 2;
      }
    }
    return out;
  }();

  String best(LoggedExercise e) {
    final sets = e.workingSets.isEmpty ? e.sets : e.workingSets;
    if (sets.isEmpty) return '';
    final top = sets.reduce((a, b) => a.weight * (a.reps + 1) >= b.weight * (b.reps + 1) ? a : b);
    if (top.weight > 0 && top.reps > 0 && (top.km ?? 0) <= 0) return ltr('${fit.weightLabel(top.weight)} × ${top.reps}');
    return fit.loggedSetLabel(top);
  }

  static List<double> _resample(List<double> at, List<double> values, int n) {
    final total = at.last;
    final out = <double>[];
    var j = 0;
    for (var i = 0; i < n; i++) {
      final x = total * i / (n - 1);
      while (j < at.length - 2 && at[j + 1] < x) {
        j++;
      }
      final span = at[j + 1] - at[j];
      final f = span <= 0 ? 0.0 : ((x - at[j]) / span).clamp(0.0, 1.0);
      out.add(values[j] + (values[j + 1] - values[j]) * f);
    }
    return out;
  }
}

class ShareLook extends StatelessWidget {
  const ShareLook({
    super.key,
    required this.facts,
    required this.look,
    required this.color,
    required this.line,
    required this.showDate,
    this.at = 1,
    this.motion = RouteMotion.draw,
  });

  final ShareFacts facts;
  final int look;
  final Color color;
  final Color line;
  final bool showDate;
  final double at;
  final RouteMotion motion;

  static double widthOf(LoggedSession s, int look) => switch (_lookOf(s, look)) {
        _Look.line => 260,
        _Look.grid => 320,
        _Look.relief => 300,
        _Look.splits => 280,
        _Look.serif => 300,
        _Look.giant => 330,
        _Look.day => 300,
        _Look.report => 320,
        _Look.profile => 300,
        _Look.trail => 300,
        _Look.best => 310,
        _Look.list => 290,
        _Look.week => 290,
        _Look.sets => 300,
        _Look.body => 300,
      };

  bool get _light => color.computeLuminance() > 0.5;

  List<Shadow> get _shadow =>
      _light ? const [Shadow(color: Color(0x59000000), blurRadius: 12, offset: Offset(0, 1))] : const [];

  TextStyle _base(double size, {double alpha = 1, double height = 1.05, double spacing = 0}) => TextStyle(
        fontSize: size,
        height: height,
        letterSpacing: spacing,
        color: color.withValues(alpha: alpha * color.a),
        shadows: _shadow,
        fontFeatures: const [ui.FontFeature.tabularFigures()],
      );

  TextStyle _anton(double size, {double alpha = 1}) =>
      _base(size, alpha: alpha, height: 0.98).copyWith(fontFamily: 'Anton', letterSpacing: size * -0.01);

  TextStyle _wide(double size, {double weight = 800, double alpha = 1, double spacing = 0}) => _base(size, alpha: alpha, height: 1, spacing: spacing)
      .copyWith(fontFamily: 'Archivo', fontVariations: [const ui.FontVariation('wdth', 125), ui.FontVariation('wght', weight)]);

  TextStyle _mono(double size, {bool bold = false, double alpha = 1, double height = 1.25}) => _base(size, alpha: alpha, height: height)
      .copyWith(fontFamily: 'SpaceMono', fontWeight: bold ? FontWeight.w700 : FontWeight.w400);

  TextStyle _serif(double size, {bool italic = false, double alpha = 1, double height = 1.1}) => _base(size, alpha: alpha, height: height)
      .copyWith(fontFamily: 'InstrumentSerif', fontStyle: italic ? FontStyle.italic : FontStyle.normal);

  Widget _rise(double p, Widget child, {double lift = 0.55}) {
    if (p >= 1) return child;
    return ClipRect(
      child: Align(
        alignment: Alignment.topLeft,
        child: FractionalTranslation(
          translation: Offset(0, (1 - p) * lift),
          child: Opacity(opacity: p.clamp(0.0, 1.0), child: child),
        ),
      ),
    );
  }

  Widget _fade(double p, Widget child) => p >= 1
      ? child
      : Opacity(
          opacity: p.clamp(0.0, 1.0),
          child: Transform.translate(offset: Offset(0, (1 - p) * 8), child: child),
        );

  Widget _fit(String text, TextStyle style, {Alignment align = Alignment.centerLeft}) => SizedBox(
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: align,
          child: Ltr(child: Text(text, maxLines: 1, softWrap: false, style: style)),
        ),
      );

  Widget _stretch(String text, TextStyle style) => SizedBox(
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.fitWidth,
          alignment: Alignment.centerLeft,
          child: Ltr(child: Text(text, maxLines: 1, softWrap: false, style: style)),
        ),
      );

  String _count(double value, int decimals, double p) {
    final v = value * p;
    return decimalText(v.toStringAsFixed(decimals));
  }

  String get _dateLine => '${facts.weekday} · ${facts.clock}';

  double _drawAt(double a, double b) =>
      motion == RouteMotion.draw ? shareStep(at, a, b, Curves.linear) : shareStep(at, math.min(a, 0.05), math.max(b, 0.9), Curves.linear);

  @override
  Widget build(BuildContext context) {
    final route = facts.stats != null;
    return SizedBox(
      width: widthOf(facts.session, look),
      child: switch (_lookOf(facts.session, look)) {
        _Look.line => _routeLine(),
        _Look.grid => route ? _routeGrid() : _liftGrid(),
        _Look.relief => _routeRelief(),
        _Look.splits => _routeSplits(),
        _Look.serif => _serifCard(),
        _Look.giant => route ? _routeGiant() : _liftGiant(),
        _Look.day => route ? _routeDay() : _liftDay(),
        _Look.report => route ? _routeReport() : _liftReport(),
        _Look.profile => _routeProfile(),
        _Look.trail => _routeTrail(),
        _Look.best => _liftBest(),
        _Look.list => _liftList(),
        _Look.week => _liftWeek(),
        _Look.sets => _liftSets(),
        _Look.body => _liftBody(),
      },
    );
  }

  Color get _ink => color.computeLuminance() > 0.5 ? const Color(0xFF141414) : Colors.white;

  Widget _routeTrail() {
    final s = facts.stats!;
    final shape = facts.shape!;
    final box = shape.box;
    final h = (300 * box.height / box.width).clamp(170.0, 320.0);
    final run = shareStep(at, 0.02, 0.8, Curves.linear);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        height: h,
        child: CustomPaint(
          painter: _TrailPainter(
            shape: shape,
            color: line,
            pill: color,
            ink: _ink,
            progress: run,
            label: (f) => ltr('${decimalText((s.shown * f).toStringAsFixed(2))} ${s.unit}'),
            style: _wide(11, weight: 820),
          ),
        ),
      ),
      const SizedBox(height: 12),
      _fade(
        shareStep(at, 0.78, 0.95),
        Ltr(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (s.sec > 0) ...[
              Text(s.time, style: _wide(15, weight: 800)),
              Text('   ·   ', style: _wide(15, weight: 500, alpha: 0.6)),
              Text(s.pace.toUpperCase().replaceAll(' ', ''), style: _wide(15, weight: 800)),
            ] else
              Text(ltr('${s.distance} ${s.unit}'), style: _wide(15, weight: 800)),
          ]),
        ),
      ),
      if (showDate) ...[
        const SizedBox(height: 6),
        _fade(shareStep(at, 0.82, 1), Text(_dateLine.toUpperCase(), textAlign: TextAlign.center, style: _wide(8.5, weight: 600, alpha: 0.75, spacing: 1.2))),
      ],
    ]);
  }

  ({LoggedExercise e, LoggedSet s})? get _topSet {
    ({LoggedExercise e, LoggedSet s})? best;
    for (final e in facts.lifts) {
      for (final x in e.workingSets.isEmpty ? e.sets : e.workingSets) {
        if (x.weight <= 0 || (x.km ?? 0) > 0) continue;
        if (best == null || x.weight > best.s.weight) best = (e: e, s: x);
      }
    }
    return best;
  }

  Widget _liftSets() {
    final lifts = facts.lifts.take(5).toList();
    double load(LoggedSet x) => x.weight > 0 ? x.weight * math.max(x.reps, 1) : (x.reps > 0 ? x.reps.toDouble() : (x.sec ?? 0) / 10);
    final count = shareStep(at, 0.12, 0.9, Curves.easeOutCubic);
    final head = shareStep(at, 0, 0.22);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _rise(head, _fit(facts.title.toUpperCase(), _wide(22, weight: 840, spacing: -0.3))),
      if (showDate) ...[
        const SizedBox(height: 3),
        _fade(shareStep(at, 0.04, 0.24), Text(_dateLine, style: _mono(10, alpha: 0.75))),
      ],
      const SizedBox(height: 16),
      for (final (k, e) in lifts.indexed) ...[
        if (k > 0) const SizedBox(height: 12),
        () {
          final start = 0.1 + k * 0.13;
          final loads = [for (final x in e.sets) load(x)];
          final top = loads.isEmpty ? 1.0 : math.max(loads.reduce(math.max), 1e-6);
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
            _fade(
              shareStep(at, start, start + 0.16),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Expanded(
                  child: Text(t.catalogName(e.id, e.name).toUpperCase(),
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(10.5, weight: 780, spacing: 0.3)),
                ),
                const SizedBox(width: 10),
                Ltr(child: Text(facts.best(e), style: _mono(10.5, bold: true, alpha: 0.85))),
              ]),
            ),
            const SizedBox(height: 6),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              for (final (i, x) in e.sets.take(14).indexed) ...[
                if (i > 0) const SizedBox(width: 7),
                () {
                  final grow = shareStep(at, start + 0.06 + i * 0.03, start + 0.36 + i * 0.03, Curves.easeOutCubic);
                  return Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(
                      width: 9,
                      height: 34 * (0.2 + 0.8 * loads[i] / top) * grow,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: color.a * (x.kind == SetKind.warmup ? 0.3 : 0.92)),
                        borderRadius: BorderRadius.circular(4.5),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Opacity(
                      opacity: grow,
                      child: SizedBox(
                        width: 18,
                        child: Text(x.reps > 0 ? '${x.reps}' : '·',
                            textAlign: TextAlign.center, maxLines: 1, style: _mono(8.5, alpha: 0.7, height: 1)),
                      ),
                    ),
                  ]);
                }(),
              ],
            ]),
          ]);
        }(),
      ],
      const SizedBox(height: 16),
      Ltr(
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('${(facts.sets * count).round()}', style: _anton(34)),
          const SizedBox(width: 6),
          Padding(padding: const EdgeInsets.only(bottom: 4), child: Text(t.setsCaps, style: _wide(11, weight: 760, alpha: 0.8))),
          const Spacer(),
          _fade(shareStep(at, 0.7, 0.92), Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(facts.volume.toUpperCase(), style: _wide(13, weight: 820)),
          )),
        ]),
      ),
    ]);
  }

  Widget _sup(String value, String unit, TextStyle style, {double ratio = 0.42}) => Ltr(
        child: Text.rich(
          TextSpan(children: [
            TextSpan(text: value),
            if (unit.isNotEmpty)
              WidgetSpan(
                alignment: PlaceholderAlignment.top,
                child: Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Text(unit, style: style.copyWith(fontSize: (style.fontSize ?? 20) * ratio, height: 1)),
                ),
              ),
          ]),
          maxLines: 1,
          style: style,
        ),
      );

  TextStyle _plain(double size, {double weight = 500, double alpha = 1}) => _base(size, alpha: alpha, height: 1)
      .copyWith(fontFamily: 'Archivo', fontVariations: [const ui.FontVariation('wdth', 100), ui.FontVariation('wght', weight)]);

  Widget _cells(List<(String, String, String)> items, {int columns = 2, double size = 26}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var row = 0; row < items.length; row += columns) ...[
            if (row > 0) const SizedBox(height: 16),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (var i = row; i < row + columns; i++)
                Expanded(
                  child: i >= items.length
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsetsDirectional.only(end: 12),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                          Text(items[i].$1.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: _plain(9.5, weight: 560, alpha: 0.9)),
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: _sup(items[i].$2, items[i].$3, _plain(size, weight: 430)),
                          ),
                        ]),
                        ),
                ),
            ]),
          ],
        ],
      );

  (String, String) _split(String text) {
    final i = text.lastIndexOf(' ');
    return i < 0 ? (text, '') : (text.substring(0, i), text.substring(i + 1));
  }

  Widget _routeLine() {
    final s = facts.stats!;
    final shape = facts.shape!;
    final box = shape.box;
    final h = (260 * box.height / box.width).clamp(180.0, 340.0);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        height: h,
        child: CustomPaint(painter: _FlagRoutePainter(shape: shape, color: color)),
      ),
      const SizedBox(height: 16),
      Ltr(
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Text('${s.distance}\n${s.unit.toUpperCase()}', style: _plain(9, weight: 640, alpha: 0.95).copyWith(height: 1.25)),
          ),
          Expanded(
            child: Text('${s.time}\n${t.timeCaps}', style: _plain(9, weight: 640, alpha: 0.95).copyWith(height: 1.25)),
          ),
          Expanded(
            child: Text(
              showDate ? '${facts.clock}\n${facts.weekday.toUpperCase()}' : '${s.pace.split(' ').first}\n${s.paceLabel.toUpperCase()}',
              style: _plain(9, weight: 640, alpha: 0.95).copyWith(height: 1.25),
            ),
          ),
        ]),
      ),
    ]);
  }

  Widget _routeGrid() {
    final s = facts.stats!;
    final d = _split('${s.distance} ${s.unit}');
    final p = _split(s.pace.replaceAll(' ', ' '));
    final items = <(String, String, String)>[
      (t.routeDistanceCaps, d.$1, d.$2.toUpperCase()),
      if (s.climb > 0) (t.routeClimb, '+${s.climb}', 'M'),
      if (s.hrAvg != null) (t.routeHeart, '${s.hrAvg}', t.routeBpm.toUpperCase()),
      (t.timeCaps, s.time, ''),
      (s.paceLabel, p.$1, p.$2.toUpperCase()),
      if (s.energy != null) (t.routeEnergy, s.energy!.split(' ').first, s.energy!.split(' ').skip(1).join(' ').toUpperCase()),
    ];
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: _cells(items.take(6).toList())),
      const SizedBox(width: 14),
      SizedBox(
        width: 96,
        height: 110,
        child: CustomPaint(painter: ShareRoutePainter(shape: facts.shape!, color: color, progress: 1, width: 1.8, outline: true)),
      ),
    ]);
  }

  Widget _routeRelief() {
    final s = facts.stats!;
    final shape = facts.shape!;
    final ele = shape.ele;
    final hi = ele?.reduce(math.max).round();
    final lo = ele?.reduce(math.min).round();
    final h = routeStickerHeight(shape, 1, 300, 260);
    final d = _split('${s.distance} ${s.unit}');
    final p = _split(s.pace.replaceAll(' ', ' '));
    TextStyle big() => _mono(26, height: 1).copyWith(letterSpacing: -0.5);
    Widget cell(String label, String value, String unit) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: _sup(value, unit, big(), ratio: 0.4)),
            const SizedBox(height: 3),
            Text(label.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(8, weight: 700, alpha: 0.9, spacing: 0.6)),
          ]),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        height: h,
        child: CustomPaint(painter: routeStickerPainter(shape, 1, color, stroke: 2, light: _light)),
      ),
      if (hi != null && lo != null && hi > lo) ...[
        const SizedBox(height: 6),
        Center(
          child: Ltr(
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(PhosphorIconsFill.caretUp, size: 11, color: color),
              const SizedBox(width: 3),
              Text('$hi m', style: _mono(9.5, bold: true, alpha: 0.85)),
              const SizedBox(width: 18),
              Icon(PhosphorIconsFill.caretDown, size: 11, color: color),
              const SizedBox(width: 3),
              Text('$lo m', style: _mono(9.5, bold: true, alpha: 0.85)),
            ]),
          ),
        ),
      ],
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: Text(facts.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(13, weight: 760))),
        if (showDate) Text('${t.shortDate(facts.start)}  ${facts.clock}', style: _mono(9.5, alpha: 0.75)),
      ]),
      const SizedBox(height: 14),
      Row(children: [cell(t.routeDistanceCaps, d.$1, d.$2.toUpperCase()), cell(s.paceLabel, p.$1, p.$2.toUpperCase())]),
      const SizedBox(height: 14),
      Row(children: [
        cell(t.timeCaps, s.time, ''),
        s.energy != null
            ? cell(t.routeEnergy, s.energy!.split(' ').first, '')
            : cell(t.routeClimb, '+${s.climb}', 'M'),
      ]),
    ]);
  }

  Widget _liftGrid() {
    final top = _topSet;
    final v = _split(facts.volume);
    final items = <(String, String, String)>[
      (t.volume, v.$1, v.$2.toUpperCase()),
      (t.setsCaps, '${facts.sets}', ''),
      (t.timeCaps, routeClock(facts.session.durationSec), ''),
      (t.exercises, '${facts.lifts.length}', ''),
      if (top != null) () {
        final w = _split(fit.weightLabel(top.s.weight));
        return (t.prBestSet, '${w.$1} ${w.$2} × ${top.s.reps}', '');
      }(),
      if (facts.prs > 0) ('PR', '${facts.prs}', ''),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _fit(facts.title.toUpperCase(), _wide(20, weight: 840, spacing: -0.3)),
      if (showDate) ...[const SizedBox(height: 2), Text(_dateLine.toUpperCase(), style: _wide(9.5, weight: 600, alpha: 0.75, spacing: 0.8))],
      const SizedBox(height: 14),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: _cells(items.take(6).toList())),
      const SizedBox(width: 12),
      SizedBox(
        width: 120 / kBodyAspect,
        height: 120,
        child: CustomPaint(painter: ShareBodyPainter(muscles: facts.muscles, color: color, progress: 1)),
      ),
      ]),
    ]);
  }

  Widget _liftBest() {
    final top = _topSet;
    if (top == null) return _liftGrid();
    final w = fit.weightLabel(top.s.weight).toUpperCase();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      Text(t.prBestSet.toUpperCase(), style: _wide(9.5, weight: 700, alpha: 0.8, spacing: 1.6)),
      const SizedBox(height: 4),
      _stretch(t.catalogName(top.e.id, top.e.name).toUpperCase(), _wide(30, weight: 840, spacing: -0.4)),
      const SizedBox(height: 2),
      _stretch('$w × ${top.s.reps}', _anton(96)),
      const SizedBox(height: 10),
      Ltr(
        child: Row(children: [
          Expanded(child: Text(facts.title.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(10, weight: 700, alpha: 0.85))),
          if (showDate) Text(_dateLine.toUpperCase(), style: _wide(9.5, weight: 600, alpha: 0.75, spacing: 0.8)),
        ]),
      ),
    ]);
  }

  Widget _liftList() {
    final lifts = facts.lifts.take(9).toList();
    final more = facts.lifts.length - lifts.length;
    String sets(LoggedExercise e) {
      final work = e.workingSets.isEmpty ? e.sets : e.workingSets;
      final reps = [for (final x in work) x.reps];
      if (reps.toSet().length == 1) return '${reps.length}×${reps.first}';
      return reps.length <= 4 ? reps.join('·') : '${reps.length}×';
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      Text(facts.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(13, bold: true)),
      if (showDate) Text(_dateLine, style: _mono(10, alpha: 0.7)),
      const SizedBox(height: 12),
      for (final e in lifts)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Ltr(
            child: Row(children: [
              Expanded(child: Text(t.catalogName(e.id, e.name), maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(10.5))),
              const SizedBox(width: 10),
              SizedBox(width: 58, child: Text(sets(e), maxLines: 1, style: _mono(10.5, alpha: 0.75))),
              SizedBox(width: 76, child: Text(facts.best(e), textAlign: TextAlign.right, style: _mono(10.5, bold: true))),
            ]),
          ),
        ),
      if (more > 0) Text('+$more', style: _mono(10, alpha: 0.6)),
      const SizedBox(height: 10),
      Ltr(
        child: Row(children: [
          Text('${facts.volume} · ${facts.sets} ${t.setsCaps.toLowerCase()}', style: _mono(10.5, bold: true)),
          const Spacer(),
          Text(routeClock(facts.session.durationSec), style: _mono(10.5, bold: true)),
        ]),
      ),
    ]);
  }

  Widget _liftWeek() {
    final start = fit.weekStartOf(facts.start);
    final trained = <int>{};
    for (final x in fit.sessions) {
      final d = DateTime(x.day.year, x.day.month, x.day.day).difference(start).inDays;
      if (d >= 0 && d < 7) trained.add(d);
    }
    final today = DateTime(facts.start.year, facts.start.month, facts.start.day).difference(start).inDays;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      Row(children: [
        Text(t.stickerWeek.toUpperCase(), style: _wide(9.5, weight: 700, alpha: 0.8, spacing: 1.4)),
        const Spacer(),
        Ltr(child: Text('${trained.length}/7', style: _wide(9.5, weight: 800))),
      ]),
      const SizedBox(height: 12),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        for (var i = 0; i < 7; i++)
          Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: trained.contains(i) ? color : Colors.transparent,
                border: Border.all(color: color.withValues(alpha: color.a * (i == today ? 1 : 0.4)), width: i == today ? 2 : 1.2),
              ),
            ),
            const SizedBox(height: 6),
            Text(t.weekdayInitial(start.add(Duration(days: i)).weekday).toUpperCase(),
                style: _wide(9, weight: i == today ? 800 : 600, alpha: i == today ? 1 : 0.7)),
          ]),
      ]),
      const SizedBox(height: 18),
      _stretch(facts.title.toUpperCase(), _wide(28, weight: 840, spacing: -0.4)),
      const SizedBox(height: 4),
      Ltr(
        child: Text(
          [facts.volume, '${facts.sets} ${t.setsCaps.toLowerCase()}', routeClock(facts.session.durationSec), if (showDate) facts.weekday].join('  ·  '),
          style: _mono(10, alpha: 0.85),
        ),
      ),
    ]);
  }

  Widget _liftBody() {
    final muscles = facts.muscles.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final top = muscles.isEmpty ? 1.0 : muscles.first.value;
    final shown = muscles.take(5).toList();
    const h = 170.0;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _rise(shareStep(at, 0, 0.3), _fit(facts.title.toUpperCase(), _wide(22, weight: 840, spacing: -0.3))),
      const SizedBox(height: 4),
      _fade(
        shareStep(at, 0.1, 0.35),
        Ltr(child: Text('${facts.volume}  ·  ${facts.sets} ${t.setsCaps.toLowerCase()}  ·  ${routeClock(facts.session.durationSec)}', style: _mono(10.5, alpha: 0.85))),
      ),
      const SizedBox(height: 12),
      Center(
        child: SizedBox(
          width: h / kBodyAspect,
          height: h,
          child: CustomPaint(painter: ShareBodyPainter(muscles: facts.muscles, color: color, progress: shareStep(at, 0.15, 0.8, Curves.linear))),
        ),
      ),
      const SizedBox(height: 14),
      Wrap(spacing: 18, runSpacing: 10, children: [
        for (final (k, m) in shown.indexed)
          SizedBox(
            width: 141,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              _fade(
                shareStep(at, 0.35 + k * 0.08, 0.6 + k * 0.08),
                Row(children: [
                  Expanded(child: Text(t.muscle(m.key), maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(10.5))),
                  Text(decimalText(fmt(m.value)), style: _mono(10.5, bold: true)),
                ]),
              ),
              const SizedBox(height: 3),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: (m.value / top) * shareStep(at, 0.4 + k * 0.08, 0.75 + k * 0.08, Curves.easeOutQuart),
                  child: Container(height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
                ),
              ),
            ]),
          ),
      ]),
    ]);
  }

  Widget _routeGiant() {
    final s = facts.stats!;
    final count = shareStep(at, 0.04, 0.7, Curves.easeOutCubic);
    final foot = shareStep(at, 0.62, 0.9);
    final decimals = s.shown >= 100 ? 0 : 1;
    final unit = s.unit.toUpperCase();
    final number = _count(s.shown, decimals, count);
    final finalNumber = decimalText(s.shown.toStringAsFixed(decimals));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      Stack(clipBehavior: Clip.none, children: [
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.fitWidth,
            alignment: Alignment.centerLeft,
            child: Ltr(
              child: Stack(children: [
                Opacity(opacity: 0, child: Text('$finalNumber $unit', maxLines: 1, softWrap: false, style: _anton(120))),
                Positioned.fill(
                  child: Row(children: [
                    Text(number, maxLines: 1, softWrap: false, style: _anton(120)),
                    const Spacer(),
                    Text(unit, maxLines: 1, softWrap: false, style: _anton(120)),
                  ]),
                ),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 330 * 0.18,
          right: 330 * 0.08,
          top: -8,
          bottom: -8,
          child: CustomPaint(
            painter: ShareRoutePainter(shape: facts.shape!, color: line, progress: _drawAt(0.08, 0.88), width: 2.6, motion: motion),
          ),
        ),
      ]),
      const SizedBox(height: 8),
      _fade(
        foot,
        Ltr(
          child: Row(children: [
            if (s.sec > 0) Text(s.pace.toUpperCase().replaceAll(' ', ''), style: _anton(22)),
            const Spacer(),
            if (s.sec > 0) Text(_hm(s.sec), style: _anton(22)),
          ]),
        ),
      ),
      if (showDate) ...[
        const SizedBox(height: 10),
        _fade(foot, Text(_dateLine.toUpperCase(), style: _wide(9.5, weight: 600, alpha: 0.8, spacing: 1.2))),
      ],
    ]);
  }

  Widget _routeDay() {
    final s = facts.stats!;
    final lines = [
      facts.weekday.toUpperCase(),
      '${s.distance} ${s.unit.toUpperCase()}',
      if (s.sec > 0) s.pace.toUpperCase(),
    ];
    final small = [
      if (s.sec > 0) _hm(s.sec),
      if (s.climb > 0) '${s.climb} M',
      if (s.hrAvg != null) '${s.hrAvg} ${t.routeBpm.toUpperCase()}',
    ];
    return Stack(clipBehavior: Clip.none, children: [
      Positioned(
        left: -300 * 0.1,
        top: -300 * 0.32,
        width: 300 * 0.62,
        height: 300 * 1.05,
        child: CustomPaint(
          painter: ShareRoutePainter(shape: facts.shape!, color: line, progress: _drawAt(0.0, 0.82), width: 2.4, motion: motion),
        ),
      ),
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        for (final (k, text) in lines.indexed) ...[
          if (k > 0) const SizedBox(height: 2),
          _rise(shareStep(at, 0.08 + k * 0.12, 0.42 + k * 0.12), _stretch(text, _wide(40, weight: 820, spacing: -0.5))),
        ],
        const SizedBox(height: 8),
        _fade(
          shareStep(at, 0.55, 0.8),
          Ltr(
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              for (final x in small) Text(x, style: _wide(11.5, weight: 760)),
            ]),
          ),
        ),
      ]),
    ]);
  }

  Widget _routeReport() {
    final s = facts.stats!;
    final draw = shareStep(at, 0.0, 0.62, Curves.easeInOutCubic);
    final head = shareStep(at, 0.3, 0.55);
    final cells = [
      (t.routeDistanceCaps.toLowerCase(), '${s.distance} ${s.unit}'),
      (t.timeCaps.toLowerCase(), s.time),
      (s.paceLabel.toLowerCase(), s.pace.replaceAll(' ', '')),
      if (s.climb > 0) (t.routeClimb.toLowerCase(), '${s.climb} m'),
    ];
    final charts = [
      if (facts.speed != null) (s.paceLabel.toLowerCase(), '${t.recapAvgLabel.toLowerCase()} ${s.pace.replaceAll(' ', '')}', facts.speed!),
      if (facts.elevation != null) (t.routeClimb.toLowerCase(), '+${s.climb} m', facts.elevation!),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        height: 320 * 0.78,
        child: CustomPaint(
          painter: _SplitRoutePainter(
            shape: facts.shape!,
            marks: facts.splitMarks,
            labels: [
              for (final (k, sec) in facts.splits.indexed) ('${s.unit} ${k + 1}', facts.splitClock(sec)),
            ],
            color: line,
            text: _mono(8.5, alpha: 0.75),
            value: _mono(10.5),
            progress: draw,
          ),
        ),
      ),
      const SizedBox(height: 14),
      _fade(
        head,
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(child: Text(facts.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(13.5, bold: true))),
          if (showDate) Text('${facts.weekday}, ${facts.clock}', style: _mono(11, alpha: 0.75)),
        ]),
      ),
      const SizedBox(height: 7),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: shareStep(at, 0.32, 0.6),
          child: Container(height: 1, color: color.withValues(alpha: 0.35)),
        ),
      ),
      const SizedBox(height: 10),
      _fade(
        shareStep(at, 0.4, 0.62),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final c in cells)
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.$1, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(8.5, alpha: 0.7)),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Ltr(child: Text(c.$2, maxLines: 1, style: _mono(13, bold: true))),
                ),
              ]),
            ),
        ]),
      ),
      for (final (k, c) in charts.indexed) ...[
        const SizedBox(height: 14),
        _fade(
          shareStep(at, 0.5 + k * 0.1, 0.7 + k * 0.1),
          Row(children: [
            Expanded(child: Text(c.$1, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(11))),
            Ltr(child: Text(c.$2, style: _mono(11, alpha: 0.85))),
          ]),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 38,
          child: CustomPaint(
            painter: _AreaPainter(values: c.$3, color: color, progress: shareStep(at, 0.52 + k * 0.1, 0.92 + k * 0.04, Curves.easeInOutCubic)),
          ),
        ),
      ],
    ]);
  }

  Widget _routeSplits() {
    final s = facts.stats!;
    final splits = facts.splits.take(26).toList();
    final slow = splits.isEmpty ? 1 : splits.reduce(math.max);
    final quick = splits.isEmpty ? 0 : splits.reduce(math.min);
    final rest = s.shown - facts.splits.length;
    final restSec = s.sec - facts.splits.fold<int>(0, (a, b) => a + b);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _fade(
        shareStep(at, 0, 0.25),
        Row(children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CustomPaint(
              painter: ShareRoutePainter(
                  shape: facts.shape!, color: line, progress: shareStep(at, 0, 0.5, Curves.linear), width: 1.6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(facts.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(12.5, bold: true)),
              Ltr(child: Text('${s.distance} ${s.unit} · ${s.pace.replaceAll(' ', '')}', style: _mono(10.5, alpha: 0.8))),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      Row(children: [
        Text(t.routeSplits.toLowerCase(), style: _mono(9, alpha: 0.65)),
        const Spacer(),
        Text(s.paceLabel.toLowerCase(), style: _mono(9, alpha: 0.65)),
      ]),
      const SizedBox(height: 6),
      for (final (k, sec) in splits.indexed)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.2),
          child: Ltr(
            child: Row(children: [
              SizedBox(width: 44, child: Text('${s.unit} ${k + 1}', style: _mono(10, alpha: 0.85))),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: (slow == quick ? 0.8 : 0.35 + 0.65 * (slow - sec) / (slow - quick)) *
                        shareStep(at, 0.12 + k * 0.6 / math.max(splits.length, 1), 0.4 + k * 0.6 / math.max(splits.length, 1)),
                    child: Container(
                      height: 7,
                      decoration: BoxDecoration(
                        color: sec == quick ? color : color.withValues(alpha: 0.55 * color.a),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(width: 40, child: Text(facts.splitClock(sec), textAlign: TextAlign.right, style: _mono(10.5, bold: sec == quick))),
            ]),
          ),
        ),
      if (rest > 0.05 && restSec > 0) ...[
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.2),
          child: Ltr(
            child: Row(children: [
              SizedBox(width: 44, child: Text(decimalText(rest.toStringAsFixed(2)), style: _mono(10, alpha: 0.6))),
              const Spacer(),
              Text(s.paceOf(rest, restSec).split(' ').first, style: _mono(10.5, alpha: 0.6)),
            ]),
          ),
        ),
      ],
      if (showDate) ...[
        const SizedBox(height: 10),
        _fade(shareStep(at, 0.7, 0.9), Text(_dateLine, style: _mono(9.5, alpha: 0.7))),
      ],
    ]);
  }

  Widget _routeProfile() {
    final s = facts.stats!;
    final values = facts.elevation ?? facts.speed;
    final count = shareStep(at, 0.05, 0.6, Curves.easeOutQuart);
    final head = [
      (t.routeDistanceCaps, '${_count(s.shown, 2, count)} ${s.unit.toUpperCase()}'),
      if (facts.elevation != null) (t.routeClimb.toUpperCase(), '${(s.climb * count).round()} M') else (s.paceLabel.toUpperCase(), s.pace.toUpperCase()),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _fade(
        shareStep(at, 0, 0.3),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final (k, h) in head.indexed) ...[
            if (k > 0) const SizedBox(width: 18),
            Flexible(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(h.$1, maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(8, weight: 700, alpha: 0.75, spacing: 0.8)),
                const SizedBox(height: 3),
                FittedBox(fit: BoxFit.scaleDown, child: Ltr(child: Text(h.$2, maxLines: 1, style: _wide(22, weight: 860)))),
              ]),
            ),
          ],
        ]),
      ),
      const SizedBox(height: 10),
      if (values != null)
        SizedBox(
          height: 96,
          child: CustomPaint(
            painter: _AreaPainter(
              values: values,
              color: color,
              progress: shareStep(at, 0.15, 0.85, Curves.easeInOutCubic),
              stroke: 1.8,
              jagged: true,
            ),
          ),
        )
      else
        SizedBox(
          height: 110,
          child: CustomPaint(
            painter: ShareRoutePainter(
                shape: facts.shape!, color: line, progress: shareStep(at, 0.1, 0.85, Curves.linear), width: 2.2),
          ),
        ),
      if (showDate) ...[
        const SizedBox(height: 10),
        _fade(shareStep(at, 0.7, 0.9), Text(_dateLine.toUpperCase(), style: _wide(8.5, weight: 600, alpha: 0.75, spacing: 1))),
      ],
    ]);
  }

  Widget _serifCard() {
    final s = facts.stats;
    final cols = s != null
        ? [
            (sentenceCase(t.routeDistanceCaps), '${s.distance} ${s.unit}'),
            if (s.sec > 0) (s.paceLabel, s.pace.replaceAll(' ', '')),
            if (s.sec > 0) (sentenceCase(t.timeCaps), _hm(s.sec).toLowerCase()),
          ]
        : [
            (sentenceCase(t.volume), facts.volume),
            (sentenceCase(t.setsCaps), '${facts.sets}'),
            (sentenceCase(t.timeCaps), _hm(facts.session.durationSec).toLowerCase()),
          ];
    return Column(mainAxisSize: MainAxisSize.min, children: [
      if (showDate) _fade(shareStep(at, 0, 0.3), Text(_dateLine, style: _serif(15, alpha: 0.85))),
      const SizedBox(height: 4),
      _fade(
        shareStep(at, 0.12, 0.45),
        _fit(facts.title, _serif(46, height: 1), align: Alignment.center),
      ),
      const SizedBox(height: 12),
      Row(children: [
        for (final (k, c) in cols.indexed)
          Expanded(
            child: _fade(
              shareStep(at, 0.35 + k * 0.1, 0.6 + k * 0.1),
              Column(children: [
                Text(c.$1, maxLines: 1, overflow: TextOverflow.ellipsis, style: _serif(14, alpha: 0.8)),
                FittedBox(fit: BoxFit.scaleDown, child: Ltr(child: Text(c.$2, maxLines: 1, style: _serif(21, italic: true)))),
              ]),
            ),
          ),
      ]),
    ]);
  }

  Widget _liftGiant() {
    final count = shareStep(at, 0.04, 0.66, Curves.easeOutQuart);
    final value = fit.volumeValue(facts.volumeValue * count);
    final finalValue = fit.volumeValue(facts.volumeValue);
    final unit = fit.volumeUnit.toUpperCase();
    final foot = shareStep(at, 0.6, 0.9);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _fade(
        shareStep(at, 0, 0.25),
        Row(children: [
          Expanded(child: Text(facts.title.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: _wide(11, weight: 800, spacing: 0.6))),
          const SizedBox(width: 10),
          Text(t.volume, style: _wide(9.5, weight: 650, alpha: 0.75, spacing: 1.2)),
        ]),
      ),
      const SizedBox(height: 4),
      SizedBox(
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.fitWidth,
          alignment: Alignment.centerLeft,
          child: Ltr(
            child: Stack(children: [
              Opacity(opacity: 0, child: Text('$finalValue $unit', maxLines: 1, softWrap: false, style: _anton(120))),
              Positioned.fill(
                child: Row(children: [
                  Text(value, maxLines: 1, softWrap: false, style: _anton(120)),
                  const Spacer(),
                  Text(unit, maxLines: 1, softWrap: false, style: _anton(120)),
                ]),
              ),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 8),
      _fade(
        foot,
        Ltr(
          child: Row(children: [
            Text('${facts.sets} ${t.setsCaps}', style: _anton(22)),
            const Spacer(),
            Text(_hm(facts.session.durationSec), style: _anton(22)),
          ]),
        ),
      ),
      if (showDate || facts.prs > 0) ...[
        const SizedBox(height: 10),
        _fade(
          foot,
          Text(
            [if (showDate) _dateLine, if (facts.prs > 0) t.prCount(facts.prs)].join('  ·  ').toUpperCase(),
            style: _wide(9.5, weight: 600, alpha: 0.8, spacing: 1.2),
          ),
        ),
      ],
    ]);
  }

  Widget _liftDay() {
    final lines = [facts.weekday.toUpperCase(), facts.title.toUpperCase(), facts.volume.toUpperCase()];
    final small = [
      _hm(facts.session.durationSec),
      '${facts.sets} ${t.setsCaps}',
      if (facts.prs > 0) t.prCount(facts.prs).toUpperCase(),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      for (final (k, text) in lines.indexed) ...[
        if (k > 0) const SizedBox(height: 2),
        _rise(shareStep(at, 0.04 + k * 0.12, 0.38 + k * 0.12), _stretch(text, _wide(40, weight: 820, spacing: -0.5))),
      ],
      const SizedBox(height: 8),
      _fade(
        shareStep(at, 0.5, 0.78),
        Ltr(
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (final x in small) Text(x, style: _wide(11.5, weight: 760)),
          ]),
        ),
      ),
    ]);
  }

  Widget _liftReport() {
    final lifts = facts.lifts.take(7).toList();
    final more = facts.lifts.length - lifts.length;
    final volumes = [for (final e in lifts) e.volume];
    final top = volumes.isEmpty ? 0.0 : volumes.reduce(math.max);
    final cells = [
      (t.timeCaps.toLowerCase(), routeClock(facts.session.durationSec)),
      (t.volume.toLowerCase(), facts.volume),
      (t.setsCaps.toLowerCase(), '${facts.sets}'),
      (t.exercises.toLowerCase(), '${facts.lifts.length}'),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      _fade(
        shareStep(at, 0, 0.25),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(child: Text(facts.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(13.5, bold: true))),
          if (showDate) Text('${facts.weekday}, ${facts.clock}', style: _mono(11, alpha: 0.75)),
        ]),
      ),
      const SizedBox(height: 7),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: shareStep(at, 0.05, 0.35),
          child: Container(height: 1, color: color.withValues(alpha: 0.35)),
        ),
      ),
      const SizedBox(height: 10),
      _fade(
        shareStep(at, 0.15, 0.4),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final c in cells)
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.$1, maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(8.5, alpha: 0.7)),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Ltr(child: Text(c.$2, maxLines: 1, style: _mono(13, bold: true))),
                ),
              ]),
            ),
        ]),
      ),
      const SizedBox(height: 14),
      for (final (k, e) in lifts.indexed) ...[
        _fade(
          shareStep(at, 0.3 + k * 0.06, 0.5 + k * 0.06),
          Row(children: [
            Expanded(
              child: Text(t.catalogName(e.id, e.name), maxLines: 1, overflow: TextOverflow.ellipsis, style: _mono(10.5)),
            ),
            const SizedBox(width: 8),
            Text(facts.best(e), style: _mono(10.5, bold: true)),
          ]),
        ),
        const SizedBox(height: 3),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FractionallySizedBox(
            widthFactor: (top <= 0 ? 0.05 : math.max(0.05, volumes[k] / top)) *
                shareStep(at, 0.34 + k * 0.06, 0.66 + k * 0.06, Curves.easeOutQuart),
            child: Container(
              height: 4,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.8 * color.a), borderRadius: BorderRadius.circular(2)),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
      if (more > 0) Text('+$more', style: _mono(10, alpha: 0.65)),
    ]);
  }

  String _hm(int sec) {
    final h = sec ~/ 3600, m = (sec % 3600) ~/ 60;
    return h > 0 ? '${h}H ${m}M' : '${m}M ${(sec % 60).toString().padLeft(2, '0')}S';
  }

}

class _AreaPainter extends CustomPainter {
  _AreaPainter({required this.values, required this.color, required this.progress, this.stroke = 1.6, this.jagged = false});

  final List<double> values;
  final Color color;
  final double progress;
  final double stroke;
  final bool jagged;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2 || progress <= 0) return;
    final lo = values.reduce(math.min), hi = values.reduce(math.max);
    final span = math.max(hi - lo, 1e-6);
    final top = stroke, bottom = size.height;
    final pts = [
      for (var i = 0; i < values.length; i++)
        Offset(size.width * i / (values.length - 1), bottom - (bottom - top) * (0.08 + 0.92 * (values[i] - lo) / span)),
    ];
    final path = jagged ? (Path()..addPolygon(pts, false)) : routeCurve(pts);
    final metric = path.computeMetrics().firstOrNull;
    if (metric == null) return;
    final upto = metric.length * progress.clamp(0.0, 1.0);
    final cut = progress >= 1 ? path : metric.extractPath(0, upto);
    final head = progress >= 1 ? pts.last : (metric.getTangentForOffset(upto)?.position ?? pts.last);
    final fill = Path.from(cut)
      ..lineTo(head.dx, bottom)
      ..lineTo(0, bottom)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset(0, top),
          Offset(0, bottom),
          [color.withValues(alpha: 0.42 * color.a), color.withValues(alpha: 0)],
        ),
    );
    canvas.drawPath(
      cut,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_AreaPainter old) => old.progress != progress || old.color != color || old.values != values;
}

class _SplitRoutePainter extends CustomPainter {
  _SplitRoutePainter({
    required this.shape,
    required this.marks,
    required this.labels,
    required this.color,
    required this.text,
    required this.value,
    required this.progress,
  });

  final RouteShape shape;
  final List<double> marks;
  final List<(String, String)> labels;
  final Color color;
  final TextStyle text;
  final TextStyle value;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const w = 2.0;
    const side = 56.0;
    final box = shape.box;
    final aw = size.width - 2 * side, ah = size.height - 8;
    final scale = math.min(aw / box.width, ah / box.height);
    final dx = (size.width - box.width * scale) / 2, dy = (size.height - box.height * scale) / 2;
    final pts = [for (final p in shape.points) Offset(dx + p.dx * scale, dy + p.dy * scale)];
    final full = routeCurve(pts);
    final metric = full.computeMetrics().firstOrNull;
    if (metric == null) return;
    final upto = metric.length * progress.clamp(0.0, 1.0);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;
    if (upto > 0.5) canvas.drawPath(progress >= 1 ? full : metric.extractPath(0, upto), line);
    final shown = <Rect>[];
    final center = Offset(size.width / 2, size.height / 2);
    final every = math.max(1, (labels.length / 12).ceil());
    for (var k = 0; k < marks.length && k < labels.length; k++) {
      if ((k + 1) % every != 0 && k != labels.length - 1) continue;
      final at = metric.length * marks[k];
      if (at > upto + 0.5) continue;
      final pos = metric.getTangentForOffset(at)?.position;
      if (pos == null) continue;
      final appear = ((upto - at) / (metric.length * 0.06)).clamp(0.0, 1.0);
      final right = pos.dx >= center.dx;
      final label = TextPainter(
        text: TextSpan(children: [
          TextSpan(text: '${labels[k].$1}\n', style: text),
          TextSpan(text: labels[k].$2, style: value),
        ]),
        textAlign: right ? TextAlign.left : TextAlign.right,
        textDirection: TextDirection.ltr,
      )..layout();
      final reach = 18.0;
      final end = Offset(pos.dx + (right ? reach : -reach), pos.dy);
      final origin = Offset(right ? end.dx + 4 : end.dx - 4 - label.width, pos.dy - label.height / 2);
      final rect = origin & Size(label.width, label.height);
      if (shown.any((r) => r.overlaps(rect.inflate(2)))) continue;
      shown.add(rect);
      final faded = Paint()
        ..color = color.withValues(alpha: color.a * appear)
        ..strokeWidth = 0.8;
      canvas.drawLine(pos, end, faded);
      canvas.drawCircle(pos, 3.2 * appear, Paint()..color = color.withValues(alpha: color.a * appear));
      canvas.saveLayer(rect.inflate(4), Paint()..color = Color.fromRGBO(0, 0, 0, appear));
      label.paint(canvas, origin);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_SplitRoutePainter old) => old.progress != progress || old.color != color || old.shape != shape;
}

class ShareRoutePainter extends CustomPainter {
  ShareRoutePainter({
    required this.shape,
    required this.color,
    required this.progress,
    this.motion = RouteMotion.draw,
    this.width = 2.4,
    this.padding = 0,
    this.outline = false,
  });

  final bool outline;
  final RouteShape shape;
  final Color color;
  final double progress;
  final RouteMotion motion;
  final double width;
  final double padding;

  Paint _line(double w, double alpha) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = w
    ..color = color.withValues(alpha: color.a * alpha.clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final w = width;
    final box = shape.box;
    final pad = padding + w * 2.4;
    final aw = size.width - 2 * pad, ah = size.height - 2 * pad;
    if (aw <= 0 || ah <= 0) return;
    final scale = math.min(aw / box.width, ah / box.height);
    final dx = (size.width - box.width * scale) / 2, dy = (size.height - box.height * scale) / 2;
    final pts = [for (final p in shape.points) Offset(dx + p.dx * scale, dy + p.dy * scale)];
    final full = routeCurve(pts);
    final metric = full.computeMetrics().firstOrNull;
    if (metric == null) return;
    final length = metric.length;
    final p = progress.clamp(0.0, 1.0);
    switch (motion) {
      case RouteMotion.draw:
        _drawn(canvas, full, metric, pts, Curves.easeInOutCubic.transform(p), w);
      case RouteMotion.comet:
        const run = 0.82;
        final head = length * Curves.easeInOutSine.transform((p / run).clamp(0.0, 1.0));
        final settle = Curves.easeInOutCubic.transform(((p - run) / (1 - run)).clamp(0.0, 1.0));
        if (head > 0.5) canvas.drawPath(p >= 1 ? full : metric.extractPath(0, head), _line(w, 0.22 + 0.78 * settle));
        final tail = length * 0.22;
        final glow = 1 - settle;
        if (glow > 0.01) {
          const steps = 40;
          for (var i = 0; i < steps; i++) {
            final a = head - tail + tail * i / steps;
            final b = head - tail + tail * (i + 1) / steps;
            if (b <= 0 || a >= length) continue;
            final alpha = math.pow(((b + a) / 2 - (head - tail)) / tail, 1.6).toDouble() * 0.78 * glow;
            if (alpha <= 0.01) continue;
            canvas.drawPath(metric.extractPath(math.max(0, a), math.min(length, b + 0.4)), _line(w, alpha)..strokeCap = StrokeCap.butt);
          }
          final at = metric.getTangentForOffset(head.clamp(0, length))?.position;
          if (at != null && head > 0.5) {
            canvas.drawCircle(at, w * 3.2, Paint()..color = color.withValues(alpha: color.a * 0.28 * glow)..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 2.4));
          }
        }
        canvas.drawCircle(pts.first, w * 1.6, _line(w * 0.9, 0.4 + 0.6 * settle));
        final tip = metric.getTangentForOffset(head.clamp(0, length))?.position;
        if (tip != null && head > 0.5) canvas.drawCircle(tip, w * 1.6, Paint()..color = color);
      case RouteMotion.rise:
        final draw = Curves.easeInOutCubic.transform((p / 0.7).clamp(0.0, 1.0));
        final tilt = Curves.easeInOutCubic.transform(((p - 0.35) / 0.6).clamp(0.0, 1.0));
        paintRouteScene(canvas, size, shape, progress: draw, tilt: tilt, yaw: 0.45 * (1 - tilt), line: color, dark: true);
    }
  }

  void _drawn(Canvas canvas, Path full, ui.PathMetric metric, List<Offset> pts, double p, double w, {double alpha = 1}) {
    final upto = metric.length * p;
    if (upto > 0.5) canvas.drawPath(p >= 1 ? full : metric.extractPath(0, upto), _line(w, alpha));
    final head = p >= 1 ? pts.last : metric.getTangentForOffset(upto)?.position;
    if (outline) return;
    canvas.drawCircle(pts.first, w * 1.6, _line(w * 0.9, alpha));
    if (head != null && upto > 0.5) canvas.drawCircle(head, w * 1.6, Paint()..color = color.withValues(alpha: color.a * alpha));
  }

  @override
  bool shouldRepaint(ShareRoutePainter old) =>
      old.progress != progress || old.color != color || old.shape != shape || old.motion != motion || old.width != width;
}







class ShareBodyPainter extends CustomPainter {
  ShareBodyPainter({required this.muscles, required this.color, required this.progress});

  final Map<String, double> muscles;
  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final art = currentBody;
    canvas.clipRect(Offset.zero & size);
    canvas.scale(size.width / bodyViewW);
    paintBodyBase(canvas, art, color.withValues(alpha: color.a * 0.1), color.withValues(alpha: color.a * 0.15));
    final ranked = muscles.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final top = ranked.isEmpty ? 1.0 : ranked.first.value;
    canvas.save();
    clipMuscles(canvas, art);
    for (final (i, m) in ranked.indexed) {
      final start = ranked.length <= 1 ? 0.0 : i / ranked.length * 0.6;
      final shown = ((progress - start) / 0.4).clamp(0.0, 1.0);
      if (shown <= 0) continue;
      final alpha = (0.38 + 0.62 * m.value / top) * shown;
      final paint = Paint()..color = color.withValues(alpha: color.a * alpha);
      for (final d in art.fills[m.key] ?? const <String>[]) {
        canvas.drawPath(svgPath(d), paint);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ShareBodyPainter old) => old.progress != progress || old.color != color || old.muscles != muscles;
}





class _TrailPainter extends CustomPainter {
  _TrailPainter({
    required this.shape,
    required this.color,
    required this.pill,
    required this.ink,
    required this.progress,
    required this.label,
    required this.style,
  });

  final RouteShape shape;
  final Color color;
  final Color pill;
  final Color ink;
  final double progress;
  final String Function(double) label;
  final TextStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    const w = 2.6;
    final box = shape.box;
    const pad = 22.0;
    final aw = size.width - 2 * pad, ah = size.height - 2 * pad;
    final scale = math.min(aw / box.width, ah / box.height);
    final dx = (size.width - box.width * scale) / 2, dy = (size.height - box.height * scale) / 2;
    final pts = [for (final p in shape.points) Offset(dx + p.dx * scale, dy + p.dy * scale)];
    final full = routeCurve(pts);
    final metric = full.computeMetrics().firstOrNull;
    if (metric == null) return;
    final p = Curves.easeInOutSine.transform(progress.clamp(0.0, 1.0));
    final upto = metric.length * p;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(full, line..color = color.withValues(alpha: color.a * 0.16));
    if (upto > 0.5) canvas.drawPath(p >= 1 ? full : metric.extractPath(0, upto), line..color = color);
    canvas.drawCircle(pts.first, w * 1.7, line..strokeWidth = w * 0.9..color = color);
    final head = p >= 1 ? pts.last : (metric.getTangentForOffset(upto)?.position ?? pts.first);
    canvas.drawCircle(head, w * 3.4, Paint()..color = color.withValues(alpha: color.a * 0.25)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4));
    canvas.drawCircle(head, w * 1.7, Paint()..color = color);
    final text = TextPainter(
      text: TextSpan(text: label(p), style: style.copyWith(color: ink, shadows: const [])),
      textDirection: TextDirection.ltr,
    )..layout();
    final bw = text.width + 16, bh = text.height + 8;
    var at = head + Offset(-bw / 2, -bh - 12);
    at = Offset(at.dx.clamp(0.0, size.width - bw), at.dy.clamp(0.0, size.height - bh));
    final rect = at & Size(bw, bh);
    canvas.drawRRect(RRect.fromRectAndRadius(rect.translate(0, 2), Radius.circular(bh / 2)), Paint()..color = const Color(0x40000000)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4));
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(bh / 2)), Paint()..color = pill);
    text.paint(canvas, at + const Offset(8, 4));
  }

  @override
  bool shouldRepaint(_TrailPainter old) => old.progress != progress || old.color != color || old.pill != pill || old.shape != shape;
}

class _FlagRoutePainter extends CustomPainter {
  _FlagRoutePainter({required this.shape, required this.color});

  final RouteShape shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const w = 1.8;
    final box = shape.box;
    const pad = 16.0;
    final aw = size.width - 2 * pad, ah = size.height - 2 * pad;
    final scale = math.min(aw / box.width, ah / box.height);
    final dx = (size.width - box.width * scale) / 2, dy = (size.height - box.height * scale) / 2;
    final pts = [for (final p in shape.points) Offset(dx + p.dx * scale, dy + p.dy * scale)];
    canvas.drawPath(
      routeCurve(pts),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
    final end = pts.last;
    const cell = 3.2;
    final origin = end + const Offset(0, -cell * 3 - 12);
    final paint = Paint()..color = color;
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 4; c++) {
        if ((r + c).isEven) canvas.drawRect(Rect.fromLTWH(origin.dx + c * cell, origin.dy + r * cell, cell, cell), paint);
      }
    }
    canvas.drawLine(origin, end, Paint()..color = color..strokeWidth = 1.2);
    canvas.drawCircle(end, 2.2, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_FlagRoutePainter old) => old.color != color || old.shape != shape;
}
