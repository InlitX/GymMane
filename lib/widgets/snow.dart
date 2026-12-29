import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

bool _day(BuildContext context) => Theme.of(context).brightness == Brightness.light;

class FlakeSprites {
  FlakeSprites._();

  static const cell = 48.0;
  static const count = 8;
  static ui.Image? _atlas;
  static ui.Image? _dayAtlas;

  static ui.Image get atlas => _atlas ??= _build(false);

  static ui.Image get dayAtlas => _dayAtlas ??= _build(true);

  static Rect rect(int i) => Rect.fromLTWH(i * cell, 0, cell, cell);

  static ui.Image _build(bool day) {
    final rec = ui.PictureRecorder();
    final c = Canvas(rec);
    if (day) {
      _shapes(c, _shade);
      _shapes(c, _glint);
    } else {
      _shapes(c, _blob);
    }
    return rec.endRecording().toImageSync((cell * count).round(), cell.round());
  }

  static void _shapes(Canvas c, void Function(Canvas, Offset, double, double) blob) {
    final r = math.Random(5);
    for (var i = 0; i < count; i++) {
      final o = Offset(i * cell + cell / 2, cell / 2);
      if (i < 3) {
        blob(c, o, cell * (0.2 + i * 0.03), 1);
        continue;
      }
      final lobes = 3 + r.nextInt(4);
      for (var k = 0; k < lobes; k++) {
        final a = r.nextDouble() * math.pi * 2;
        final d = cell * (0.05 + r.nextDouble() * 0.11);
        blob(c, o + Offset(math.cos(a) * d, math.sin(a) * d), cell * (0.1 + r.nextDouble() * 0.09), 0.75 + r.nextDouble() * 0.25);
      }
      blob(c, o, cell * 0.14, 1);
    }
  }

  static void _shade(Canvas c, Offset o, double radius, double a) => _puff(c, o, radius * 1.3, const Color(0xFF9FB3C8));

  static void _glint(Canvas c, Offset o, double radius, double a) =>
      _puff(c, o - const Offset(cell * 0.02, cell * 0.03), radius * 0.85, const Color(0xFFD3DFEB));

  static void _puff(Canvas c, Offset o, double radius, Color tone) {
    c.drawCircle(
      o,
      radius,
      Paint()
        ..shader = ui.Gradient.radial(o, radius, [tone, tone, tone.withValues(alpha: 0)], const [0, 0.5, 1]),
    );
  }

  static void _blob(Canvas c, Offset o, double radius, double a) {
    c.drawCircle(
      o,
      radius,
      Paint()
        ..shader = ui.Gradient.radial(o, radius, [
          Colors.white.withValues(alpha: a),
          Colors.white.withValues(alpha: a * 0.92),
          Colors.white.withValues(alpha: 0),
        ], const [0, 0.55, 1]),
    );
  }
}

class SnowFlake {
  SnowFlake(this.x, this.y, this.depth, this.size, this.sprite, this.phase, this.spin, this.fall);

  double x, y;
  final int depth;
  final double size;
  final int sprite;
  final double phase;
  final double spin;
  final double fall;
  double angle = 0;
  double vx = 0, vy = 0;
  int kind = 0;
  double life = 1;

  bool get loose => kind != 0;
}

void relaxDrift(List<double> h, int from, int to, double slope) {
  if (h.isEmpty) return;
  final a = from.clamp(0, h.length - 1);
  final b = to.clamp(0, h.length - 1);
  for (var pass = 0; pass < 10; pass++) {
    for (var i = a; i < b; i++) {
      final d = h[i] - h[i + 1];
      if (d.abs() > slope) {
        final move = (d.abs() - slope) * 0.5;
        h[i] -= move * d.sign;
        h[i + 1] += move * d.sign;
      }
    }
  }
}

