import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

import 'glass.dart';

final _digitCells = <(TextStyle, double), double>{};

double digitCell(TextStyle style, TextScaler scaler) {
  if (_digitCells.length > 48) _digitCells.clear();
  return _digitCells.putIfAbsent((style, scaler.scale(100)), () {
    var widest = 0.0;
    for (var d = 0; d < 10; d++) {
      final p = TextPainter(
        text: TextSpan(text: '$d', style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
      )..layout();
      if (p.width > widest) widest = p.width;
      p.dispose();
    }
    return widest.ceilToDouble();
  });
}

const _tight = TextHeightBehavior(
  applyHeightToFirstAscent: false,
  applyHeightToLastDescent: false,
);

class RollingText extends StatefulWidget {
  const RollingText(
    this.text, {
    super.key,
    required this.style,
    this.countsDown,
    this.textAlign = TextAlign.left,
  });

  final String text;
  final TextStyle style;
  final bool? countsDown;
  final TextAlign textAlign;

  @override
  State<RollingText> createState() => _RollingTextState();
}

class _RollingTextState extends State<RollingText> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _reel = _Reel();
  Duration _last = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick);
    _reel.aim(widget.text, jump: true);
  }

  @override
  void didUpdateWidget(RollingText old) {
    super.didUpdateWidget(old);
    if (old.text == widget.text) return;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _reel.aim(widget.text, jump: still, countsDown: widget.countsDown);
    if (still || _ticker.isActive) return;
    _last = Duration.zero;
    _ticker.start();
  }

  void _tick(Duration now) {
    final dt = ((now - _last).inMicroseconds / 1e6).clamp(0.0, 1 / 30);
    _last = now;
    if (!_reel.step(dt)) _ticker.stop();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _reel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        label: widget.text,
        child: _Digits(
          reel: _reel,
          style: DefaultTextStyle.of(context).style.merge(widget.style),
          scaler: MediaQuery.textScalerOf(context),
          blur: blurEffects,
          side: switch (widget.textAlign) {
            TextAlign.right || TextAlign.end => 1,
            TextAlign.center => 0.5,
            _ => 0,
          },
        ),
      );
}

class _Glyph {
  _Glyph(this.char, this.at, this.goal);

  String char;
  double at;
  double goal;
  double speed = 0;

  bool get resting => at == goal && speed == 0;
  bool get leaving => goal != 0;
}

class _Slot {
  _Slot(this.char, this.show);

  String? char;
  double show;
  double wait = 0;
  String? next;
  bool due = false;
  final glyphs = <_Glyph>[];
}

class _Reel extends ChangeNotifier {
  static const _pull = 19.0;
  static const _damping = 0.7;
  static const _ripple = 0.022;

  final slots = <_Slot>[];
  double? _value;
  double _side = 1;

  static double? _read(String text) =>
      double.tryParse(text.replaceAll(RegExp('[,٫]'), '.').replaceAll(RegExp('[^0-9.]'), ''));

  void aim(String text, {required bool jump, bool? countsDown}) {
    final value = _read(text), was = _value;
    if (countsDown != null) {
      _side = countsDown ? -1 : 1;
    } else if (value != null && was != null && value != was) {
      _side = value > was ? 1 : -1;
    }
    _value = value;
    final chars = text.characters.toList().reversed.toList();
    if (jump) {
      slots
        ..clear()
        ..addAll([for (final c in chars) _Slot(c, 1)..glyphs.add(_Glyph(c, 0, 0))]);
      notifyListeners();
      return;
    }
    while (slots.length < chars.length) {
      slots.add(_Slot(null, 0));
    }
    var turn = 0;
    for (var i = slots.length - 1; i >= 0; i--) {
      final slot = slots[i];
      final char = i < chars.length ? chars[i] : null;
      if (slot.due) {
        slot.next = char;
        turn++;
      } else if (slot.char != char) {
        slot
          ..next = char
          ..due = true
          ..wait = turn++ * _ripple;
      }
    }
    notifyListeners();
  }

  void _swap(_Slot slot) {
    slot.due = false;
    final char = slot.next;
    if (slot.char == char) return;
    slot.char = char;
    final last = slot.glyphs.isEmpty || slot.glyphs.last.leaving ? null : slot.glyphs.last;
    if (last != null && char != null && last.at.abs() > 0.55) {
      last.char = char;
      return;
    }
    last?.goal = -_side;
    if (char != null) slot.glyphs.add(_Glyph(char, _side, 0));
  }

