import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/route_track.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'color_pick_sheet.dart';
import 'exercise_history_sheet.dart';
import 'ui_kit.dart';

const kRouteColors = [
  0xFFD9A184,
  0xFFFF6A3D,
  0xFFE5484D,
  0xFFF5C451,
  0xFF7BD389,
  0xFF4FC3F7,
  0xFF8E7CFF,
  0xFFFF7EB6,
];

Color routeLineColor(GymColors gc) => fit.routeColor == null ? gc.text : Color(fit.routeColor!);

class RouteStats {
  RouteStats._(this.session, this.exercise, this.km, this.sec, this.ride, this.miles, this.climb, this.hrAvg);

  final LoggedSession session;
  final LoggedExercise? exercise;
  final double km;
  final int sec;
  final bool ride;
  final bool miles;
  final int climb;
  final int? hrAvg;

  static RouteStats of(LoggedSession s) {
    final track = s.route!;
    LoggedExercise? ex;
    LoggedSet? set;
    for (final e in s.exercises) {
      for (final x in e.sets) {
        if (x.km != null && x.km! > 0) {
          ex = e;
          set = x;
          break;
        }
      }
      if (set != null) break;
    }
    ex ??= s.exercises.isEmpty ? null : s.exercises.first;
    final key = '${ex?.id ?? ''} ${ex?.name ?? ''}'.toLowerCase();
    final ride = key.contains('cycl') || key.contains('bike') || key.contains('ride');
    final miles = ex == null ? fit.distanceUnit == 'mi' : fit.isMiFor(ex.id);
    return RouteStats._(s, ex, set?.km ?? track.length / 1000, set?.sec ?? s.durationSec, ride, miles, track.climb, s.hrAvg);
  }

  String get unit => miles ? 'mi' : 'km';
  String get speedUnit => miles ? 'mph' : 'km/h';
  double get shown => miles ? km / kKmPerMile : km;
  String get distance => fmt((shown * 100).round() / 100);
  String get time => routeClock(sec);
  String get paceLabel => ride ? t.routeSpeed : sentenceCase(t.routePaceCaps);

  String paceOf(double units, int seconds) {
    if (units <= 0 || seconds <= 0) return '–';
    if (ride) return '${decimalText((units / (seconds / 3600)).toStringAsFixed(1))} $speedUnit';
    final per = (seconds / units).round();
    return '${per ~/ 60}:${(per % 60).toString().padLeft(2, '0')} /$unit';
  }

  String get pace => paceOf(shown, sec);

  String? get energy {
    final e = exercise;
    if (e == null) return null;
    final k = fit.cardioKcal(session, e);
    if (k == null) return null;
    return '${k.own ? '' : '≈ '}${fit.energyOf(k.active)} ${fit.energyUnit}';
  }

  List<(String, String)> grid({bool withDistance = true}) => [
        if (withDistance) (sentenceCase(t.routeDistanceCaps), '$distance $unit'),
        if (climb > 0) (t.routeClimb, '$climb m'),
        (t.routeMoving, time),
        (paceLabel, pace),
        if (hrAvg != null) (t.routeHeart, '$hrAvg ${t.routeBpm}'),
        if (energy != null) (t.routeEnergy, energy!),
      ];
}

String routeClock(int sec) {
  final h = sec ~/ 3600, m = (sec % 3600) ~/ 60, s = sec % 60;
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}

class RouteShape {
  RouteShape._(this.points, this.unit, this.lengths, this.lift, this.ele, this.loop);

  final List<Offset> points;
  final List<Offset> unit;
  final List<double> lengths;
  final List<double> lift;
  final List<double>? ele;
  final bool loop;

  static final _cache = Expando<RouteShape>();

  static RouteShape of(RouteTrack track) => _cache[track] ??= _build(track);

  static RouteShape _build(RouteTrack track) {
    final pts = track.points;
    final lat0 = pts.fold(0.0, (s, p) => s + p.lat) / pts.length;
    final k = math.cos(lat0 * math.pi / 180);
    final raw = [for (final p in pts) Offset(p.lon * k, -p.lat)];
    var minX = double.infinity, minY = double.infinity, maxX = -double.infinity, maxY = -double.infinity;
    for (final o in raw) {
      minX = math.min(minX, o.dx);
      maxX = math.max(maxX, o.dx);
      minY = math.min(minY, o.dy);
      maxY = math.max(maxY, o.dy);
    }
    final w = math.max(maxX - minX, 1e-9), h = math.max(maxY - minY, 1e-9);
    final side = math.max(w, h);
    final norm = [for (final o in raw) Offset((o.dx - minX) / side, (o.dy - minY) / side)];
    final c = Offset(w / side / 2, h / side / 2);
    var r = 1e-9;
    for (final o in norm) {
      r = math.max(r, (o - c).distance);
    }
    final unit = [for (final o in norm) (o - c) / r];
    final lengths = <double>[0];
    for (var i = 1; i < pts.length; i++) {
      lengths.add(lengths.last + geoMeters(pts[i - 1].lat, pts[i - 1].lon, pts[i].lat, pts[i].lon));
    }
    final ele = track.hasEle ? [for (final p in pts) p.ele!] : null;
    final List<double> lift;
    if (ele == null) {
      lift = List.filled(pts.length, 0);
    } else {
      final lo = ele.reduce(math.min), hi = ele.reduce(math.max);
      final span = math.max(hi - lo, 40.0);
      lift = [for (final e in ele) (e - lo) / span];
    }
    return RouteShape._(norm, unit, lengths, lift, ele, track.isLoop);
  }