double plowDrift(List<double> h, double step, double px, double dx, double Function(double x) keep,
    void Function(int i, double amount, double dir, bool clump) emit, math.Random rand) {
  if (h.isEmpty) return 0;
  const r = 20.0;
  final n = h.length;
  final dir = dx.abs() < 0.6 ? 0.0 : dx.sign;
  final strength = dir == 0 ? 0.5 : (0.4 + dx.abs() / 9).clamp(0.4, 1.0);
  final i0 = math.max(0, ((px - r) / step).floor());
  final i1 = math.min(n - 1, ((px + r) / step).ceil());
  if (i0 > i1) return 0;
  var removed = 0.0;
  for (var i = i0; i <= i1; i++) {
    final x = i * step;
    final k = math.pow(math.cos(((x - px).abs() / r).clamp(0.0, 1.0) * math.pi / 2), 0.8).toDouble();
    final take = h[i] * k * strength;
    if (take <= 0) continue;
    h[i] -= take;
    removed += take;
    if (take > 0.3 && rand.nextDouble() < 0.55) emit(i, take * 0.5, dir == 0 ? (x < px ? -1 : 1) : dir, false);
  }
  if (removed < 0.05) return removed;
  final mid = (px / step).round().clamp(0, n - 1);
  if (dir == 0) {
    emit(mid, removed * 0.45, -1, true);
    emit(mid, removed * 0.45, 1, true);
  } else {
    final pushed = removed * 0.4;
    final front = px + dir * (r + 1);
    const spread = 7;
    var spilt = 0.0;
    var total = 0.0;
    for (var k = 0; k < spread; k++) {
      total += spread - k;
    }
    for (var k = 0; k < spread; k++) {
      final j = ((front / step).round() + dir.toInt() * k);
      final amt = pushed * (spread - k) / total;
      if (j < 0 || j >= n || keep(j * step) < 0.35) {
        spilt += amt;
      } else {
        h[j] += amt;
        final cap = 8.5 * keep(j * step);
        if (h[j] > cap) {
          spilt += h[j] - cap;
          h[j] = cap;
        }
      }
    }
    if (spilt > 0.3) {
      final edge = ((front / step).round()).clamp(0, n - 1);
      emit(edge, spilt, dir, true);
    }
    if (rand.nextDouble() < 0.4) emit(mid, removed * 0.38, dir, true);
  }
  relaxDrift(h, i0 - 16, i1 + 16, 0.55);
  final crumbled = slopeLimit(h, i0 - 40, i1 + 40, 0.85);
  for (final (i, amt) in crumbled) {
    if (amt > 0.35 && rand.nextDouble() < 0.5) emit(i, amt, dir == 0 ? 1 : dir, false);
  }
  return removed;
}

List<(int, double)> slopeLimit(List<double> h, int from, int to, double slope) {
  final out = <(int, double)>[];
  if (h.isEmpty) return out;
  final a = from.clamp(0, h.length - 1);
  final b = to.clamp(0, h.length - 1);
  final before = [for (var i = a; i <= b; i++) h[i]];
  for (var i = a + 1; i <= b; i++) {
    h[i] = math.min(h[i], h[i - 1] + slope);
  }
  for (var i = b - 1; i >= a; i--) {
    h[i] = math.min(h[i], h[i + 1] + slope);
  }
  var acc = 0.0;
  for (var i = a; i <= b; i++) {
    acc += before[i - a] - h[i];
    if (acc > 0.6) {
      out.add((i, acc));
      acc = 0;
    }
  }
  return out;
}

abstract class SnowCatcher {
  Rect? get catchRect;
  double catchTop(Rect r, double x);
  bool catchFlake(Rect r, double x, double amount);
}

abstract class SnowShakable {
  void shakeSpan(double from, double to, double dir);
}

double shakeDrift(List<double> h, double step, double width, double from, double to, double dir,
    double Function(double x) keep, void Function(int i, double amount, double dir, bool clump) emit, math.Random rand) {
  if (h.isEmpty || width <= 0) return 0;
  double at(double u) => dir > 0 ? -24 + u * (width + 48) : width + 24 - u * (width + 48);
  final a = at(from), b = at(to);
  final n = math.max(1, ((b - a).abs() / 7).ceil());
  var removed = 0.0;
  for (var k = 1; k <= n; k++) {
    removed += plowDrift(h, step, a + (b - a) * k / n, dir * 9, keep, emit, rand);
  }
  if (to >= 1) {
    for (var i = 0; i < h.length; i++) {
      if (h[i] > 0.05) {
        if (h[i] > 0.3) emit(i, h[i], dir, false);
        removed += h[i];
      }
      h[i] = 0;
    }
  }
  return removed;
}

class SnowController extends ChangeNotifier {
  final Set<SnowCatcher> catchers = {};

  SnowController() : _rand = math.Random();

  final math.Random _rand;
  final List<SnowFlake> flakes = [];
  Rect? bar;
  double width = 0, height = 0;
  Offset origin = Offset.zero;
  bool falling = true;
  bool still = false;
  int failures = 0;
  double _t = 0;
  double _spawn = 0;
  double _wave = -1;
  double _waveDir = 1;

  bool get shaking => _wave >= 0;

  void shake(double dir) {
    if (still || _wave >= 0) return;
    _wave = 0;
    _waveDir = dir < 0 ? -1 : 1;
    HapticFeedback.lightImpact();
  }

