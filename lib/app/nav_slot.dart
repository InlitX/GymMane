import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart';
import '../widgets/ui_kit.dart';

IconData navSlotIcon(String id, {bool filled = false}) => switch (id) {
      'routines' => filled ? PhosphorIconsFill.listChecks : PhosphorIconsRegular.listChecks,
      'history' => filled ? PhosphorIconsFill.clockCounterClockwise : PhosphorIconsRegular.clockCounterClockwise,
      'measures' => filled ? PhosphorIconsFill.ruler : PhosphorIconsRegular.ruler,
      'notes' => filled ? PhosphorIconsFill.notebook : PhosphorIconsRegular.notebook,
      'tools' => filled ? PhosphorIconsFill.calculator : PhosphorIconsRegular.calculator,
      'nutrition' => filled ? PhosphorIconsFill.forkKnife : PhosphorIconsRegular.forkKnife,
      _ => filled ? PhosphorIconsFill.barbell : PhosphorIconsRegular.barbell,
    };

String navSlotLabel(String id) => switch (id) {
      'routines' => titleCase(t.routines),
      'history' => sentenceCase(t.historyTitle),
      'measures' => titleCase(t.measures),
      'notes' => titleCase(t.journal),
      'tools' => titleCase(t.tools),
      'nutrition' => sentenceCase(t.nutrition),
      _ => titleCase(t.exercises),
    };

Future<void> showNavSlotMenu(BuildContext context, Rect bar) {
  HapticFeedback.selectionClick();
  return Navigator.of(context).push(PageRouteBuilder<void>(
    opaque: false,
    barrierDismissible: true,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    transitionDuration: const Duration(milliseconds: 440),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, _) =>
        Material(type: MaterialType.transparency, child: _NavSlotMenu(animation: animation, bar: bar)),
  ));
}

class _NavSlotMenu extends StatelessWidget {
  const _NavSlotMenu({required this.animation, required this.bar});

  final Animation<double> animation;
  final Rect bar;

  static const _rowH = 54.0;
  static const _pad = 8.0;
  static const _open = Cubic(0.2, 0.9, 0.25, 1);

  void _pick(BuildContext context, String id) {
    HapticFeedback.selectionClick();
    Navigator.of(context).pop();
    fit.setNavSlot(id);
    fit.goNavSlot();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final choices = fit.navSlotChoices;
    final current = fit.navShown;
    final full = _pad * 2 + choices.length * _rowH;
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final raw = animation.value;
        final closing = animation.status == AnimationStatus.reverse;
        final v = closing ? Curves.easeInCubic.transform(raw) : _open.transform(raw);
        final h = lerpDouble(bar.height, full, v)!;
        final radius = lerpDouble(bar.height / 2, 28, v)!;
        final rect = Rect.fromLTRB(bar.left, bar.bottom - h, bar.right, bar.bottom);
        return Stack(children: [
          Positioned.fromRect(
            rect: rect,
            child: Opacity(
              opacity: (raw / 0.06).clamp(0.0, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 28, offset: Offset(0, 10))],
                ),
                child: GlassSurface(
                  radius: radius,
                  blur: 30,
                  tint: fit.dark ? const Color(0xFF131313).withValues(alpha: 0.86) : null,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(radius),
                    child: OverflowBox(
                      alignment: Alignment.bottomCenter,
                      minHeight: full,
                      maxHeight: full,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: _pad, horizontal: 8),
                        child: Column(children: [
                          for (final (i, id) in choices.indexed)
                            _row(context, gc, id, id == current, choices.length - 1 - i, raw, closing),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ]);
      },
    );
  }

  Widget _row(BuildContext context, GymColors gc, String id, bool selected, int fromBottom, double raw, bool closing) {
    final start = closing ? 0.0 : 0.1 + 0.03 * fromBottom;
    final shown = closing ? raw : ((raw - start) / 0.3).clamp(0.0, 1.0);
    final ease = Curves.easeOutCubic.transform(shown);
    return Opacity(
      opacity: ease,
      child: Transform.translate(
        offset: Offset(0, 10 * (1 - ease)),
        child: Semantics(
          button: true,
          selected: selected,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _pick(context, id),
            child: Container(
              height: _rowH,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: selected ? gc.text.withValues(alpha: fit.dark ? 0.13 : 0.08) : Colors.transparent,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(children: [
                Icon(navSlotIcon(id, filled: selected), size: 22, color: selected ? gc.text : gc.textSecondary),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    navSlotLabel(id),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(15, weight: selected ? FontWeight.w700 : FontWeight.w600,
                        color: selected ? gc.text : gc.textSecondary),
                  ),
                ),
                if (selected) Icon(PhosphorIconsBold.check, size: 16, color: gc.accent),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