  Size get box {
    final w = points.fold(0.0, (m, o) => math.max(m, o.dx));
    final h = points.fold(0.0, (m, o) => math.max(m, o.dy));
    return Size(math.max(w, 1e-6), math.max(h, 1e-6));
  }

  double heightFor(double width, {double min = 0.4, double max = 1.1}) =>
      (width * box.height / box.width).clamp(width * min, width * max);

  double fractionAt(int i) => lengths.last <= 0 ? i / math.max(1, points.length - 1) : lengths[i] / lengths.last;

  bool get hasClimb {
    final e = ele;
    if (e == null || e.length < 3) return false;
    return e.reduce(math.max) - e.reduce(math.min) >= 6;
  }
}

Path routeCurve(List<Offset> p) {
  final path = Path()..moveTo(p.first.dx, p.first.dy);
  if (p.length == 2) return path..lineTo(p.last.dx, p.last.dy);
  for (var i = 0; i < p.length - 1; i++) {
    final p0 = p[math.max(i - 1, 0)], p1 = p[i], p2 = p[i + 1], p3 = p[math.min(i + 2, p.length - 1)];
    final c1 = p1 + (p2 - p0) / 6;
    final c2 = p2 - (p3 - p1) / 6;
    path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
  }
  return path;
}

Paint _stroke(double width) => Paint()
  ..style = PaintingStyle.stroke
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round
  ..strokeWidth = width;

void _marks(Canvas canvas, Offset start, Offset? end, double w, Color color, Color ground) {
  final r = w * 1.7;
  if (ground.a > 0) canvas.drawCircle(start, r + 1.5, Paint()..color = ground);
  canvas.drawCircle(start, r, _stroke(w * 0.9)..color = color);
  if (end != null) {
    if (ground.a > 0) canvas.drawCircle(end, r + 1.5, Paint()..color = ground);
    canvas.drawCircle(end, r, Paint()..color = color);
  }
}

class RouteLinePainter extends CustomPainter {
  RouteLinePainter({
    required this.shape,
    required this.color,
    this.progress = 1,
    this.width,
    this.glow = 0.32,
    this.shadow,
    this.ground = Colors.transparent,
    this.led = false,
    this.padding = 6,
  });

  final RouteShape shape;
  final Color color;
  final double progress;
  final double? width;
  final double glow;
  final Color? shadow;
  final Color ground;
  final bool led;
  final double padding;

  @override
  void paint(Canvas canvas, Size size) {
    final w = width ?? (size.shortestSide * 0.011).clamp(1.8, 3.2);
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
    final upto = metric.length * progress.clamp(0.0, 1.0);
    final path = progress >= 1 ? full : metric.extractPath(0, upto);
    if (upto > 0.5) {
      if (shadow != null) {
        canvas.drawPath(
            path.shift(Offset(0, w * 0.6)),
            _stroke(w * 2)
              ..color = shadow!
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 1.8));
      }
      if (led) {
        canvas.drawPath(
            path,
            _stroke(w * 7)
              ..color = color.withValues(alpha: 0.2)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 5));
        canvas.drawPath(
            path,
            _stroke(w * 3)
              ..color = color.withValues(alpha: 0.66)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 1.6));
        canvas.drawPath(path, _stroke(w * 1.15)..color = color);
        canvas.drawPath(path, _stroke(w * 0.5)..color = Color.lerp(color, Colors.white, 0.75)!);
      } else {
        if (glow > 0) {
          canvas.drawPath(
              path,
              _stroke(w * 3.2)
                ..color = color.withValues(alpha: glow * color.a)
                ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 2.2));
        }
        canvas.drawPath(path, _stroke(w)..color = color);
      }
    }
    final head = upto <= 0.5 ? null : (progress >= 1 ? pts.last : (metric.getTangentForOffset(upto)?.position ?? pts.last));
    _marks(canvas, pts.first, head, w, led ? Color.lerp(color, Colors.white, 0.5)! : color, ground);
  }

  @override
  bool shouldRepaint(RouteLinePainter old) =>
      old.progress != progress || old.shape != shape || old.color != color || old.glow != glow || old.led != led;
}