  void _shakeStep(double dt) {
    final from = _wave;
    _wave = math.min(1.0, _wave + dt / 0.42);
    for (final c in catchers.toList()) {
      if (c is SnowShakable) (c as SnowShakable).shakeSpan(from, _wave, _waveDir);
    }
    final b = bar;
    if (b != null && pile.isNotEmpty) {
      shakeDrift(pile, step, b.width, from, _wave, _waveDir, (x) => _flat(b.left + x),
          (i, amount, dir, clump) => burst(b.left + i * step, pileTop(i), amount, dir, clump, dir * 420), _rand);
    }
    if (_wave >= 1) _wave = -1;
  }
  List<double> pile = const [];
  static const step = 2.0;
  static const maxPile = 7.0;

  bool get idle => !falling && flakes.isEmpty && pile.every((h) => h <= 0.05);

  double wind(double t) => 9 * math.sin(t * 0.11) + 6 * math.sin(t * 0.37 + 1.3) + 3 * math.sin(t * 1.1 + 0.4);

  void setBar(Rect? r) {
    if (r == bar) return;
    final old = bar;
    bar = r;
    if (r == null) {
      pile = const [];
      return;
    }
    final n = (r.width / step).ceil() + 1;
    if (old == null || pile.length != n) pile = List.filled(n, 0.0);
  }

  double _surface(double x) {
    final b = bar!;
    final rad = b.height / 2;
    final dx = x < b.left + rad ? b.left + rad - x : (x > b.right - rad ? x - (b.right - rad) : 0.0);
    if (dx >= rad) return b.bottom;
    return b.top + rad - math.sqrt(rad * rad - dx * dx);
  }

  double _flat(double x) {
    final b = bar!;
    final rad = b.height / 2;
    final dx = x < b.left + rad ? b.left + rad - x : (x > b.right - rad ? x - (b.right - rad) : 0.0);
    return (1 - dx / (rad * 0.55)).clamp(0.0, 1.0);
  }

  double pileTop(int i) {
    final x = bar!.left + i * step;
    return _surface(x) - pile[i];
  }

  void _add() {
    final depth = _rand.nextDouble() < 0.5 ? 0 : (_rand.nextDouble() < 0.82 ? 1 : 2);
    final size = switch (depth) {
      0 => 1.6 + _rand.nextDouble() * 1.4,
      1 => 2.6 + _rand.nextDouble() * 2.6,
      _ => 6.0 + _rand.nextDouble() * 4.0,
    };
    final sprite = size < 3.2 ? _rand.nextInt(3) : 3 + _rand.nextInt(FlakeSprites.count - 3);
    final fall = switch (depth) { 0 => 26.0, 1 => 44.0, _ => 78.0 } * (0.8 + _rand.nextDouble() * 0.4);
    flakes.add(SnowFlake(_rand.nextDouble() * (width + 80) - 40, -12, depth, size, sprite, _rand.nextDouble() * 6.3,
        (_rand.nextDouble() - 0.5) * 1.6, fall));
  }

  void tick(double dt) {
    _t += dt;
    if (falling) {
      _spawn += dt * (width / 400 * 15);
      while (_spawn >= 1 && flakes.length < 150) {
        _spawn -= 1;
        _add();
      }
      _spawn = math.min(_spawn, 1);
    }
    if (_wave >= 0) _shakeStep(dt);
    final w = wind(_t);
    final b = bar;
    final nets = [
      for (final c in catchers)
        if (c.catchRect case final r?) (c, r.shift(-origin))
    ];
    final count = flakes.length;
    for (var n = 0; n < count; n++) {
      final f = flakes[n];
      f.angle += f.spin * dt;
      if (f.kind == 1) {
        f.vy += 980 * dt;
        f.vx *= math.exp(-0.9 * dt);
        f.x += f.vx * dt;
        f.y += f.vy * dt;
        f.life -= dt * 0.55;
        continue;
      }
      if (f.kind == 2) {
        final drag = math.exp(-3.6 * dt);
        f.vx = f.vx * drag + w * 0.6 * dt;
        f.vy = f.vy * drag + 70 * dt;
        f.x += f.vx * dt;
        f.y += f.vy * dt;
        f.life -= dt * 0.75;
        continue;
      }
      final depthK = 0.45 + f.depth * 0.35;
      f.x += (w * depthK + math.sin(_t * (0.9 + f.size * 0.05) + f.phase) * 9 * depthK) * dt;
      f.y += f.fall * dt;
      if (f.depth >= 1 && nets.isNotEmpty) {
        for (final (c, r) in nets) {
          if (f.x <= r.left || f.x >= r.right || f.y < r.top - 12 || f.y > r.top + 16) continue;
          if (f.y >= c.catchTop(r, f.x) - f.size * 0.3 && c.catchFlake(r, f.x, math.min(f.size, 4.2) * 0.62)) {
            f.life = 0;
            break;
          }
        }
        if (f.life <= 0) continue;
      }
      if (b != null && f.depth >= 1 && f.x > b.left && f.x < b.right) {
        final i = ((f.x - b.left) / step).round().clamp(0, pile.length - 1);
        if (f.y >= pileTop(i) - f.size * 0.3 && f.y < b.top + 12) {
          _land(i, f);
          f.life = 0;
        }
      }
    }
    if (b != null) _settle(dt);
    final floor = math.max(height, 400.0) + 20;
    final side = math.max(width, 200.0) + 60;
    flakes.removeWhere((f) => f.life <= 0 || !f.x.isFinite || !f.y.isFinite || f.y > floor || f.y < -400 || f.x < -60 || f.x > side);
    notifyListeners();
  }

