import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/route_track.dart';
import '../models/workout.dart';
import '../services/route_import.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/check_in.dart';
import '../theme/app_theme.dart';
import '../app/desktop.dart';
import '../widgets/entrance.dart';
import '../widgets/home_folder.dart' show FolderFan;
import '../widgets/route_view.dart';
import '../widgets/share_looks.dart';
import '../widgets/ui_kit.dart';
import 'sticker_screen.dart';

List<LoggedSession> routeSessions() => [
      for (final s in fit.sessions.reversed)
        if (s.route != null) s,
    ];

class RoutesScreen extends StatelessWidget {
  const RoutesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final wide = DesktopScope.of(context);
    final all = routeSessions();
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'routes',
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          padding: wide ? const EdgeInsets.fromLTRB(32, 30, 32, 48) : const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: t.routesBeta,
                onBack: fit.popRoute,
                titleSize: 22,
                badge: BetaTag(t.sectionBeta, small: true),
                actions: [
                  if (all.isNotEmpty) ...[
                    RoundAction(
                      label: t.stickerOpen,
                      onTap: () => showStickerEditor(context, all.first, prs: fit.recordsIn(all.first)),
                      child: Icon(PhosphorIconsRegular.imageSquare, size: 18, color: gc.text),
                    ),
                    const SizedBox(width: 8),
                  ],
                  RoundAction(
                    label: t.importRoute,
                    onTap: () => importRoutes(context),
                    child: Icon(PhosphorIconsRegular.plus, size: 18, color: gc.text),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (all.isEmpty)
                const Rise(index: 0, child: _Empty())
              else ...[
                Rise(
                  index: 0,
                  child: Pressable(
                    scale: 0.98,
                    onTap: () => fit.openWorkout(all.first),
                    child: RouteHeroCard(session: all.first),
                  ),
                ),
                const SizedBox(height: 22),
                Rise(index: 1, child: _Month(all)),
                if (_Bests.rows(all).isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Rise(index: 2, child: SectionLabel(sentenceCase(t.routeBestsCaps))),
                  const SizedBox(height: 10),
                  Rise(index: 3, child: _Bests(all)),
                ],
                const SizedBox(height: 26),
                Rise(index: 4, child: SectionLabel(sentenceCase(t.recoveryRecent))),
                const SizedBox(height: 10),
                Rise(
                  index: 5,
                  child: SoftCard(
                    radius: 22,
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Column(children: [for (final s in all.take(60)) _RouteRow(s)]),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      radius: 22,
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.routesEmpty, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
        const SizedBox(height: 16),
        PrimaryButton(label: t.importRoute, onTap: () => importRoutes(context)),
      ]),
    );
  }
}

class _Month extends StatelessWidget {
  const _Month(this.all);

  final List<LoggedSession> all;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = todayDate();
    bool inMonth(LoggedSession s, DateTime d) => s.dayKey.year == d.year && s.dayKey.month == d.month;
    final ref = all.isEmpty || all.any((s) => inMonth(s, now)) ? now : all.first.day;
    final month = [for (final s in all) if (inMonth(s, ref)) s];
    final miles = fit.distanceUnit == 'mi';
    var km = 0.0, sec = 0;
    for (final s in month) {
      final st = RouteStats.of(s);
      km += st.km;
      sec += st.sec;
    }
    final shown = miles ? km / 1.609344 : km;
    const tabular = [ui.FontFeature.tabularFigures()];
    Widget cell(String label, String value) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
            const SizedBox(height: 3),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(value, maxLines: 1, style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: tabular)),
            ),
          ]),
        );
    return SoftCard(
      radius: 22,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(sentenceCase(t.monthName(ref.month)) + (ref.year == now.year ? '' : ' ${ref.year}'),
            style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
        const SizedBox(height: 10),
        Row(children: [
          cell(sentenceCase(t.routeDistanceCaps), ltr('${decimalText(shown.toStringAsFixed(1))} ${miles ? 'mi' : 'km'}')),
          cell(sentenceCase(t.timeCaps), routeClock(sec)),
          cell(t.routesBeta, '${month.length}'),
        ]),
      ]),
    );
  }
}