class _DotsPainter extends CustomPainter {
  _DotsPainter(this.dot, this.ground);

  final Color dot;
  final Color ground;

  @override
  void paint(Canvas canvas, Size size) {
    const gap = 14.0;
    final paint = Paint()..color = dot;
    final ox = (size.width % gap) / 2, oy = (size.height % gap) / 2;
    for (var y = oy; y <= size.height; y += gap) {
      for (var x = ox; x <= size.width; x += gap) {
        canvas.drawCircle(Offset(x, y), 0.9, paint);
      }
    }
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: 0.72,
          colors: [ground.withValues(alpha: 0), ground.withValues(alpha: 0.55), ground],
          stops: const [0.35, 0.72, 1],
        ).createShader(Rect.fromCenter(center: rect.center, width: size.width, height: math.max(size.height, size.width * 0.6))),
    );
  }

  @override
  bool shouldRepaint(_DotsPainter old) => old.dot != dot || old.ground != ground;
}

class _ScenePainter extends CustomPainter {
  _ScenePainter({
    required this.shape,
    required this.progress,
    required this.tilt,
    required this.yaw,
    required this.line,
    required this.ground,
    required this.dark,
    this.plate = true,
  });

  final bool plate;
  final RouteShape shape;
  final double progress;
  final double tilt;
  final double yaw;
  final Color line;
  final Color ground;
  final bool dark;

  static const _depth = 3.2;
  static const _base = 0.11;
  static const _rise = 0.26;
  static const swing = 0.6;
  static const tiltMax = 0.74;
  static const margin = 28.0;

  static (double, double, double) project(double x, double y, double z, double yaw, double tilt) {
    final phi = tilt * tiltMax;
    final cp = math.cos(phi), sp = math.sin(phi);
    final ca = math.cos(yaw), sa = math.sin(yaw);
    final xr = x * ca - y * sa, yr = x * sa + y * ca;
    final depth = -yr * sp;
    final s = _depth / (_depth + depth);
    return (xr * s, (yr * cp - z * sp) * s, depth);
  }

  static Rect bounds(RouteShape shape, double tilt, double yaw) {
    var x0 = double.infinity, x1 = -double.infinity, y0 = double.infinity, y1 = -double.infinity;
    final step = math.max(1, shape.unit.length ~/ 200);
    for (var i = 0; i < shape.unit.length; i += step) {
      final u = shape.unit[i];
      final g = project(u.dx, u.dy, 0, yaw, tilt);
      final h = project(u.dx, u.dy, (_base + _rise * shape.lift[i]) * tilt, yaw, tilt);
      x0 = math.min(x0, g.$1);
      x1 = math.max(x1, g.$1);
      y0 = math.min(y0, h.$2);
      y1 = math.max(y1, g.$2);
    }
    return Rect.fromLTRB(x0, y0, x1, y1);
  }

  @override
  void paint(Canvas canvas, Size size) {
    (double, double, double) raw(double x, double y, double z) => project(x, y, z, yaw, tilt);
    final rest = bounds(shape, tilt, 0);
    final now = bounds(shape, tilt, yaw);
    final m = math.min(margin, size.shortestSide * 0.12);
    final scale = math.min((size.width - 2 * m) / math.max(rest.width, 1e-6), (size.height - 2 * m) / math.max(rest.height, 1e-6));
    final center = Offset(size.width / 2, size.height / 2) - now.center * scale;
    Offset at((double, double, double) p) => center + Offset(p.$1, p.$2) * scale;

    if (plate) _plate(canvas, raw, at);

    final n = shape.unit.length;
    final heights = [for (var i = 0; i < n; i++) (_base + _rise * shape.lift[i]) * tilt];
    final groundPts = [for (var i = 0; i < n; i++) at(raw(shape.unit[i].dx, shape.unit[i].dy, 0))];
    final topPts = [for (var i = 0; i < n; i++) at(raw(shape.unit[i].dx, shape.unit[i].dy, heights[i]))];
    final w = size.shortestSide < 160 ? 1.8 : 2.6;

    var last = 0;
    while (last < n - 1 && shape.fractionAt(last + 1) <= progress) {
      last++;
    }
    final partial = last < n - 1
        ? ((progress - shape.fractionAt(last)) / math.max(1e-9, shape.fractionAt(last + 1) - shape.fractionAt(last))).clamp(0.0, 1.0)
        : 0.0;
    List<Offset> cut(List<Offset> p) => [
          ...p.sublist(0, last + 1),
          if (last < n - 1 && partial > 0) Offset.lerp(p[last], p[last + 1], partial)!,
        ];
    final g = cut(groundPts), tp = cut(topPts);
    if (progress <= 0 || g.length < 2) {
      _marks(canvas, topPts.first, null, w, line, ground);
      return;
    }

    canvas.drawPath(
        routeCurve(g),
        _stroke(w * 2.6)
          ..color = Colors.black.withValues(alpha: (dark ? 0.55 : 0.16) * tilt)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 1.8));