  void _land(int i, SnowFlake f) {
    final amount = math.min(f.size, 4.2) * 0.42;
    for (var k = -2; k <= 2; k++) {
      final j = i + k;
      if (j < 0 || j >= pile.length) continue;
      pile[j] += amount * (k == 0 ? 0.4 : (k.abs() == 1 ? 0.2 : 0.1));
    }
  }

  void _settle(double dt) {
    final b = bar!;
    for (var i = 0; i < pile.length; i++) {
      final x = b.left + i * step;
      final cap = maxPile * _flat(x);
      if (pile[i] > cap) {
        final extra = pile[i] - cap;
        pile[i] = cap;
        final out = x < b.center.dx ? -1 : 1;
        final j = i + out;
        if (j >= 0 && j < pile.length && _flat(b.left + j * step) > 0) {
          pile[j] += extra;
        } else if (extra > 0.4 && flakes.length < 190) {
          _shed(x, _surface(x) - 1, out * (20 + _rand.nextDouble() * 30), 0);
        }
      }
    }
    for (var pass = 0; pass < 2; pass++) {
      for (var i = 1; i < pile.length - 1; i++) {
        final d = pile[i] - pile[i + 1];
        if (d.abs() > 1.4) {
          final move = (d.abs() - 1.4) * 0.3;
          pile[i] -= move * d.sign;
          pile[i + 1] += move * d.sign;
        }
      }
    }
  }

  void rest() {
    var changed = flakes.isNotEmpty;
    flakes.clear();
    final b = bar;
    if (b != null) {
      for (var i = 0; i < pile.length; i++) {
        final v = maxPile * _flat(b.left + i * step) * (0.62 + 0.14 * math.sin(i * 0.19) + 0.08 * math.sin(i * 0.47 + 1.1));
        if (pile[i] < v - 0.05) {
          pile[i] = v;
          changed = true;
        }
      }
    }
    if (changed) notifyListeners();
  }

  void shed(double x, double y, double vx, double vy) {
    if (flakes.length > 230) return;
    _shed(x, y, vx, vy);
  }

  int _buzz = 0;

  void buzz() {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - _buzz < 60) return;
    _buzz = now;
    HapticFeedback.selectionClick();
  }

  void burst(double x, double y, double amount, double dir, bool clump, double push) {
    if (flakes.length > 320) return;
    if (clump) {
      var left = amount;
      while (left > 0.25 && flakes.length < 320) {
        final piece = math.min(left, 0.8 + _rand.nextDouble() * 2.4);
        left -= piece;
        final size = (1.6 + piece * 1.1).clamp(1.6, 4.6);
        flakes.add(SnowFlake(x + (_rand.nextDouble() - 0.5) * 6, y - _rand.nextDouble() * 3, 1, size,
            3 + _rand.nextInt(FlakeSprites.count - 3), 0, (_rand.nextDouble() - 0.5) * 9, 0)
          ..kind = 1
          ..vx = dir * (50 + _rand.nextDouble() * 110) + push * 0.45 + (_rand.nextDouble() - 0.5) * 50
          ..vy = -(70 + _rand.nextDouble() * 150));
      }
    }
    final dust = (amount * (clump ? 2.0 : 3.2)).clamp(1.0, 7.0).round();
    for (var k = 0; k < dust && flakes.length < 320; k++) {
      flakes.add(SnowFlake(x + (_rand.nextDouble() - 0.5) * 8, y - _rand.nextDouble() * 2, 0,
          0.8 + _rand.nextDouble() * 1.1, _rand.nextInt(3), 0, (_rand.nextDouble() - 0.5) * 3, 0)
        ..kind = 2
        ..vx = dir * (30 + _rand.nextDouble() * 140) + push * 0.3 + (_rand.nextDouble() - 0.5) * 90
        ..vy = -(30 + _rand.nextDouble() * 130));
    }
  }

  void _shed(double x, double y, double vx, double vy) {
    final f = SnowFlake(x, y, 1, 1.6 + _rand.nextDouble() * 1.6, _rand.nextInt(3), 0, (_rand.nextDouble() - 0.5) * 4, 0)
      ..kind = 1
      ..vx = vx
      ..vy = vy;
    flakes.add(f);
  }

  void sweep(Offset global, double dx) {
    final p = global - origin;
    final b = bar;
    if (still || b == null || pile.isEmpty) return;
    if (p.dy < b.top - 38 || p.dy > b.top + 26) return;
    final removed = plowDrift(pile, step, p.dx - b.left, dx, (x) => _flat(b.left + x),
        (i, amount, dir, clump) => burst(b.left + i * step, pileTop(i), amount, dir, clump, dx * 60), _rand);
    if (removed > 0.4) buzz();
    if (removed > 0) notifyListeners();
  }
}