class _Bests extends StatelessWidget {
  const _Bests(this.all);

  final List<LoggedSession> all;

  static List<(int, int, LoggedSession)> rows(List<LoggedSession> all) {
    final out = <(int, int, LoggedSession)>[];
    for (final km in const [1, 5, 10, 21]) {
      (int, LoggedSession)? best;
      for (final s in all) {
        final st = RouteStats.of(s);
        if (st.ride || st.miles) continue;
        final b = routeBestOver(s.route!.kmSplits, km);
        if (b != null && (best == null || b < best.$1)) best = (b, s);
      }
      if (best != null) out.add((km, best.$1, best.$2));
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const tabular = [ui.FontFeature.tabularFigures()];
    return SoftCard(
      radius: 22,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(children: [
        for (final (km, sec, s) in rows(all))
          Pressable(
            scale: 0.98,
            onTap: () => fit.openWorkout(s),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
              child: Row(children: [
                SizedBox(
                  width: 64,
                  child: Text(ltr('$km km'), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
                ),
                Expanded(
                  child: Text(routeClock(sec),
                      style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: tabular)),
                ),
                Text(t.shortDate(s.dayKey), style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary)),
                const SizedBox(width: 6),
                Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
              ]),
            ),
          ),
      ]),
    );
  }
}

class _RouteRow extends StatelessWidget {
  const _RouteRow(this.session);

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final st = RouteStats.of(session);
    final title = st.exercise == null ? fit.sessionHeading(session) : t.catalogName(st.exercise!.id, st.exercise!.name);
    return Pressable(
      scale: 0.98,
      onTap: () {
        HapticFeedback.selectionClick();
        fit.openWorkout(session);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
            child: CustomPaint(
              painter: ShareRoutePainter(shape: RouteShape.of(session.route!), color: routeLineColor(gc), progress: 1, width: 1.6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Row(children: [
                Flexible(
                  child: Text(t.shortDate(session.dayKey),
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
                ),
                if (session.stars case final stars?) ...[
                  const SizedBox(width: 8),
                  for (var i = 1; i <= 5; i++) StarIcon(starFill(stars, i), size: 10, on: gc.accent, off: gc.textTertiary),
                ],
              ]),
            ]),
          ),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(ltr('${st.distance} ${st.unit}'),
                style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)
                    .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
            const SizedBox(height: 2),
            Text(ltr(st.pace), style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
          ]),
        ]),
      ),
    );
  }
}

final List<RouteShape> _demoShapes = () {
  RouteShape make(double Function(double) r, {double turns = 1, bool open = false, double Function(double)? ele}) {
    const n = 140;
    final pts = <RoutePoint>[];
    for (var i = 0; i <= n; i++) {
      final u = i / n;
      final a = u * math.pi * 2 * turns;
      final double x, y;
      if (open) {
        x = u * 2 - 1;
        y = r(u);
      } else {
        x = math.cos(a) * r(a);
        y = math.sin(a) * r(a);
      }
      pts.add(RoutePoint(40.4 + y * 0.01, -3.7 + x * 0.013, ele: ele?.call(u)));
    }
    return RouteShape.of(RouteTrack(pts));
  }

  return [
    make((a) => 1 + 0.16 * math.sin(3 * a + 0.4) + 0.09 * math.sin(5 * a + 1.3) + 0.05 * math.cos(9 * a),
        ele: (u) => 620 + 34 * math.sin(u * math.pi * 2 + 0.6) + 12 * math.sin(u * math.pi * 7) + 6 * math.cos(u * 19)),
    make((u) => 0.28 * math.sin(u * 7.5) + 0.12 * math.sin(u * 17 + 0.8) + 0.05 * math.cos(u * 31), open: true),
    make((a) => 1 + 0.32 * math.sin(2 * a + 0.5) + 0.12 * math.cos(5 * a) + 0.05 * math.sin(11 * a + 0.3)),
  ];
}();

