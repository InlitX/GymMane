import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

class FairyLights extends StatefulWidget {
  const FairyLights({super.key, required this.child, this.spans = 3, this.sag = 18, this.top = -6, this.items = 0, this.itemWidth = 66});

  final Widget child;
  final int spans;
  final double sag;
  final double top;
  final int items;
  final double itemWidth;

  static Future<void> warm() => _FairyLightsState._load();

  @override
  State<FairyLights> createState() => _FairyLightsState();
}

class _Bulb {
  _Bulb(this.node, this.image, this.color, this.phase, this.speed);

  final int node;
  final int image;
  final Color color;
  final double phase;
  final double speed;
  double angle = 0;
  double spin = 0;
}

class _Rope {
  _Rope(this.size, int spans, double sag, double top, int items, double itemWidth) {
    final r = math.Random(9);
    const per = 16;
    final w = size.width + 12;
    final seg = w / spans;
    for (var s = 0; s < spans; s++) {
      final a = Offset(-6 + s * seg, top + (s.isOdd ? 2 : 0));
      final b = Offset(-6 + (s + 1) * seg, top + (s.isEven ? 2 : 0));
      final drop = sag * (0.9 + r.nextDouble() * 0.2);
      for (var k = (s == 0 ? 0 : 1); k <= per; k++) {
        final u = k / per;
        final p = Offset.lerp(a, b, u)! + Offset(0, drop * 4 * u * (1 - u));
        pos.add(p);
        prev.add(p);
        pinned.add(k == 0 || k == per);
      }
      final chord = (b - a).distance;
      final length = chord + 8 * drop * drop / (3 * chord);
      for (var k = 0; k < per; k++) {
        rest.add(length / per);
      }
    }
    const order = [0, 1, 3, 2, 4, 5, 1, 0, 3, 5, 2, 4];
    var c = 0;
    final nodes = <int>[];
    if (items > 0) {
      final fits = items * itemWidth + (items - 1) * 12 <= size.width;
      final xs = <double>[];
      if (fits) {
        final gap = (size.width - items * itemWidth) / (items + 1);
        for (var g = 0; g <= items; g++) {
          xs.add(gap / 2 + g * (gap + itemWidth));
        }
      } else {
        for (var x = itemWidth + 6; x < size.width - 6; x += itemWidth + 12) {
          xs.add(x);
        }
      }
      while (xs.length < 6) {
        final all = [0.0, ...xs..sort(), size.width];
        var at = 0;
        for (var i = 1; i < all.length - 1; i++) {
          if (all[i + 1] - all[i] > all[at + 1] - all[at]) at = i;
        }
        final lo = all[at], hi = all[at + 1];
        xs.add(lo == 0 ? hi * 0.42 : hi == size.width ? lo + (hi - lo) * 0.58 : (lo + hi) / 2);
      }
      if (xs.every((x) => x > 30)) xs.add(6);
      for (final x in xs) {
        var best = -1;
        for (var i = 0; i < pos.length; i++) {
          if (pinned[i] || nodes.contains(i)) continue;
          if (best < 0 || (pos[i].dx - x).abs() < (pos[best].dx - x).abs()) best = i;
        }
        if (best >= 0) nodes.add(best);
      }
    } else {
      for (var s = 0; s < spans; s++) {
        for (final k in const [3, 7, 11, 14]) {
          nodes.add(s * per + k);
        }
      }
    }
    {
      for (final node in nodes) {
        final img = order[c++ % order.length];
        bulbs.add(_Bulb(node, img, _FairyLightsState.colors[img], r.nextDouble() * math.pi * 2, 0.5 + r.nextDouble() * 0.8)
          ..angle = (r.nextDouble() - 0.5) * 0.3);
      }
    }
  }

  final Size size;
  final List<Offset> pos = [];
  final List<Offset> prev = [];
  final List<bool> pinned = [];
  final List<double> rest = [];
  final List<_Bulb> bulbs = [];
  double energy = 1;