class SnowLayer extends StatefulWidget {
  const SnowLayer({super.key, required this.active, this.still = false, required this.bar, required this.front});

  final bool active;
  final bool still;
  final Rect? bar;
  final bool front;

  @override
  State<SnowLayer> createState() => SnowLayerState();
}

class SnowLayerState extends State<SnowLayer> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  static final SnowController controller = SnowController();
  static const _shakes = MethodChannel('gymmane/shake');
  bool _listening = false;

  void _listen(bool on) {
    if (on == _listening || kIsWeb || (defaultTargetPlatform != TargetPlatform.android && defaultTargetPlatform != TargetPlatform.iOS)) return;
    _listening = on;
    if (on) {
      _shakes.setMethodCallHandler((call) async {
        if (call.method == 'shake' && mounted && widget.active) controller.shake(call.arguments is int && call.arguments < 0 ? -1 : 1);
        return null;
      });
    }
    _shakes.invokeMethod<bool>(on ? 'start' : 'stop').catchError((_) => false);
  }
  Ticker? _ticker;
  Duration _last = Duration.zero;
  bool _driver = false;
  final _clock = Stopwatch()..start();
  int _beat = 0;
  Timer? _watch;

  @override
  void initState() {
    super.initState();
    _driver = !widget.front;
    if (_driver) {
      _ticker = createTicker(_onTick);
      WidgetsBinding.instance.addObserver(this);
      _watch = Timer.periodic(const Duration(seconds: 1), (_) {
        if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) _sync();
      });
    }
    _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _sync(force: true);
    } else {
      _listen(false);
    }
  }

  @override
  void didUpdateWidget(SnowLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync({bool force = false}) {
    if (!_driver || !mounted) return;
    controller.still = widget.active && widget.still;
    controller.falling = widget.active && !widget.still;
    controller.setBar(widget.active ? widget.bar : null);
    _listen(controller.falling && WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused);
    final ticker = _ticker!;
    if (controller.still) {
      if (ticker.isActive) ticker.stop();
      controller.rest();
      return;
    }
    final want = widget.active || !controller.idle;
    if (want && ticker.isActive && !ticker.muted && (force || _clock.elapsedMilliseconds - _beat > 500)) ticker.stop();
    if (want && !ticker.isActive) {
      _last = Duration.zero;
      _beat = _clock.elapsedMilliseconds;
      ticker.start();
    }
  }

  void _onTick(Duration now) {
    final passed = now - _last;
    if (_last > Duration.zero && passed > Duration.zero && passed < const Duration(milliseconds: 14)) return;
    var dt = _last == Duration.zero ? 0.016 : (now - _last).inMicroseconds / 1e6;
    if (dt <= 0 || dt > 0.25) dt = 0.016;
    _last = now;
    _beat = _clock.elapsedMilliseconds;
    final box = context.findRenderObject() as RenderBox?;
    if (box != null && box.hasSize && box.attached) {
      controller.width = box.size.width;
      controller.height = box.size.height;
      controller.origin = box.localToGlobal(Offset.zero);
    }
    try {
      controller.tick(math.min(dt, 0.05));
    } catch (_) {
      controller.failures++;
      controller.flakes.clear();
    }
    if (!widget.active && controller.idle) _ticker?.stop();
  }

  @override
  void dispose() {
    _listen(false);
    _watch?.cancel();
    if (_driver) WidgetsBinding.instance.removeObserver(this);
    _ticker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      if (_driver) {
        controller.width = box.maxWidth;
        controller.height = box.maxHeight;
      }
      return RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _SnowPainter(controller, widget.front, _day(context)),
        ),
      );
    });
  }
}