    if (tilt > 0.02) {
      final walls = <Path>[
        for (var i = 0; i < g.length - 1; i++)
          Path()
            ..moveTo(g[i].dx, g[i].dy)
            ..lineTo(g[i + 1].dx, g[i + 1].dy)
            ..lineTo(tp[i + 1].dx, tp[i + 1].dy)
            ..lineTo(tp[i].dx, tp[i].dy)
            ..close(),
      ];
      canvas.saveLayer(Offset.zero & size, Paint()..color = Color.fromRGBO(0, 0, 0, (dark ? 0.22 : 0.16) * tilt));
      final veil = Paint()..color = line;
      final seam = _stroke(0.9)..color = line;
      for (final quad in walls) {
        canvas.drawPath(quad, veil);
        canvas.drawPath(quad, seam);
      }
      canvas.restore();
      canvas.drawPath(routeCurve(g), _stroke(1.2)..color = line.withValues(alpha: 0.3 * tilt));
    }

    final ridge = routeCurve(tp);
    canvas.drawPath(
        ridge,
        _stroke(w * 3.2)
          ..color = line.withValues(alpha: 0.25)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 2));
    canvas.drawPath(ridge, _stroke(w)..color = line);
    if (tilt > 0.02) {
      final pin = Paint()
        ..strokeWidth = 1.2
        ..color = line.withValues(alpha: 0.5 * tilt);
      canvas.drawLine(groundPts.first, topPts.first, pin);
      if (progress >= 1) canvas.drawLine(groundPts.last, topPts.last, pin);
    }
    _marks(canvas, topPts.first, tp.last, w, line, ground);
  }

  void _plate(Canvas canvas, (double, double, double) Function(double, double, double) raw, Offset Function((double, double, double)) at) {
    const gap = 0.16;
    const reach = 1.32;
    final dot = Paint();
    for (var gy = -reach; gy <= reach + 1e-9; gy += gap) {
      for (var gx = -reach; gx <= reach + 1e-9; gx += gap) {
        final d = math.sqrt(gx * gx + gy * gy);
        if (d > reach) continue;
        final fade = math.pow(1 - d / reach, 1.4).toDouble();
        final p = raw(gx, gy, 0);
        final s = _depth / (_depth + p.$3);
        dot.color = (dark ? Colors.white : Colors.black).withValues(alpha: (dark ? 0.16 : 0.2) * fade);
        canvas.drawCircle(at(p), (1.05 * s).clamp(0.6, 1.5), dot);
      }
    }
  }

  @override
  bool shouldRepaint(_ScenePainter old) =>
      old.progress != progress || old.tilt != tilt || old.yaw != yaw || old.shape != shape || old.line != line || old.ground != ground;
}

void paintRouteScene(Canvas canvas, Size size, RouteShape shape,
        {required double progress, required double tilt, required double yaw, required Color line, required bool dark}) =>
    _ScenePainter(shape: shape, progress: progress, tilt: tilt, yaw: yaw, line: line, ground: Colors.transparent, dark: dark, plate: false)
        .paint(canvas, size);

double routeStickerHeight(RouteShape shape, int style, double width, double maxHeight) {
  if (style != 1) return shape.heightFor(width, min: 0.42, max: maxHeight / width);
  final b = _ScenePainter.bounds(shape, 1, 0);
  final m = math.min(_ScenePainter.margin, width * 0.12);
  return ((width - 2 * m) * b.height / math.max(b.width, 1e-6) + 2 * m).clamp(width * 0.42, maxHeight);
}

CustomPainter routeStickerPainter(RouteShape shape, int style, Color color, {required double stroke, required bool light}) =>
    style == 1
        ? _ScenePainter(
            shape: shape,
            progress: 1,
            tilt: 1,
            yaw: 0,
            line: color,
            ground: Colors.transparent,
            dark: !light,
            plate: false,
          )
        : RouteLinePainter(
            shape: shape,
            color: color,
            width: stroke,
            glow: style == 2 ? 0 : (light ? 0.2 : 0.08),
            led: style == 2,
            shadow: light ? const Color(0x52000000) : null,
            padding: 2,
          );

class RouteArt extends StatefulWidget {
  const RouteArt({super.key, required this.track, required this.style, required this.color, this.animate = true, this.height, this.top = 0});

  final RouteTrack track;
  final int style;
  final Color color;
  final bool animate;
  final double? height;
  final double top;

  @override
  State<RouteArt> createState() => _RouteArtState();
}