  void step(double dt) {
    const gravity = Offset(0, 900);
    final damp = math.pow(0.08, dt).toDouble();
    energy = 0;
    for (var i = 0; i < pos.length; i++) {
      if (pinned[i]) continue;
      final v = (pos[i] - prev[i]) * damp;
      prev[i] = pos[i];
      pos[i] = pos[i] + v + gravity * dt * dt;
      energy += v.distanceSquared;
    }
    for (var it = 0; it < 14; it++) {
      for (var i = 0; i < pos.length - 1; i++) {
        final d = pos[i + 1] - pos[i];
        final len = d.distance;
        if (len == 0) continue;
        final diff = (len - rest[i]) / len;
        final a = pinned[i], b = pinned[i + 1];
        if (a && b) continue;
        if (a) {
          pos[i + 1] -= d * diff;
        } else if (b) {
          pos[i] += d * diff;
        } else {
          pos[i] += d * (diff * 0.5);
          pos[i + 1] -= d * (diff * 0.5);
        }
      }
    }
    for (final b in bulbs) {
      final accel = (pos[b.node] - prev[b.node]).dx / math.max(dt, 1e-3);
      b.spin += (-30 * math.sin(b.angle) - accel * 0.9 * math.cos(b.angle)) * dt;
      b.spin *= math.pow(0.25, dt).toDouble();
      b.angle += b.spin * dt;
      if (b.angle.abs() > 1.25) {
        b.angle = 1.25 * b.angle.sign;
        b.spin *= -0.35;
      }
      energy += b.spin * b.spin * 0.01;
    }
  }

  void push(Offset p, Offset delta) {
    for (var i = 0; i < pos.length; i++) {
      if (pinned[i]) continue;
      final d = (pos[i] - p).distance;
      if (d > 26) continue;
      pos[i] += Offset(delta.dx * 0.7, delta.dy * 0.45) * (1 - d / 26);
    }
  }

  bool hit(Offset p, Offset delta) {
    var any = false;
    for (final b in bulbs) {
      final tip = pos[b.node] + Offset(-math.sin(b.angle), math.cos(b.angle)) * 11;
      if ((tip - p).distance < 16) {
        b.spin += (delta.dx * 0.8).clamp(-9.0, 9.0);
        any = true;
      }
    }
    return any;
  }
}

class _FairyLightsState extends State<FairyLights> with SingleTickerProviderStateMixin {
  static const colors = [
    Color(0xFFFFB75E),
    Color(0xFFFF4A35),
    Color(0xFFFF8A2A),
    Color(0xFF3BD46A),
    Color(0xFF4F8DFF),
    Color(0xFFFF6E8F),
  ];
  static const _names = ['warm', 'red', 'amber', 'green', 'blue', 'pink'];
  static List<ui.Image>? _images;
  static Future<void>? _loading;

  late final Ticker _ticker = createTicker(_tick);
  _Rope? _rope;
  Duration _last = Duration.zero;
  double _t = 0;
  Offset? _finger;
  int _buzz = 0;
  bool _still = false;

  static Future<void> _load() async {
    final out = <ui.Image>[];
    for (final n in _names) {
      final data = await rootBundle.load('assets/seasonal/bulb_$n.webp');
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      out.add((await codec.getNextFrame()).image);
      codec.dispose();
    }
    _images = out;
  }

  static Future<void> warm() => _loading ??= _load();

