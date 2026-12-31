import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../services/local_store.dart';
import 'rolling_text.dart';

class RiseScope extends StatefulWidget {
  const RiseScope({super.key, required this.id, required this.child, this.once = true});

  final String id;
  final Widget child;
  final bool once;

  static final _played = <String>{};

  static bool animates(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_RiseFlag>()?.on ?? true;

  static Set<int>? _shown(BuildContext context) => context.getInheritedWidgetOfExactType<_RiseFlag>()?.shown;

  @override
  State<RiseScope> createState() => _RiseScopeState();
}

class _RiseScopeState extends State<RiseScope> {
  late final bool _on = _decide();
  final _shown = <int>{};

  bool _decide() {
    if (!widget.once) return true;
    if (!RiseScope._played.add(widget.id)) return false;
    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';
    final key = 'rise_${widget.id}';
    final last = Store.instance.note(key);
    Store.instance.setNote(key, today);
    return last != today;
  }

  @override
  Widget build(BuildContext context) => _RiseFlag(on: _on, shown: _shown, child: widget.child);
}

class _RiseFlag extends InheritedWidget {
  const _RiseFlag({required this.on, required this.shown, required super.child});

  final bool on;
  final Set<int> shown;

  @override
  bool updateShouldNotify(_RiseFlag old) => old.on != on;
}

List<Widget> riseAll(List<Widget> children, {int from = 0}) {
  var i = from;
  return [
    for (final c in children) c is SizedBox && c.child == null ? c : Rise(index: i++, child: c),
  ];
}

class Rise extends StatefulWidget {
  const Rise({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<Rise> createState() => _RiseState();
}

class _RiseState extends State<Rise> with SingleTickerProviderStateMixin {
  static const _motion = 560;

  late final int _delay = 40 + widget.index.clamp(0, 7) * 70;
  late final AnimationController _c =
      AnimationController(vsync: this, duration: Duration(milliseconds: _delay + _motion));
  late final Animation<double> _v = CurvedAnimation(
    parent: _c,
    curve: Interval(_delay / (_delay + _motion), 1, curve: Curves.easeOutCubic),
  );
  bool? _animate;
  Set<int>? _shown;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_animate != null) return;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _shown = RiseScope._shown(context);
    _animate = RiseScope.animates(context) && !reduce && !(_shown?.contains(widget.index) ?? false);
    _animate! ? _c.forward() : _c.value = 1;
  }

  @override
  void dispose() {
    _shown?.add(widget.index);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_animate != true) return widget.child;
    return FadeTransition(
      opacity: _v,
      child: AnimatedBuilder(
        animation: _v,
        child: RepaintBoundary(child: widget.child),
        builder: (context, child) {
          final v = _v.value;
          return Transform(
            transform: Matrix4.translationValues(0, 22 * (1 - v), 0)..scaleByDouble(0.97 + 0.03 * v, 0.97 + 0.03 * v, 1, 1),
            alignment: Alignment.center,
            child: child,
          );
        },
      ),
    );
  }
}

class RollIn extends StatefulWidget {
  const RollIn(this.text, {super.key, required this.style, this.textAlign = TextAlign.left});

  final String text;
  final TextStyle style;
  final TextAlign textAlign;

  @override
  State<RollIn> createState() => _RollInState();
}

class _RollInState extends State<RollIn> with SingleTickerProviderStateMixin {
  static const _run = Duration(milliseconds: 720);
  static const _beats = 6;

  AnimationController? _c;
  int _beat = _beats;

  @override
  void initState() {
    super.initState();
    if (!widget.text.contains(RegExp('[1-9]'))) return;
    _beat = 0;
    _c = AnimationController(vsync: this, duration: _run)..addListener(_count);
  }

  void _count() {
    final beat = (_c!.value * _beats).floor();
    if (beat != _beat) setState(() => _beat = beat);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final c = _c;
    if (c == null || c.isAnimating || c.isCompleted) return;
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduce || !RiseScope.animates(context)) {
      _beat = _beats;
      c.value = 1;
    } else {
      c.forward();
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  String get _shown {
    if (_beat >= _beats) return widget.text;
    final chars = widget.text.characters.toList();
    final digits = chars.where(_isDigit).join();
    final total = double.parse(digits);
    final floor = digits.startsWith('0') ? 0.0 : math.pow(10, digits.length - 1).toDouble();
    final from = math.max(floor, total * 0.8);
    final count = from + (total - from) * Curves.easeOutCubic.transform(_beat / _beats);
    final now = count.floor().toString().padLeft(digits.length, '0');
    var at = 0;
    return [for (final c in chars) _isDigit(c) ? now[at++] : c].join();
  }

  static bool _isDigit(String c) => c.length == 1 && c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57;

  @override
  Widget build(BuildContext context) => Semantics(
        label: widget.text,
        excludeSemantics: true,
        child: RollingText(
          _shown,
          style: widget.style,
          textAlign: widget.textAlign,
          countsDown: false,
        ),
      );
}