class _RouteArtState extends State<RouteArt> with TickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(vsync: this, duration: const Duration(milliseconds: 1320));
  late final Animation<double> _draw = CurvedAnimation(parent: _enter, curve: const Interval(0.17, 1, curve: Curves.easeInOutCubic));
  late final Animation<double> _tilt = CurvedAnimation(parent: _enter, curve: const Interval(0.05, 0.85, curve: Curves.easeInOutCubic));
  late final AnimationController _spin =
      AnimationController(vsync: this, lowerBound: -_ScenePainter.swing, upperBound: _ScenePainter.swing, value: 0);

  bool get _still => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _enter.forward();
    } else {
      _enter.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_still) _enter.value = 1;
  }

  @override
  void didUpdateWidget(RouteArt old) {
    super.didUpdateWidget(old);
    if (old.style != widget.style && widget.animate && !_still) {
      _spin.value = 0;
      _enter.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _enter.dispose();
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final shape = RouteShape.of(widget.track);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final scene = widget.style == 1;
    return Semantics(
      label: t.routeLabel,
      image: true,
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth;
        final double h;
        if (widget.height != null) {
          h = widget.height!;
        } else if (scene) {
          final b = _ScenePainter.bounds(shape, 1, 0);
          const m = _ScenePainter.margin;
          h = ((w - 2 * m) * b.height / math.max(b.width, 1e-6) + 2 * m).clamp(200.0, 320.0);
        } else {
          h = (shape.heightFor(w - 60, min: 0.45, max: 0.95) + 60).clamp(200.0, 320.0);
        }
        final small = h < 160;
        final art = Padding(
          padding: EdgeInsets.only(top: widget.top),
          child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: Listenable.merge([_enter, _spin]),
            builder: (_, _) => CustomPaint(
              painter: scene
                  ? _ScenePainter(
                      shape: shape,
                      progress: _draw.value,
                      tilt: _tilt.value,
                      yaw: _spin.value,
                      line: widget.color,
                      ground: gc.bgRaised,
                      dark: dark,
                    )
                  : RouteLinePainter(
                      shape: shape,
                      color: widget.color,
                      progress: _draw.value,
                      width: small ? 1.8 : (widget.style == 2 ? 2.2 : 2.6),
                      glow: dark ? 0.3 : 0.1,
                      ground: gc.bgRaised,
                      led: widget.style == 2,
                      padding: small ? 6 : 24,
                    ),
              ),
            ),
          ),
        );
        return SizedBox(
          width: w,
          height: h + widget.top,
          child: Stack(fit: StackFit.expand, children: [
            if (!scene) CustomPaint(painter: _DotsPainter(gc.text.withValues(alpha: 0.07), gc.bgRaised)),
            if (scene && widget.animate)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragStart: (_) => _spin.stop(),
                onHorizontalDragUpdate: (d) => _spin.value += d.delta.dx / w * 1.6,
                onHorizontalDragEnd: (d) {
                  final v = d.primaryVelocity ?? 0;
                  if (v.abs() < 50) return;
                  _spin.animateTo((_spin.value + v / w * 0.25).clamp(-_ScenePainter.swing, _ScenePainter.swing),
                      duration: const Duration(milliseconds: 520), curve: Curves.easeOutCubic);
                },
                onDoubleTap: () => _spin.animateTo(0, duration: const Duration(milliseconds: 520), curve: Curves.easeOutCubic),
                child: art,
              )
            else
              art,
          ]),
        );
      }),
    );
  }
}

class _ClimbPainter extends CustomPainter {
  _ClimbPainter(this.shape, this.line, this.fill, this.ground, this.progress);

  final RouteShape shape;
  final Color line;
  final Color fill;
  final Color ground;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final ele = shape.ele!;
    final total = shape.lengths.last;
    if (total <= 0) return;
    final lo = ele.reduce(math.min), hi = ele.reduce(math.max);
    final span = math.max(hi - lo, 12.0);
    final pts = [
      for (var i = 0; i < ele.length; i++)
        Offset(shape.lengths[i] / total * size.width, size.height - 18 - (ele[i] - lo) / span * (size.height - 26)),
    ];
    final top = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      top.lineTo(p.dx, p.dy);
    }
    final area = Path.from(top)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * progress.clamp(0.0, 1.0), size.height));
    canvas.drawPath(area, Paint()..shader = ui.Gradient.linear(Offset.zero, Offset(0, size.height), [fill, fill.withValues(alpha: 0)]));
    canvas.drawPath(
        top,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..strokeJoin = StrokeJoin.round
          ..color = line);
    canvas.restore();
    final edge = math.min(56.0, size.width / 5);
    for (final (from, to) in [(0.0, edge), (size.width, size.width - edge)]) {
      canvas.drawRect(
        Rect.fromLTRB(math.min(from, to), 0, math.max(from, to), size.height),
        Paint()..shader = ui.Gradient.linear(Offset(from, 0), Offset(to, 0), [ground, ground.withValues(alpha: 0)]),
      );
    }
  }

  @override
  bool shouldRepaint(_ClimbPainter old) => old.progress != progress || old.line != line || old.ground != ground;
}

