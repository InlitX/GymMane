import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../state/fit_state.dart';
import 'snow.dart';

void celebrate(BuildContext context, {required List<Color> colors}) {
  HapticFeedback.heavyImpact();
  Timer(const Duration(milliseconds: 110), HapticFeedback.lightImpact);
  Timer(const Duration(milliseconds: 220), HapticFeedback.lightImpact);
  if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  late final OverlayEntry entry;
  final snow = fit.festive;
  entry = OverlayEntry(
    builder: (_) => IgnorePointer(
      child: snow
          ? Snowfall(color: colors.last, onDone: () => entry.remove())
          : Confetti(colors: colors, onDone: () => entry.remove()),
    ),
  );
  overlay.insert(entry);
}

class Confetti extends StatefulWidget {
  const Confetti({super.key, required this.colors, required this.onDone});

  final List<Color> colors;
  final VoidCallback onDone;

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
  )
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onDone();
    })
    ..forward();

  late final List<_Bit> _bits = _spawn();

  List<_Bit> _spawn() {
    final r = math.Random();
    final out = <_Bit>[];
    for (var side = 0; side < 2; side++) {
      for (var i = 0; i < 34; i++) {
        final angle = (62 + r.nextDouble() * 24) * math.pi / 180;
        final speed = 1250 + r.nextDouble() * 650;
        out.add(_Bit(
          left: side == 0,
          vx: math.cos(angle) * speed * (side == 0 ? 1 : -1),
          vy: -math.sin(angle) * speed,
          delay: r.nextDouble() * 0.12,
          color: widget.colors[r.nextInt(widget.colors.length)],
          shape: r.nextInt(3),
          size: 0.8 + r.nextDouble() * 0.5,
          spin: (r.nextDouble() - 0.5) * 9,
          flip: 5 + r.nextDouble() * 7,
          phase: r.nextDouble() * math.pi * 2,
          sway: 10 + r.nextDouble() * 22,
        ));
      }
    }
    return out;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _ConfettiPainter(_bits, _c),
      ),
    );
  }
}

class _Bit {
  _Bit({
    required this.left,
    required this.vx,
    required this.vy,
    required this.delay,
    required this.color,
    required this.shape,
    required this.size,
    required this.spin,
    required this.flip,
    required this.phase,
    required this.sway,
  });

  final bool left;
  final double vx, vy, delay, size, spin, flip, phase, sway;
  final Color color;
  final int shape;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.bits, this.anim) : super(repaint: anim);

  final List<_Bit> bits;
  final Animation<double> anim;

  static const _k = 2.7;
  static const _g = 760.0;

  @override
  void paint(Canvas canvas, Size size) {
    final total = anim.value * 3.4;
    final paint = Paint();
    for (final b in bits) {
      final t = total - b.delay;
      if (t <= 0) continue;
      final decay = (1 - math.exp(-_k * t)) / _k;
      final x0 = b.left ? -6.0 : size.width + 6;
      final y0 = size.height * 0.92;
      final settle = (t * 1.4).clamp(0.0, 1.0);
      final x = x0 + b.vx * decay + math.sin(t * 3.2 + b.phase) * b.sway * settle;
      final y = y0 + (_g / _k) * t + (b.vy - _g / _k) * decay;
      if (y > size.height + 30) continue;
      final fade = ((3.4 - total) / 0.9).clamp(0.0, 1.0);
      paint.color = b.color.withValues(alpha: b.color.a * 0.92 * fade);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(b.spin * t + b.phase);
      canvas.scale(1, math.cos(b.flip * t + b.phase));
      switch (b.shape) {
        case 0:
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: 8 * b.size, height: 5 * b.size),
              const Radius.circular(1.4),
            ),
            paint,
          );
        case 1:
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: 12 * b.size, height: 2.6 * b.size),
              const Radius.circular(1.3),
            ),
            paint,
          );
        default:
          canvas.drawCircle(Offset.zero, 2.8 * b.size, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => false;
}

class Snowfall extends StatefulWidget {
  const Snowfall({super.key, required this.color, required this.onDone});

  final Color color;
  final VoidCallback onDone;

  @override
  State<Snowfall> createState() => _SnowfallState();
}

