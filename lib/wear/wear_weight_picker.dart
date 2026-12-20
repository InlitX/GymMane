import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui_kit.dart' show Ltr;
import 'wear_shell.dart';

Future<void> showWearWeightPicker(BuildContext context, int exIdx, int setIdx) {
  final set = fit.session?.exercises[exIdx].sets[setIdx];
  if (set == null) return Future.value();
  return Navigator.of(context).push(PageRouteBuilder<void>(
    opaque: true,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, _, _) => WearWeightPicker(
      shown: fit.toDisplayWeight(set.weight),
      lb: fit.isLb,
      onPick: (v) => fit.setSessionWeight(exIdx, setIdx, fit.fromDisplayWeight(v)),
    ),
    transitionsBuilder: (_, a, _, child) {
      final c = CurvedAnimation(parent: a, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
      return FadeTransition(
        opacity: c,
        child: ScaleTransition(scale: Tween(begin: 0.92, end: 1.0).animate(c), child: child),
      );
    },
  ));
}

class WearWeightPicker extends StatefulWidget {
  const WearWeightPicker({super.key, required this.shown, required this.lb, required this.onPick});

  final double shown;
  final bool lb;
  final ValueChanged<double> onPick;

  static const maxWhole = 500;

  static List<int> partsFor(bool lb) => lb ? const [0, 50] : const [0, 25, 50, 75];

  static double valueOf(int whole, int part) => whole + part / 100;

  static (int, int) split(double shown, bool lb) {
    final parts = partsFor(lb);
    final step = 100 ~/ parts.length;
    final cents = (shown.clamp(0, maxWhole + 0.99) * 100).round();
    var whole = cents ~/ 100;
    var idx = ((cents % 100) / step).round();
    if (idx >= parts.length) {
      idx = 0;
      whole += 1;
    }
    return (whole.clamp(0, maxWhole), idx);
  }

  @override
  State<WearWeightPicker> createState() => _WearWeightPickerState();
}

class _WearWeightPickerState extends State<WearWeightPicker> {
  static const _extent = 34.0;

  late final List<int> _parts = WearWeightPicker.partsFor(widget.lb);
  late final FixedExtentScrollController _whole;
  late final FixedExtentScrollController _part;
  late FixedExtentScrollController _active;
  Timer? _snap;

  @override
  void initState() {
    super.initState();
    final (w, p) = WearWeightPicker.split(widget.shown, widget.lb);
    _whole = FixedExtentScrollController(initialItem: w);
    _part = FixedExtentScrollController(initialItem: p);
    _active = _whole;
    WearRotary.attach(_active, item: _extent);
  }

  @override
  void dispose() {
    _snap?.cancel();
    WearRotary.detach(_active);
    _whole.dispose();
    _part.dispose();
    super.dispose();
  }

  void _focus(FixedExtentScrollController c) {
    if (identical(c, _active)) return;
    WearRotary.detach(_active);
    WearRotary.attach(c, item: _extent);
    HapticFeedback.selectionClick();
    setState(() => _active = c);
  }

  void _settle(FixedExtentScrollController c) {
    _snap?.cancel();
    _snap = Timer(const Duration(milliseconds: 140), () {
      if (!c.hasClients) return;
      final target = c.selectedItem * _extent;
      if ((c.offset - target).abs() < 0.5) return;
      c.animateToItem(c.selectedItem, duration: const Duration(milliseconds: 160), curve: Curves.easeOutCubic);
    });
  }

  double get _value => WearWeightPicker.valueOf(
        _whole.hasClients ? _whole.selectedItem.clamp(0, WearWeightPicker.maxWhole) : 0,
        _parts[_part.hasClients ? _part.selectedItem.clamp(0, _parts.length - 1) : 0],
      );

  Widget _wheel(GymColors gc, FixedExtentScrollController c, int count, String Function(int) label, double width) {
    final on = identical(c, _active);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _focus(c),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: width,
        height: 112,
        decoration: BoxDecoration(
          color: on ? gc.bgRaised : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: NotificationListener<ScrollEndNotification>(
          onNotification: (_) {
            _settle(c);
            return false;
          },
          child: NotificationListener<ScrollStartNotification>(
            onNotification: (_) {
              _focus(c);
              return false;
            },
            child: ListWheelScrollView.useDelegate(
              controller: c,
              itemExtent: _extent,
              diameterRatio: 1.4,
              perspective: 0.004,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: (_) {
                HapticFeedback.selectionClick();
                setState(() {});
              },
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: count,
                builder: (context, i) => Center(
                  child: Text(label(i),
                      style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text, height: 1.1)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final unit = widget.lb ? 'lb' : 'kg';
    return Scaffold(
      backgroundColor: gc.bg,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(unit.toUpperCase(),
                style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 0.8)),
            const SizedBox(height: 4),
            Ltr(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                _wheel(gc, _whole, WearWeightPicker.maxWhole + 1, (i) => '$i', 74),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(decimalSeparator,
                      style: AppTheme.f(24, weight: FontWeight.w800, color: gc.textSecondary)),
                ),
                _wheel(gc, _part, _parts.length, (i) => _parts[i].toString().padLeft(2, '0'), 58),
              ]),
            ),
            const SizedBox(height: 10),
            WearButton(
              label: t.done,
              icon: PhosphorIconsBold.check,
              filled: true,
              height: 44,
              onTap: () {
                widget.onPick(_value);
                Navigator.of(context).pop();
              },
            ),
          ]),
        ),
      ),
    );
  }
}