class _ClimbStrip extends StatelessWidget {
  const _ClimbStrip({required this.shape});

  final RouteShape shape;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return Ltr(
      child: SizedBox(
        height: 58,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: still ? 1 : 0, end: 1),
          duration: const Duration(milliseconds: 1320),
          curve: const Interval(0.17, 1, curve: Curves.easeOutCubic),
          builder: (_, v, _) => CustomPaint(painter: _ClimbPainter(shape, gc.textTertiary, gc.text.withValues(alpha: 0.07), gc.bgRaised, v)),
        ),
      ),
    );
  }
}

class RouteHeroCard extends StatelessWidget {
  const RouteHeroCard({super.key, required this.session, this.records = 0});

  final LoggedSession session;
  final int records;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final track = session.route!;
    final stats = RouteStats.of(session);
    final shape = RouteShape.of(track);
    final history = stats.exercise;
    const tabular = [ui.FontFeature.tabularFigures()];
    final items = <(IconData?, String)>[
      (null, stats.time),
      (null, stats.pace),
      if (stats.climb > 0) (PhosphorIconsRegular.mountains, '${stats.climb} m'),
      if (stats.hrAvg != null) (PhosphorIconsRegular.heart, '${stats.hrAvg}'),
    ];
    final meta = <InlineSpan>[
      for (final (i, (icon, text)) in items.indexed) ...[
        if (i > 0) const TextSpan(text: '  ·  '),
        if (icon != null)
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: 4),
              child: Icon(icon, size: 13, color: gc.textTertiary),
            ),
          ),
        TextSpan(text: ltr(text)),
      ],
    ];
    return SoftCard(
      padding: EdgeInsets.zero,
      radius: 26,
      clip: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Stack(children: [
          ListenableBuilder(
            listenable: fit,
            builder: (context, _) => RouteArt(track: track, style: fit.routeStyle, color: routeLineColor(context.gc), top: 26),
          ),
          PositionedDirectional(
            top: 12,
            end: 12,
            child: RoundAction(
              label: t.routeLook,
              size: 36,
              onTap: () => showRouteLookSheet(context, track),
              child: Icon(PhosphorIconsRegular.palette, size: 16, color: gc.text),
            ),
          ),
        ]),
        Pressable(
          scale: 0.98,
          onTap: history == null ? null : () => showExerciseHistorySheet(context, history.id),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, shape.hasClimb ? 4 : 18),
            child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SectionLabel(t.routeDistanceCaps),
                  const SizedBox(height: 6),
                  Ltr(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(text: stats.distance),
                          TextSpan(
                            text: ' ${stats.unit}',
                            style: AppTheme.f(18, weight: FontWeight.w700, color: gc.textSecondary, letterSpacing: 0),
                          ),
                        ]),
                        maxLines: 1,
                        style: AppTheme.f(38, weight: FontWeight.w800, color: gc.text, letterSpacing: -1.2, height: 1)
                            .copyWith(fontFeatures: tabular),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text.rich(TextSpan(children: meta),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary).copyWith(fontFeatures: tabular)),
                ]),
              ),
              if (records > 0) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(100)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(PhosphorIconsFill.trophy, size: 12, color: gc.accent),
                    const SizedBox(width: 5),
                    Text('$records', style: AppTheme.f(12.5, weight: FontWeight.w800, color: gc.accent)),
                  ]),
                ),
              ] else if (history != null) ...[
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ),
              ],
            ]),
          ),
        ),
        if (shape.hasClimb) _ClimbStrip(shape: shape),
      ]),
    );
  }
}

class RouteAddCard extends StatelessWidget {
  const RouteAddCard({super.key, required this.onTap, this.title, this.hint});