  @override
  void initState() {
    super.initState();
    if (_images == null) {
      warm().then((_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _wake();
  }

  void _wake() {
    if (!_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    }
  }

  void _tick(Duration now) {
    final dt = _last == Duration.zero ? 1 / 60 : ((now - _last).inMicroseconds / 1e6).clamp(0.0, 1 / 30);
    _last = now;
    _t += dt;
    final rope = _rope;
    if (rope == null) return;
    rope.step(dt / 2);
    rope.step(dt / 2);
    setState(() {});
    if (_still && rope.energy < 0.0004 && _finger == null) _ticker.stop();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _move(Offset p) {
    final rope = _rope;
    final last = _finger;
    _finger = p;
    if (rope == null || last == null) return;
    final delta = p - last;
    rope.push(p, delta);
    if (rope.hit(p, delta)) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now - _buzz > 90) {
        _buzz = now;
        HapticFeedback.selectionClick();
      }
    }
    _wake();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) => _finger = e.localPosition,
      onPointerMove: (e) => _move(e.localPosition),
      onPointerUp: (_) => _finger = null,
      onPointerCancel: (_) => _finger = null,
      child: LayoutBuilder(builder: (context, box) {
        final size = Size(box.maxWidth, box.maxHeight);
        if (_rope?.size != size) _rope = _Rope(size, widget.spans, widget.sag, widget.top, widget.items, widget.itemWidth);
        return Stack(clipBehavior: Clip.none, children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _LightsPainter(_rope!, _images, _t, _still)),
            ),
          ),
        ]);
      }),
    );
  }
}

class _LightsPainter extends CustomPainter {
  _LightsPainter(this.rope, this.images, this.t, this.still);

  final _Rope rope;
  final List<ui.Image>? images;
  final double t;
  final bool still;

  static const _h = 21.0;

  double _lit(_Bulb b) {
    if (still) return 0.9;
    final w = math.sin(t * b.speed * 1.3 + b.phase) * 0.5 + 0.5;
    return 0.72 + 0.28 * w * w;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final imgs = images;
    for (final b in rope.bulbs) {
      final lit = _lit(b);
      final dir = Offset(-math.sin(b.angle), math.cos(b.angle));
      final c = rope.pos[b.node] + dir * (_h * 0.62);
      canvas.drawCircle(
        c,
        30,
        Paint()
          ..shader = ui.Gradient.radial(c, 30, [
            b.color.withValues(alpha: 0.34 * lit),
            b.color.withValues(alpha: 0.12 * lit),
            b.color.withValues(alpha: 0),
          ], const [0, 0.38, 1]),
      );
    }
    final wire = Path()..moveTo(rope.pos.first.dx, rope.pos.first.dy);
    for (var i = 1; i < rope.pos.length - 1; i++) {
      final m = Offset.lerp(rope.pos[i], rope.pos[i + 1], 0.5)!;
      wire.quadraticBezierTo(rope.pos[i].dx, rope.pos[i].dy, m.dx, m.dy);
    }
    wire.lineTo(rope.pos.last.dx, rope.pos.last.dy);
    canvas.drawPath(
      wire.shift(const Offset(0, 2.2)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0x55000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.6),
    );
    canvas.drawPath(
      wire,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFF15201A),
    );
    canvas.drawPath(
      wire.shift(const Offset(0, -0.45)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5
        ..color = const Color(0x40B8D0BF),
    );
    if (imgs == null) return;
    for (final b in rope.bulbs) {
      final img = imgs[b.image];
      final lit = _lit(b);
      final w = _h * img.width / img.height;
      final p = rope.pos[b.node];
      canvas.save();
      canvas.translate(p.dx, p.dy);
      canvas.rotate(b.angle);
      canvas.drawCircle(
        const Offset(0, _h * 0.62),
        w * 0.9,
        Paint()
          ..shader = ui.Gradient.radial(const Offset(0, _h * 0.62), w * 0.9, [
            b.color.withValues(alpha: 0.5 * lit),
            b.color.withValues(alpha: 0),
          ]),
      );
      final v = (255 * (0.68 + 0.32 * lit)).round();
      canvas.drawImageRect(
        img,
        Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble()),
        Rect.fromLTWH(-w / 2, -1, w, _h),
        Paint()
          ..filterQuality = FilterQuality.medium
          ..colorFilter = ColorFilter.mode(Color.fromRGBO(v, v, v, 1), BlendMode.modulate),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_LightsPainter old) => true;
}