class RoutesPeek extends StatelessWidget {
  const RoutesPeek({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final shown = routeSessions().take(3).toList();
    if (compact) {
      final dark = gc.bg.computeLuminance() < 0.5;
      final paper = Color.lerp(gc.bgRaised2, Colors.white, dark ? 0.1 : 0)!;
      final dots = gc.textTertiary.withValues(alpha: 0.3);
      Widget card(Widget child, {EdgeInsets pad = const EdgeInsets.all(7)}) => Container(
            padding: pad,
            decoration: BoxDecoration(
              color: paper,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: dark ? 0.06 : 0)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.35 : 0.1), blurRadius: 6, offset: const Offset(0, 2))],
            ),
            child: child,
          );
      final last = shown.isEmpty ? null : shown.first;
      if (last == null) {
        final demo = _demoShapes;
        return FolderFan(width: 50, height: 50, spread: 1.45, children: [
          card(
            Column(mainAxisAlignment: MainAxisAlignment.start, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(ltr(decimalText('5.2')), style: AppTheme.f(15, weight: FontWeight.w900, color: gc.text, height: 1)),
              ),
              Text(fit.distanceUnit == 'mi' ? 'mi' : 'km', style: AppTheme.f(9, weight: FontWeight.w700, color: gc.textTertiary, height: 1.1)),
            ]),
            pad: const EdgeInsets.fromLTRB(5, 8, 5, 6),
          ),
          card(CustomPaint(painter: _ProfilePainter(demo[0].ele!, gc.textSecondary)), pad: const EdgeInsets.fromLTRB(5, 8, 5, 22)),
          card(Stack(fit: StackFit.expand, children: [
            CustomPaint(painter: _GridPainter(dots)),
            CustomPaint(painter: ShareRoutePainter(shape: demo[0], color: routeLineColor(gc), progress: 1, width: 1.4)),
          ])),
        ]);
      }
      final st = RouteStats.of(last);
      final shape = RouteShape.of(last.route!);
      final line = routeLineColor(gc);
      return FolderFan(
        width: 50,
        height: 50,
        spread: 1.45,
        children: [
          card(
            Column(mainAxisAlignment: MainAxisAlignment.start, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(ltr(decimalText(st.shown.toStringAsFixed(1))),
                    style: AppTheme.f(15, weight: FontWeight.w900, color: gc.text, height: 1)),
              ),
              Text(st.unit, style: AppTheme.f(9, weight: FontWeight.w700, color: gc.textTertiary, height: 1.1)),
            ]),
            pad: const EdgeInsets.fromLTRB(5, 8, 5, 6),
          ),
          card(CustomPaint(painter: _ProfilePainter(shape.ele ?? shape.lift, gc.textSecondary)), pad: const EdgeInsets.fromLTRB(5, 8, 5, 22)),
          card(Stack(fit: StackFit.expand, children: [
            CustomPaint(painter: _GridPainter(dots)),
            CustomPaint(painter: ShareRoutePainter(shape: shape, color: line, progress: 1, width: 1.4)),
          ])),
        ],
      );
    }
    final dark = gc.bg.computeLuminance() < 0.5;
    final paper = Color.lerp(gc.bgRaised2, Colors.white, dark ? 0.1 : 0)!;
    final dots = gc.textTertiary.withValues(alpha: 0.3);
    final line = routeLineColor(gc);
    Widget card(Widget child, {EdgeInsets pad = const EdgeInsets.all(7)}) => Container(
          padding: pad,
          decoration: BoxDecoration(
            color: paper,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: dark ? 0.06 : 0)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.35 : 0.1), blurRadius: 6, offset: const Offset(0, 2))],
          ),
          child: child,
        );
    Widget mapOf(RouteShape shape) => card(Stack(fit: StackFit.expand, children: [
          CustomPaint(painter: _GridPainter(dots)),
          CustomPaint(painter: ShareRoutePainter(shape: shape, color: line, progress: 1, width: 1.4)),
        ]));
    Widget map(LoggedSession s) => mapOf(RouteShape.of(s.route!));
    Widget figure(String value, String unit) => card(
          Column(mainAxisAlignment: MainAxisAlignment.start, children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(ltr(value), style: AppTheme.f(15, weight: FontWeight.w900, color: gc.text, height: 1)),
            ),
            Text(unit, maxLines: 1, style: AppTheme.f(9, weight: FontWeight.w700, color: gc.textTertiary, height: 1.1)),
          ]),
          pad: const EdgeInsets.fromLTRB(5, 9, 5, 6),
        );
    final List<Widget> cards;
    if (shown.isEmpty) {
      final demo = _demoShapes;
      cards = [
        figure(decimalText('5.2'), fit.distanceUnit == 'mi' ? 'mi' : 'km'),
        mapOf(demo[1]),
        mapOf(demo[0]),
        mapOf(demo[2]),
        card(CustomPaint(painter: _ProfilePainter(demo[0].ele!, gc.textSecondary)), pad: const EdgeInsets.fromLTRB(6, 9, 6, 26)),
      ];
    } else {
      final last = shown.first;
      final st = RouteStats.of(last);
      final shape = RouteShape.of(last.route!);
      cards = [
        figure(decimalText(st.shown.toStringAsFixed(1)), st.unit),
        shown.length > 1 ? map(shown[1]) : figure(st.time, sentenceCase(t.timeCaps).toLowerCase()),
        map(last),
        shown.length > 2 ? map(shown[2]) : figure(st.pace.split(' ').first, st.pace.split(' ').skip(1).join(' ')),
        card(CustomPaint(painter: _ProfilePainter(shape.ele ?? shape.lift, gc.textSecondary)), pad: const EdgeInsets.fromLTRB(6, 9, 6, 26)),
      ];
    }
    const fx = [-0.38, -0.19, 0.0, 0.19, 0.38];
    const turn = [-0.1, 0.07, -0.02, 0.09, -0.07];
    const dy = [10.0, 4.0, 0.0, 6.0, 11.0];
    const size = [60.0, 60.0, 66.0, 60.0, 60.0];
    return LayoutBuilder(
      builder: (context, box) => Stack(
        clipBehavior: Clip.none,
        children: [
          for (final k in const [0, 4, 1, 3, 2])
            Positioned(
              left: box.maxWidth / 2 + fx[k] * box.maxWidth - size[k] / 2,
              top: dy[k],
              width: size[k],
              height: size[k],
              child: Transform.rotate(angle: turn[k], child: cards[k]),
            ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    for (var y = 3.0; y < size.height; y += 8) {
      for (var x = 3.0; x < size.width; x += 8) {
        canvas.drawCircle(Offset(x, y), 0.9, p);
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => old.color != color;
}

String routesHomeDetail() {
  final all = routeSessions();
  if (all.isEmpty) return t.importRouteHint;
  final now = todayDate();
  var km = 0.0, n = 0;
  for (final s in all) {
    if (s.dayKey.year != now.year || s.dayKey.month != now.month) continue;
    km += RouteStats.of(s).km;
    n++;
  }
  final miles = fit.distanceUnit == 'mi';
  final shown = miles ? km / 1.609344 : km;
  return t.routesHomeDetail(n, ltr('${decimalText(shown.toStringAsFixed(1))} ${miles ? 'mi' : 'km'}'));
}

class _ProfilePainter extends CustomPainter {
  _ProfilePainter(this.values, this.color);

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final lo = values.reduce(math.min), hi = values.reduce(math.max);
    final span = math.max(hi - lo, 1e-6);
    final step = math.max(1, values.length ~/ 40);
    final pts = [
      for (var i = 0; i < values.length; i += step)
        Offset(size.width * i / (values.length - 1), size.height - size.height * (0.1 + 0.9 * (values[i] - lo) / span)),
    ];
    final path = Path()..addPolygon(pts, false);
    final fill = Path.from(path)
      ..lineTo(pts.last.dx, size.height)
      ..lineTo(pts.first.dx, size.height)
      ..close();
    canvas.drawPath(fill, Paint()..color = color.withValues(alpha: 0.18));
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_ProfilePainter old) => old.values != values || old.color != color;
}