class SnowSweeper extends StatelessWidget {
  const SnowSweeper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    Offset? last;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) {
        last = e.position;
        SnowLayerState.controller.sweep(e.position, 0);
      },
      onPointerMove: (e) {
        final dx = last == null ? 0.0 : e.position.dx - last!.dx;
        last = e.position;
        SnowLayerState.controller.sweep(e.position, dx);
      },
      child: child,
    );
  }
}

class _SnowPainter extends CustomPainter {
  _SnowPainter(this.c, this.front, this.day) : super(repaint: c);

  final SnowController c;
  final bool front;
  final bool day;

  @override
  void paint(Canvas canvas, Size size) {
    final atlas = day ? FlakeSprites.dayAtlas : FlakeSprites.atlas;
    final xf = <RSTransform>[];
    final rects = <Rect>[];
    final colors = <Color>[];
    for (final f in c.flakes) {
      final near = f.depth == 2;
      if (near != front && !f.loose) continue;
      if (f.loose && !front) continue;
      final scale = f.size * 2 / FlakeSprites.cell;
      xf.add(RSTransform.fromComponents(
        rotation: f.angle,
        scale: scale,
        anchorX: FlakeSprites.cell / 2,
        anchorY: FlakeSprites.cell / 2,
        translateX: f.x,
        translateY: f.y,
      ));
      rects.add(FlakeSprites.rect(f.sprite));
      final a = switch (f.depth) { 0 => day ? 0.7 : 0.5, 1 => 0.92, _ => day ? 0.85 : 0.7 } * f.life.clamp(0.0, 1.0);
      colors.add(Color.fromRGBO(255, 255, 255, a));
    }
    if (xf.isNotEmpty) {
      canvas.drawAtlas(atlas, xf, rects, colors, BlendMode.modulate, null, Paint()..filterQuality = FilterQuality.medium);
    }
    if (front && c.bar != null && c.pile.isNotEmpty) _pile(canvas);
  }

  void _pile(Canvas canvas) {
    final b = c.bar!;
    var any = false;
    for (final h in c.pile) {
      if (h > 0.15) {
        any = true;
        break;
      }
    }
    if (!any) return;
    final top = Path();
    final n = c.pile.length;
    double surf(int i) => c.pileTop(i) + c.pile[i];
    double bump(int i) => c.pile[i] > 0.3 ? math.sin(i * 1.7) * 0.25 + math.sin(i * 0.53) * 0.35 : 0.0;
    var i = 0;
    while (i < n) {
      if (c.pile[i] <= 0.15) {
        i++;
        continue;
      }
      final start = i;
      while (i < n && c.pile[i] > 0.15) {
        i++;
      }
      final end = i - 1;
      top.moveTo(b.left + start * SnowController.step, surf(start) + 0.6);
      for (var j = start; j <= end; j++) {
        top.lineTo(b.left + j * SnowController.step, c.pileTop(j) - bump(j));
      }
      for (var j = end; j >= start; j--) {
        top.lineTo(b.left + j * SnowController.step, surf(j) + 0.6);
      }
      top.close();
    }
    final bounds = Rect.fromLTRB(b.left, b.top - SnowController.maxPile - 2, b.right, b.top + 6);
    canvas.drawPath(
      top.shift(Offset(0, day ? -0.4 : 1.2)),
      Paint()
        ..color = day ? const Color(0x59485C72) : const Color(0x33000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
    );
    canvas.drawPath(
      top,
      Paint()
        ..shader = ui.Gradient.linear(bounds.topCenter, bounds.bottomCenter, [
          day ? const Color(0xFFCBDAE8) : const Color(0xFFFFFFFF),
          day ? const Color(0xFFEAF1F8) : const Color(0xFFF3F6FA),
          day ? const Color(0xFFFFFFFF) : const Color(0xFFC9D3DE),
        ], const [0, 0.55, 1]),
    );
    final rim = Path();
    var open = false;
    for (var i = 0; i < n; i++) {
      final h = c.pile[i];
      final x = b.left + i * SnowController.step;
      if (h > 0.5) {
        final y = c.pileTop(i) - (math.sin(i * 1.7) * 0.25 + math.sin(i * 0.53) * 0.35) + 0.5;
        open ? rim.lineTo(x, y) : rim.moveTo(x, y);
        open = true;
      } else {
        open = false;
      }
    }
    canvas.drawPath(
      rim,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = day ? const Color(0xB3A6BACE) : const Color(0xCCFFFFFF),
    );
  }

  @override
  bool shouldRepaint(_SnowPainter old) => old.day != day;
}

class SnowCap extends StatefulWidget {
  const SnowCap({super.key, required this.child, this.radius = 22, this.seed = 1, this.from = 0, this.to = 1, this.depth = 1});