class _SnowfallState extends State<Snowfall> with SingleTickerProviderStateMixin {
  static const _seconds = 4.6;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (_seconds * 1000).round()),
  )
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onDone();
    })
    ..forward();

  late final List<_Flake> _flakes = _spawn();

  List<_Flake> _spawn() {
    final r = math.Random();
    final out = <_Flake>[];
    void layer(int n, double depth) {
      for (var i = 0; i < n; i++) {
        out.add(_Flake(
          x: r.nextDouble(),
          y: r.nextDouble() < 0.4 ? r.nextDouble() * 0.55 : -0.04 - r.nextDouble() * 0.4,
          depth: depth,
          size: (0.75 + r.nextDouble() * 0.5),
          delay: r.nextDouble() * 0.7,
          phase: r.nextDouble() * math.pi * 2,
          sway: 0.6 + r.nextDouble() * 0.8,
          drift: (r.nextDouble() - 0.35) * 0.05,
        ));
      }
    }

    layer(60, 0);
    layer(34, 1);
    layer(10, 2);
    return out;
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _SnowPainter(_flakes, _c, widget.color),
      ),
    );
  }
}

class _Flake {
  _Flake({
    required this.x,
    required this.y,
    required this.depth,
    required this.size,
    required this.delay,
    required this.phase,
    required this.sway,
    required this.drift,
  });

  final double x, y, depth, size, delay, phase, sway, drift;
}

class _SnowPainter extends CustomPainter {
  _SnowPainter(this.flakes, this.anim, this.color) : super(repaint: anim);

  final List<_Flake> flakes;
  final Animation<double> anim;
  final Color color;

  bool get day => color.computeLuminance() < 0.5;

  static const _radius = [1.3, 2.4, 6.5];
  static const _speed = [0.2, 0.32, 0.5];
  static const _alpha = [0.5, 0.92, 0.6];

  @override
  void paint(Canvas canvas, Size size) {
    final total = anim.value * _SnowfallState._seconds;
    final fadeIn = (total / 0.5).clamp(0.0, 1.0);
    final fadeOut = ((_SnowfallState._seconds - total) / 1.3).clamp(0.0, 1.0);
    final glow = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          (day ? const Color(0xFFB9CCDF) : color).withValues(alpha: (day ? 0.12 : 0.07) * fadeIn * fadeOut),
          (day ? const Color(0xFFB9CCDF) : color).withValues(alpha: 0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height * 0.4));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height * 0.4), glow);
    final xf = <RSTransform>[];
    final rects = <Rect>[];
    final colors = <Color>[];
    for (var i = 0; i < flakes.length; i++) {
      final f = flakes[i];
      final t = total - f.delay;
      if (t <= 0) continue;
      final d = f.depth.toInt();
      final ease = 1 - math.exp(-t * 2.2);
      final y = (f.y + _speed[d] * (t - (1 - ease) * 0.35)) * size.height;
      if (y > size.height + 20) continue;
      final x = (f.x + f.drift * t) * size.width + math.sin(t * (1.1 + d * 0.25) + f.phase) * 14 * f.sway * (d + 1) * 0.5;
      final a = _alpha[d] * fadeIn * fadeOut * (t / 0.6).clamp(0.0, 1.0);
      final r = _radius[d] * f.size * 1.5;
      xf.add(RSTransform.fromComponents(
        rotation: f.phase + t * (f.sway - 0.5),
        scale: r * 2 / FlakeSprites.cell,
        anchorX: FlakeSprites.cell / 2,
        anchorY: FlakeSprites.cell / 2,
        translateX: x,
        translateY: y,
      ));
      rects.add(FlakeSprites.rect(r < 3.2 ? i % 3 : 3 + i % (FlakeSprites.count - 3)));
      colors.add((day ? const Color(0xFFFFFFFF) : color).withValues(alpha: a));
    }
    if (xf.isNotEmpty) {
      canvas.drawAtlas(day ? FlakeSprites.dayAtlas : FlakeSprites.atlas, xf, rects, colors, BlendMode.modulate, null, Paint()..filterQuality = FilterQuality.medium);
    }
  }

  @override
  bool shouldRepaint(_SnowPainter old) => false;
}
