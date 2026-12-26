import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

String checkInWord(int v) => switch (v) {
      1 => t.checkInLevel1,
      2 => t.checkInLevel2,
      3 => t.checkInLevel3,
      4 => t.checkInLevel4,
      _ => t.checkInLevel5,
    };

class CheckInCard extends StatelessWidget {
  const CheckInCard(this.session, {super.key, this.flat = false});
  final LoggedSession session;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final body = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.checkInTitle.toUpperCase(),
          style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      const SizedBox(height: 12),
      CheckInRow(
        icon: PhosphorIconsRegular.moon,
        label: t.checkInSleep,
        value: session.sleep,
        color: gc.sage,
        onPick: (v) => fit.rateSession(session, sleep: true, value: v),
      ),
      const SizedBox(height: 12),
      CheckInRow(
        icon: PhosphorIconsRegular.lightning,
        label: t.checkInEnergy,
        value: session.energy,
        color: gc.brass,
        onPick: (v) => fit.rateSession(session, sleep: false, value: v),
      ),
    ]);
    if (flat) return body;
    return SoftCard(radius: 22, padding: const EdgeInsets.fromLTRB(16, 16, 16, 16), child: body);
  }
}

class CheckInRow extends StatelessWidget {
  const CheckInRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.onPick,
    this.words = checkInWord,
  });
  final String Function(int) words;
  final IconData icon;
  final String label;
  final int? value;
  final Color color;
  final ValueChanged<int?> onPick;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final v = value;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Icon(icon, size: 15, color: v == null ? gc.textSecondary : color),
        const SizedBox(width: 7),
        Expanded(child: FitText(label, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text))),
        const SizedBox(width: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: Text(v == null ? t.checkInSkip : words(v),
              key: ValueKey(v),
              style: AppTheme.f(12, weight: FontWeight.w600, color: v == null ? gc.textTertiary : color)),
        ),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        for (var i = 1; i <= 5; i++) ...[
          if (i > 1) const SizedBox(width: 6),
          Expanded(
            child: Semantics(
              button: true,
              selected: v == i,
              label: '$label ${words(i)}',
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onPick(v == i ? null : i);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    height: 10,
                    decoration: BoxDecoration(
                      color: v != null && i <= v ? color : gc.bgRaised2,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ]),
    ]);
  }
}

String strainWord(int v) => switch (v) {
      1 => t.strainLevel1,
      2 => t.strainLevel2,
      3 => t.strainLevel3,
      4 => t.strainLevel4,
      _ => t.strainLevel5,
    };

double starFill(double? stars, int i) {
  if (stars == null) return 0;
  final d = stars - i + 1;
  return d >= 1 ? 1 : (d >= 0.5 ? 0.5 : 0);
}

String starsText(double v) => v % 1 == 0 ? '${v.toInt()}' : decimalText(v.toStringAsFixed(1));

class StarIcon extends StatelessWidget {
  const StarIcon(this.fill, {super.key, required this.size, required this.on, required this.off});

  final double fill;
  final double size;
  final Color on;
  final Color off;

  @override
  Widget build(BuildContext context) {
    if (fill >= 1) return Icon(PhosphorIconsFill.star, size: size, color: on);
    if (fill <= 0) return Icon(PhosphorIconsRegular.star, size: size, color: off);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Stack(children: [
      Icon(PhosphorIconsRegular.star, size: size, color: on),
      Transform.flip(flipX: rtl, child: Icon(PhosphorIconsFill.starHalf, size: size, color: on)),
    ]);
  }
}

class SessionFeelCard extends StatelessWidget {
  const SessionFeelCard(this.session, {super.key, this.flat = false});
  final LoggedSession session;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stars = session.stars;
    final body = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.feelTitle.toUpperCase(),
          style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      const SizedBox(height: 10),
      Row(children: [
        for (var i = 1; i <= 5; i++)
          Semantics(
            button: true,
            selected: stars != null && stars >= i,
            label: '${t.feelStars} $i/5',
            onTap: () => fit.feelSession(session, stars: true, value: stars == i ? null : i),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: 6, top: 4, bottom: 4),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (d) {
                  final rtl = Directionality.of(context) == TextDirection.rtl;
                  final low = (d.localPosition.dx < 15) != rtl;
                  final v = low ? i - 0.5 : i.toDouble();
                  HapticFeedback.selectionClick();
                  fit.feelSession(session, stars: true, value: stars == v ? null : v);
                },
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 160),
                  transitionBuilder: (child, a) => ScaleTransition(scale: Tween(begin: 0.8, end: 1.0).animate(a), child: child),
                  child: StarIcon(
                    starFill(stars, i),
                    key: ValueKey(starFill(stars, i)),
                    size: 30,
                    on: gc.accent,
                    off: gc.textTertiary,
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerEnd,
            child: Text(stars == null ? t.checkInSkip : '${starsText(stars)} · ${checkInWord(stars.floor().clamp(1, 5))}',
                maxLines: 1,
                style: AppTheme.f(12, weight: FontWeight.w600, color: stars == null ? gc.textTertiary : gc.accent)),
          ),
        ),
      ]),
      const SizedBox(height: 12),
      CheckInRow(
        icon: PhosphorIconsRegular.heartbeat,
        label: t.feelStrain,
        value: session.strain,
        color: gc.brass,
        words: strainWord,
        onPick: (v) => fit.feelSession(session, stars: false, value: v),
      ),
    ]);
    if (flat) return body;
    return SoftCard(radius: 22, padding: const EdgeInsets.fromLTRB(16, 16, 16, 16), child: body);
  }
}