  final Widget child;
  final double radius;
  final int seed;
  final double from;
  final double to;
  final double depth;

  @override
  State<SnowCap> createState() => _SnowCapState();
}

class _CapSnow {
  _CapSnow(this.target) : h = List.filled(target.length, 0.0);

  final List<double> target;
  final List<double> h;

  double room(int i) => target[i] * 1.12 + 0.15 - h[i];
}

class _SnowCapState extends State<SnowCap> implements SnowCatcher, SnowShakable {
  static const step = 2.0;
  static final Map<(int, int), _CapSnow> _store = {};
  final _repaint = ValueNotifier(0);
  _CapSnow? _snow;
  double _w = 0;
  Offset? _last;
  bool _shown = true;

  List<double> get _h => _snow?.h ?? const [];

  void _shape(double w) {
    if (w == _w) return;
    _w = w;
    final key = (widget.seed, w.round());
    if (_store.length > 48 && !_store.containsKey(key)) _store.clear();
    _snow = _store[key] ??= _CapSnow(_target(w));
  }

  List<double> _target(double w) {
    final r = math.Random(widget.seed);
    final n = (w / step).ceil() + 1;
    final mounds = [
      for (var k = 0; k < 7 + r.nextInt(4); k++) (r.nextDouble() * w, 10 + r.nextDouble() * 46, 1.2 + r.nextDouble() * 3.4)
    ];
    final gaps = [for (var k = 0; k < 2; k++) (r.nextDouble() * w, 8 + r.nextDouble() * 22)];
    final h = List.generate(n, (i) {
      final x = i * step;
      var v = 2.6 + math.sin(x * 0.21 + widget.seed) * 0.35 + math.sin(x * 0.53 + widget.seed * 2) * 0.22;
      for (final (c, s, a) in mounds) {
        v += a * math.exp(-math.pow((x - c) / s, 2).toDouble());
      }
      for (final (c, s) in gaps) {
        v *= 1 - 0.85 * math.exp(-math.pow((x - c) / s, 2).toDouble());
      }
      final u = x / w;
      final fade = math.min(((u - widget.from) / 0.12).clamp(0.0, 1.0), ((widget.to - u) / 0.12).clamp(0.0, 1.0));
      return (math.max(v, 1.4) * widget.depth * (0.42 + 0.58 * fade)).clamp(0.0, 8.5);
    });
    relaxDrift(h, 0, n - 1, 0.45);
    return h;
  }

  @override
  void initState() {
    super.initState();
    SnowLayerState.controller.catchers.add(this);
  }

  @override
  void dispose() {
    SnowLayerState.controller.catchers.remove(this);
    _repaint.dispose();
    super.dispose();
  }