  final String? title;
  final String? hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      scale: 0.98,
      onTap: onTap,
      child: SoftCard(
        padding: EdgeInsets.zero,
        radius: 22,
        clip: true,
        child: SizedBox(
          height: MediaQuery.textScalerOf(context).scale(96).clamp(96.0, 148.0),
          child: Stack(fit: StackFit.expand, children: [
            CustomPaint(painter: _DotsPainter(gc.text.withValues(alpha: 0.07), gc.bgRaised)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle, border: Border.all(color: gc.border)),
                  child: Icon(PhosphorIconsRegular.mapTrifold, size: 20, color: gc.text),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title ?? t.routeAdd, maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(hint ?? t.routeAddHint,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                  ]),
                ),
                const SizedBox(width: 10),
                Icon(PhosphorIconsRegular.plus, size: 16, color: gc.textTertiary),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class RouteThumb extends StatelessWidget {
  const RouteThumb({super.key, required this.session, this.height = 112});

  final LoggedSession session;
  final double height;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stats = RouteStats.of(session);
    final shape = RouteShape.of(session.route!);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: height,
        child: Stack(fit: StackFit.expand, children: [
          ColoredBox(color: gc.bgRaised2),
          CustomPaint(painter: _DotsPainter(gc.text.withValues(alpha: 0.07), gc.bgRaised2)),
          Padding(
            padding: const EdgeInsets.fromLTRB(120, 6, 6, 6),
            child: ListenableBuilder(
              listenable: fit,
              builder: (context, _) => CustomPaint(
                painter: RouteLinePainter(
                  shape: shape,
                  color: routeLineColor(context.gc),
                  width: 2,
                  glow: Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.1,
                  ground: context.gc.bgRaised2,
                  led: fit.routeStyle == 2,
                  padding: 10,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
              Ltr(
                child: Text.rich(
                  TextSpan(children: [
                    TextSpan(text: stats.distance),
                    TextSpan(text: ' ${stats.unit}', style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary, letterSpacing: 0)),
                  ]),
                  maxLines: 1,
                  style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.8, height: 1)
                      .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()]),
                ),
              ),
              const SizedBox(height: 4),
              Ltr(
                child: Text(stats.pace,
                    maxLines: 1,
                    style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)
                        .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

Future<void> showRouteLookSheet(BuildContext context, RouteTrack track) {
  final gc = context.gc;
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => Container(
      padding: sheetPad(sheet),
      decoration: sheetDecoration(gc),
      child: ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final color = routeLineColor(gc);
          return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.routeLook),
            const SizedBox(height: 16),
            Row(children: [
              for (final (i, label) in [t.routeLookNormal, t.routeLook3d, t.routeLookLed].indexed) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: Pressable(
                    onTap: () => fit.setRouteLook(style: i),
                    child: Column(children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        height: 118,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
                        foregroundDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: fit.routeStyle == i ? gc.text : gc.border, width: fit.routeStyle == i ? 2 : 1),
                        ),
                        child: IgnorePointer(
                          child: RouteArt(track: track, style: i, color: color, animate: false, height: 118),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w700, color: fit.routeStyle == i ? gc.text : gc.textSecondary)),
                    ]),
                  ),
                ),
              ],
            ]),
            const SizedBox(height: 22),
            SectionLabel(t.routeLineColor),
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _Swatch(
                selected: fit.routeColor == null,
                onTap: () => fit.setRouteLook(themeColor: true),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [gc.text, gc.text, gc.bg, gc.bg],
                      stops: const [0, 0.5, 0.5, 1],
                    ),
                    border: Border.all(color: gc.border),
                  ),
                ),
              ),
              for (final c in kRouteColors)
                _Swatch(
                  selected: fit.routeColor == c,
                  onTap: () => fit.setRouteLook(color: c),
                  child: DecoratedBox(decoration: BoxDecoration(color: Color(c), shape: BoxShape.circle)),
                ),
              () {
                final own = fit.routeColor != null && !kRouteColors.contains(fit.routeColor);
                return _Swatch(
                  selected: own,
                  onTap: () async {
                    final picked = await askColor(context, color);
                    if (picked != null) fit.setRouteLook(color: picked.toARGB32());
                  },
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const SweepGradient(colors: [
                        Color(0xFFFF5A5A), Color(0xFFFFC94A), Color(0xFF6BE38A), Color(0xFF4AC8FF), Color(0xFF8A6BFF), Color(0xFFFF5AC8), Color(0xFFFF5A5A),
                      ]),
                      border: Border.all(color: gc.border),
                    ),
                    child: Center(
                      child: own
                          ? Container(
                              width: 13,
                              height: 13,
                              decoration: BoxDecoration(color: Color(fit.routeColor!), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                            )
                          : const Icon(PhosphorIconsBold.plus, size: 11, color: Colors.white),
                    ),
                  ),
                );
              }(),
            ]),
          ]);
        },
      ),
    ),
  );
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.selected, required this.onTap, required this.child});

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 30,
        height: 30,
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: selected ? gc.text : Colors.transparent, width: 2),
        ),
        child: child,
      ),
    );
  }
}

class RouteSplitsCard extends StatelessWidget {
  const RouteSplitsCard({super.key, required this.session});

  final LoggedSession session;