  bool step(double dt) {
    var moving = false;
    for (final slot in slots) {
      if (slot.due) {
        moving = true;
        slot.wait -= dt;
        if (slot.wait <= 0) _swap(slot);
      }
      for (final g in slot.glyphs) {
        if (g.resting) continue;
        moving = true;
        const parts = 4;
        for (var i = 0; i < parts; i++) {
          final push = _pull * _pull * (g.goal - g.at) - 2 * _damping * _pull * g.speed;
          g.speed += push * dt / parts;
          g.at += g.speed * dt / parts;
        }
        if ((g.at - g.goal).abs() < 0.004 && g.speed.abs() < 0.06) {
          g
            ..at = g.goal
            ..speed = 0;
        }
      }
      slot.glyphs.removeWhere((g) => g.leaving && g.at.abs() >= 0.97);
      final open = slot.char != null || slot.due && slot.next != null ? 1.0 : 0.0;
      if (slot.show != open) {
        moving = true;
        slot.show += (open - slot.show) * (1 - math.exp(-18 * dt));
        if ((slot.show - open).abs() < 0.01) slot.show = open;
      }
    }
    while (slots.isNotEmpty && slots.last.char == null && !slots.last.due && slots.last.show == 0) {
      slots.removeLast();
    }
    notifyListeners();
    return moving;
  }
}

class _Digits extends LeafRenderObjectWidget {
  const _Digits({required this.reel, required this.style, required this.scaler, required this.blur, required this.side});

  final _Reel reel;
  final TextStyle style;
  final TextScaler scaler;
  final bool blur;
  final double side;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderDigits(reel, style, scaler, blur, side);

  @override
  void updateRenderObject(BuildContext context, _RenderDigits render) => render.update(style, scaler, blur, side);
}

class _RenderDigits extends RenderBox {
  _RenderDigits(this.reel, this.style, this.scaler, this.blur, this.side);

  final _Reel reel;
  TextStyle style;
  TextScaler scaler;
  bool blur;
  double side;
  final _glyphs = <String, TextPainter>{};

  void update(TextStyle s, TextScaler k, bool b, double a) {
    if (s == style && k == scaler && b == blur && a == side) return;
    style = s;
    scaler = k;
    blur = b;
    side = a;
    _drop();
    markNeedsLayout();
  }

  void _drop() {
    for (final g in _glyphs.values) {
      g.dispose();
    }
    _glyphs.clear();
  }

  TextPainter _glyph(String c) => _glyphs[c] ??= TextPainter(
        text: TextSpan(text: c, style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        textHeightBehavior: _tight,
      )..layout();

  double get _line => scaler.scale(style.fontSize ?? 14) * (style.height ?? 1.2);

  double get _top => math.max(0, (_line - _glyph('0').height) / 2);

  double _wide(_Slot slot) {
    final c = slot.char ?? slot.next ?? slot.glyphs.lastOrNull?.char ?? '0';
    final number = c.length == 1 && c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57;
    return (number ? digitCell(style, scaler) : _glyph(c).width) * slot.show;
  }

  double get _width => reel.slots.fold(0.0, (a, s) => a + _wide(s));

  void _changed() {
    if (hasSize && (_width - size.width).abs() < 0.01) {
      markNeedsPaint();
    } else {
      markNeedsLayout();
    }
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    reel.addListener(_changed);
  }

  @override
  void detach() {
    reel.removeListener(_changed);
    super.detach();
  }

  @override
  void dispose() {
    _drop();
    super.dispose();
  }

  @override
  bool get isRepaintBoundary => true;

  @override
  double computeMinIntrinsicWidth(double height) => _width;

  @override
  double computeMaxIntrinsicWidth(double height) => _width;

  @override
  double computeMinIntrinsicHeight(double width) => _line;

  @override
  double computeMaxIntrinsicHeight(double width) => _line;

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.constrain(Size(_width, _line));

  @override
  void performLayout() => size = computeDryLayout(constraints);

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) =>
      _top + _glyph('0').computeDistanceToActualBaseline(baseline);

  @override
  double? computeDryBaseline(BoxConstraints constraints, TextBaseline baseline) =>
      _top + _glyph('0').computeDistanceToActualBaseline(baseline);

  @override
  void paint(PaintingContext context, Offset offset) {
    final canvas = context.canvas;
    final font = scaler.scale(style.fontSize ?? 14);
    final width = _width;
    var right = offset.dx + width + (size.width - width) * side;
    final middle = offset.dy + _top + _glyph('0').height / 2;
    for (final slot in reel.slots) {
      final wide = _wide(slot);
      right -= wide;
      for (final g in slot.glyphs) {
        _draw(canvas, _glyph(g.char), Offset(right + wide / 2, middle), g.at, font);
      }
    }
  }

  void _draw(Canvas canvas, TextPainter glyph, Offset middle, double at, double font) {
    final away = ((at.abs() - 0.07) / 0.93).clamp(0.0, 1.0);
    final center = middle + Offset(0, at * font * 0.46);
    final corner = Offset(-glyph.width / 2, -glyph.height / 2);
    if (away == 0) return glyph.paint(canvas, center + corner);
    final alpha = math.pow(1 - away, 1.35).toDouble();
    if (alpha < 0.01) return;
    final sigma = blur && font >= 13 ? font * 0.105 * away : 0.0;
    final layer = Paint()..color = Color.fromRGBO(0, 0, 0, alpha);
    if (sigma > 0.1) {
      layer.imageFilter = ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma, tileMode: TileMode.decal);
    }
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(1 - 0.3 * away);
    canvas.saveLayer((corner & glyph.size).inflate(sigma * 4 + 2), layer);
    glyph.paint(canvas, corner);
    canvas.restore();
    canvas.restore();
  }
}