  @override
  Rect? get catchRect {
    if (!_shown || !mounted || _snow == null) return null;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  @override
  double catchTop(Rect r, double x) {
    final lx = x - r.left;
    final i = (lx / step).round().clamp(0, _h.length - 1);
    return r.top + _edge(lx) - _h[i] * _keep(lx);
  }

  @override
  bool catchFlake(Rect r, double x, double amount) {
    final snow = _snow!;
    final lx = x - r.left;
    final i = (lx / step).round().clamp(0, snow.h.length - 1);
    if (_keep(lx) < 0.3) return false;
    var landed = false;
    for (var k = -2; k <= 2; k++) {
      final j = i + k;
      if (j < 0 || j >= snow.h.length) continue;
      final add = math.min(amount * (k == 0 ? 0.4 : (k.abs() == 1 ? 0.2 : 0.1)), snow.room(j));
      if (add > 0) {
        snow.h[j] += add;
        landed = true;
      }
    }
    if (landed) {
      relaxDrift(snow.h, i - 6, i + 6, 0.5);
      _repaint.value++;
    } else if (_rand.nextDouble() < 0.18) {
      SnowLayerState.controller.shed(x, catchTop(r, x) - 1, (_rand.nextBool() ? 1 : -1) * (14 + _rand.nextDouble() * 22), -18);
    }
    return true;
  }

  double _edge(double x) {
    final rad = widget.radius;
    final dx = x < rad ? rad - x : (x > _w - rad ? x - (_w - rad) : 0.0);
    if (dx >= rad) return rad;
    return rad - math.sqrt(rad * rad - dx * dx);
  }

  double _keep(double x) {
    final rad = widget.radius;
    final dx = x < rad ? rad - x : (x > _w - rad ? x - (_w - rad) : 0.0);
    return (1 - dx / (rad * 0.62)).clamp(0.0, 1.0);
  }

  void _sweep(Offset p, double dx) {
    final h = _h;
    if (SnowLayerState.controller.still || p.dy > 34 || p.dy < -28 || h.isEmpty) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;
    final c = SnowLayerState.controller;
    final removed = plowDrift(h, step, p.dx, dx, _keep, (i, amount, dir, clump) {
      final x = i * step;
      final g = box.localToGlobal(Offset(x, _edge(x) - h[i] * _keep(x))) - c.origin;
      c.burst(g.dx, g.dy, amount, dir, clump, dx * 60);
    }, _rand);
    if (removed > 0.4) c.buzz();
    if (removed > 0) _repaint.value++;
  }

  @override
  void shakeSpan(double from, double to, double dir) {
    final h = _h;
    if (!_shown || !mounted || h.isEmpty) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return;
    final c = SnowLayerState.controller;
    final removed = shakeDrift(h, step, _w, from, to, dir, _keep, (i, amount, d, clump) {
      final x = i * step;
      final g = box.localToGlobal(Offset(x, _edge(x) - h[i] * _keep(x))) - c.origin;
      c.burst(g.dx, g.dy, amount, d, clump, d * 420);
    }, _rand);
    if (removed > 0) _repaint.value++;
  }

  final _rand = math.Random();

  @override
  Widget build(BuildContext context) {
    _shown = TickerMode.valuesOf(context).enabled;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) {
        _last = e.localPosition;
        _sweep(e.localPosition, 0);
      },
      onPointerMove: (e) {
        final dx = _last == null ? 0.0 : e.localPosition.dx - _last!.dx;
        _last = e.localPosition;
        _sweep(e.localPosition, dx);
      },
      child: LayoutBuilder(builder: (context, box) {
        _shape(box.maxWidth);
        final snow = _snow;
        if (snow != null && (MediaQuery.maybeDisableAnimationsOf(context) ?? false)) {
          for (var i = 0; i < snow.h.length; i++) {
            snow.h[i] = math.max(snow.h[i], snow.target[i]);
          }
        }
        return Stack(clipBehavior: Clip.none, children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(painter: _CapPainter(_h, _edge, _keep, _day(context), _repaint)),
              ),
            ),
          ),
        ]);
      }),
    );
  }
}

class _CapPainter extends CustomPainter {
  _CapPainter(this.h, this.edge, this.keep, this.day, Listenable repaint) : super(repaint: repaint);

  final List<double> h;
  final double Function(double) edge;
  final double Function(double) keep;
  final bool day;

  @override
  void paint(Canvas canvas, Size size) {
    if (h.isEmpty) return;
    const step = _SnowCapState.step;
    final path = Path();
    var open = false;
    void close(int from, int to) {
      for (var j = to; j >= from; j--) {
        final x = j * step;
        path.lineTo(x, edge(x) + 0.8);
      }
      path.close();
    }

    var start = 0;
    for (var i = 0; i < h.length; i++) {
      final x = i * step;
      final v = h[i] * keep(x);
      if (v > 0.12) {
        final y = edge(x) - v;
        if (!open) {
          path.moveTo(x, edge(x) + 0.8);
          start = i;
          open = true;
        }
        path.lineTo(x, y);
      } else if (open) {
        close(start, i - 1);
        open = false;
      }
    }
    if (open) close(start, h.length - 1);
    canvas.drawPath(
      path.shift(Offset(0, day ? -0.4 : 1.4)),
      Paint()
        ..color = day ? const Color(0x66485C72) : const Color(0x40000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
    canvas.drawPath(
      path,
      Paint()
        ..shader = ui.Gradient.linear(const Offset(0, -7), const Offset(0, 3), [
          day ? const Color(0xFFC3D4E4) : const Color(0xFFFFFFFF),
          day ? const Color(0xFFEAF1F8) : const Color(0xFFF1F4F8),
          day ? const Color(0xFFFFFFFF) : const Color(0xFFC4CED9),
        ], const [0, 0.5, 1]),
    );
  }

  @override
  bool shouldRepaint(_CapPainter old) => true;
}