  static bool shows(LoggedSession s) {
    final r = s.route;
    if (r == null || !fit.routesOn) return false;
    return r.splitsFor(RouteStats.of(s).miles).length >= 2;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stats = RouteStats.of(session);
    final splits = session.route!.splitsFor(stats.miles);
    final rows = <(String, double, int)>[for (final (i, s) in splits.indexed) ('${i + 1}', 1, s)];
    final restUnits = stats.shown - splits.length;
    final restSec = stats.sec - splits.fold<int>(0, (a, b) => a + b);
    if (restUnits >= 0.1 && restSec > 0) rows.add((fmt((restUnits * 100).round() / 100), restUnits, restSec));
    final speeds = [for (final r in rows) r.$2 / math.max(r.$3, 1)];
    final fastest = speeds.reduce(math.max), slowest = speeds.reduce(math.min);
    final best = speeds.indexOf(fastest);
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    const tabular = [ui.FontFeature.tabularFigures()];
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      child: Ltr(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: SectionLabel(t.routeSplits)),
            Text(stats.ride ? stats.speedUnit.toUpperCase() : t.routePaceCaps, style: kickerStyle(gc)),
          ]),
          const SizedBox(height: 10),
          for (final (i, r) in rows.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(children: [
                SizedBox(
                  width: 40,
                  child: Text(r.$1,
                      style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textTertiary).copyWith(fontFeatures: tabular)),
                ),
                Expanded(
                  child: LayoutBuilder(builder: (context, c) {
                    final f = fastest - slowest < 1e-9 ? 1.0 : 0.38 + 0.62 * (speeds[i] - slowest) / (fastest - slowest);
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: still ? f : 0, end: f),
                        duration: Duration(milliseconds: 520 + math.min(i, 8) * 40),
                        curve: Curves.easeOutCubic,
                        builder: (_, v, _) => Container(
                          width: c.maxWidth * v,
                          height: 6,
                          decoration: BoxDecoration(
                            color: i == best ? gc.text : gc.text.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(width: 14),
                SizedBox(
                  width: 74,
                  child: Text(
                    stats.paceOf(r.$2, r.$3).split(' ').first,
                    textAlign: TextAlign.right,
                    style: AppTheme.f(14, weight: FontWeight.w800, color: i == best ? gc.text : gc.textSecondary)
                        .copyWith(fontFeatures: tabular),
                  ),
                ),
              ]),
            ),
        ]),
      ),
    );
  }
}

int? routeBestOver(List<int> splits, int km) {
  if (km <= 0 || splits.length < km) return null;
  var run = 0;
  for (var i = 0; i < km; i++) {
    run += splits[i];
  }
  var best = run;
  for (var i = km; i < splits.length; i++) {
    run += splits[i] - splits[i - km];
    if (run < best) best = run;
  }
  return best;
}

class RouteBestsCard extends StatelessWidget {
  const RouteBestsCard({super.key, required this.session});

  final LoggedSession session;

  static List<int> _marks(bool ride) => ride ? const [5, 20, 40] : const [1, 5, 10];

  static bool shows(LoggedSession s) {
    final r = s.route;
    if (r == null || !fit.routesOn || r.kmSplits.isEmpty) return false;
    return routeBestOver(r.kmSplits, _marks(RouteStats.of(s).ride).first) != null;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stats = RouteStats.of(session);
    final id = stats.exercise?.id;
    final others = [
      for (final s in fit.sessions)
        if (s != session && s.route != null && RouteStats.of(s).exercise?.id == id) s,
    ];
    const tabular = [ui.FontFeature.tabularFigures()];
    final rows = <Widget>[];

    Widget row(String label, String value, String? best, bool record) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(children: [
            SizedBox(
              width: 74,
              child: Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
            ),
            Expanded(
              child: Text(value,
                  style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: tabular)),
            ),
            if (record)
              Container(
                padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 9, 4),
                decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(100)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(PhosphorIconsFill.trophy, size: 11, color: gc.accent),
                  const SizedBox(width: 4),
                  Text(t.routeRecord, style: AppTheme.f(11.5, weight: FontWeight.w800, color: gc.accent)),
                ]),
              )
            else if (best != null)
              Text(t.routeYourBest(best),
                  style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary).copyWith(fontFeatures: tabular)),
          ]),
        );

    for (final km in _marks(stats.ride)) {
      final mine = routeBestOver(session.route!.kmSplits, km);
      if (mine == null) continue;
      int? best;
      for (final s in others) {
        final v = routeBestOver(s.route!.kmSplits, km);
        if (v != null && (best == null || v < best)) best = v;
      }
      final record = best != null && mine < best;
      rows.add(row('$km km', routeClock(mine), best == null ? null : routeClock(best), record));
    }
    var longest = 0.0;
    for (final s in others) {
      longest = math.max(longest, RouteStats.of(s).shown);
    }
    rows.add(row(
      t.routeLongest,
      '${stats.distance} ${stats.unit}',
      longest > 0 ? '${fmt((longest * 100).round() / 100)} ${stats.unit}' : null,
      longest > 0 && stats.shown > longest + 0.005,
    ));

    return SoftCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Ltr(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionLabel(t.routeBestsCaps),
          const SizedBox(height: 6),
          ...rows,
        ]),
      ),
    );
  }
}
