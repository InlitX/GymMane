part of '../nutrition_screen.dart';

Future<void> showNutritionCalendar(BuildContext context) async {
  HapticFeedback.selectionClick();
  final day = await _sheet<DateTime>(context, (_) => const _FoodCalendar());
  if (day != null) fit.setNutritionDay(day);
}

class _FoodCalendar extends StatefulWidget {
  const _FoodCalendar();

  @override
  State<_FoodCalendar> createState() => _FoodCalendarState();
}

class _FoodCalendarState extends State<_FoodCalendar> {
  late DateTime _month = DateTime(fit.nutritionDay.year, fit.nutritionDay.month);
  int _dir = 1;

  DateTime get _last => shiftDays(todayDate(), NutritionState.kNutritionDaysAhead);

  bool get _canNext => DateTime(_month.year, _month.month + 1).isBefore(shiftDays(_last, 1));

  void _shift(int by) {
    if (by > 0 && !_canNext) return;
    HapticFeedback.selectionClick();
    setState(() {
      _dir = by;
      _month = DateTime(_month.year, _month.month + by);
    });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final key = ValueKey('${_month.year}-${_month.month}');
    return _sheetFrame(context, [
      Row(children: [
        _arrow(gc, PhosphorIconsBold.caretLeft, () => _shift(-1)),
        Expanded(
          child: Text(
            sentenceCase(_month.year == todayDate().year ? t.monthName(_month.month) : t.monthYear(_month)),
            textAlign: TextAlign.center,
            style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text, height: 1.2),
          ),
        ),
        _arrow(gc, PhosphorIconsBold.caretRight, _canNext ? () => _shift(1) : null),
      ]),
      const SizedBox(height: 2),
      Text(t.nutritionCalendarHint,
          textAlign: TextAlign.center,
          style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      const SizedBox(height: 18),
      Row(children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: Text(t.weekdayInitial((fit.weekStartDay - 1 + i) % 7 + 1),
                textAlign: TextAlign.center,
                style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 0.6)),
          ),
      ]),
      const SizedBox(height: 8),
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onHorizontalDragEnd: (d) {
          final v = (d.primaryVelocity ?? 0) * (rtl ? -1 : 1);
          if (v.abs() > 180) _shift(v < 0 ? 1 : -1);
        },
        child: AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [
                for (final p in previous) Positioned(left: 0, right: 0, top: 0, child: p),
                ?current,
              ],
            ),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: Offset((child.key == key ? 0.12 : -0.12) * _dir * (rtl ? -1 : 1), 0),
                  end: Offset.zero,
                ).animate(a),
                child: child,
              ),
            ),
            child: KeyedSubtree(key: key, child: _grid(gc)),
          ),
        ),
      ),
    ]);
  }

  Widget _arrow(GymColors gc, IconData icon, VoidCallback? onTap) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, size: 16, color: onTap == null ? gc.border : gc.textSecondary),
        ),
      );

  Widget _grid(GymColors gc) {
    final lead = (_month.weekday - fit.weekStartDay + 7) % 7;
    final count = DateTime(_month.year, _month.month + 1, 0).day;
    final rows = (lead + count + 6) ~/ 7;
    return Column(children: [
      for (var r = 0; r < rows; r++)
        Row(children: [
          for (var c = 0; c < 7; c++)
            Expanded(
              child: r * 7 + c < lead || r * 7 + c >= lead + count
                  ? const SizedBox(height: 50)
                  : _day(gc, DateTime(_month.year, _month.month, r * 7 + c - lead + 1)),
            ),
        ]),
    ]);
  }

  Widget _day(GymColors gc, DateTime day) {
    const size = 42.0;
    final today = todayDate();
    final chosen = day == fit.nutritionDay;
    final off = day.isAfter(_last);
    final pct = day.isAfter(today) ? 0.0 : fit.kcalPctOn(day);
    final number = Text('${day.day}',
        style: AppTheme.f(14,
            weight: FontWeight.w800,
            color: chosen
                ? gc.onEmber
                : day.isAfter(today)
                    ? gc.textTertiary
                    : gc.text));
    return Semantics(
      button: !off,
      selected: chosen,
      label: t.longDate(day),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: off
            ? null
            : () {
                HapticFeedback.selectionClick();
                Navigator.of(context).pop(day);
              },
        child: SizedBox(
          height: 50,
          child: Center(
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: chosen ? gc.ember : Colors.transparent,
                border: day == today && !chosen && pct <= 0 ? Border.all(color: gc.text, width: 1.6) : null,
              ),
              child: Stack(alignment: Alignment.center, children: [
                if (!chosen && pct > 0)
                  GoalRing(pct: (pct * 100).clamp(0, 100).toDouble(), size: size, color: _ringTone(gc, pct)),
                number,
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
