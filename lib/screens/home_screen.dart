import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'history_screen.dart';
import '../widgets/body_map.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../widgets/medal.dart' show Medal;
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/workout.dart';
import '../services/period_date_forecast.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/charts.dart';
import '../widgets/day_off_sheet.dart';
import '../widgets/entrance.dart';
import '../widgets/exercise_media.dart';
import '../widgets/glass.dart';
import '../widgets/home_folder.dart';
import '../widgets/recovery_art.dart';
import 'routes_screen.dart';
import '../widgets/routine_folder.dart';
import '../widgets/scroll_away.dart';
import '../widgets/steps_card.dart';
import '../widgets/svg_icon.dart';
import '../widgets/ui_kit.dart';
import '../widgets/snow.dart';
import '../widgets/year_card.dart';
import 'progress_screen.dart';
import 'routines_screen.dart';
import 'start_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final recommended = fit.recommendedExercises(8);
    final routines = fit.routinesByLastDone;
    if (DesktopScope.of(context)) return _desktop(context, gc, routines, recommended);
    final periodAdvice = _periodTrainingAdviceBanner(gc);
    final hasTodayCard = fit.showFocus || fit.todayRoutine?.exerciseIds.isNotEmpty == true;

    return RiseScope(
      id: 'home',
      child: SafeArea(
        bottom: false,
        child: ListView(
          key: const PageStorageKey('home'),
          clipBehavior: Clip.none,
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 116),
          children: riseAll([
            _topBar(gc),
            const SizedBox(height: 20),
            if (periodAdvice != null && !hasTodayCard) ...[
              periodAdvice,
              const SizedBox(height: 14),
            ],
            if (hasTodayCard) ...[
              ScrollAway(radius: 26, child: _cap(_hero(context, gc), 9, radius: 26, from: 0.5, depth: 0.9)),
              if (periodAdvice != null) ...[const SizedBox(height: 8), periodAdvice],
              const SizedBox(height: 14),
            ],
            if (fit.photoDue) ...[const SizedBox(height: 14), _away(_photoNudge(gc))],
            ..._homeBlocks(context, gc, routines, recommended),
          ]),
        ),
      ),
    );
  }

  Widget _desktop(BuildContext context, GymColors gc, List<Routine> routines, List<Exercise> recommended) {
    Medal.warm(context);
    final blocks = _blockMap(context, gc, routines, recommended);
    Widget one(List<Widget> b) => b.length == 1
        ? b.single
        : Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: b);
    final year = fit.heatmapYear;
    final periodAdvice = _periodTrainingAdviceBanner(gc);
    const slots = {
      'weekdays': 1,
      'routines': 1,
      'folders': 0,
      'week': 2,
      'nutrition': 2,
      'steps': 2,
      'activity': 2,
      'recovery': 2,
      'routes': 2,
      'period': 2,
    };
    final hero = fit.showFocus || fit.todayRoutine?.exerciseIds.isNotEmpty == true;
    bool shown(String id) => blocks[id]?.isNotEmpty ?? false;
    final fixed =
        hero &&
        listEquals(fit.homeOrderShown, kHomeBlocks) &&
        const ['weekdays', 'week', 'routines', 'folders', 'nutrition', 'activity'].every(shown);
    final tiles = <Widget>[];
    final wraps = <Widget Function(Widget)>[];
    void add(Widget w, Widget Function(Widget) wrap) {
      tiles.add(w);
      wraps.add(wrap);
    }

    if (hero)
      add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _cap(_hero(context, gc), 9, radius: 26, from: 0.5, depth: 0.9),
            if (periodAdvice != null) ...[const SizedBox(height: 8), periodAdvice],
          ],
        ),
        (c) => FlowSlot(column: fixed ? 0 : null, child: c),
      );
    if (!hero && periodAdvice != null) add(periodAdvice, (c) => FlowWide(child: c));
    if (fit.photoDue) add(_photoNudge(gc), (c) => FlowSlot(column: fixed ? 0 : null, child: c));
    final ids = fixed
        ? [
            for (final id in fit.homeOrderShown)
              if (id != 'recommended' && id != 'activity') id,
            if (!year) 'activity',
            'recommended',
            if (year) 'activity',
          ]
        : fit.homeOrderShown;
    for (final id in ids) {
      if (blocks[id] case final b? when b.isNotEmpty) {
        add(one(b), switch (id) {
          'recommended' => year ? (c) => FlowWide(child: c) : (c) => FlowSlot(span: 2, child: c),
          'activity' when year => (c) => FlowWide(child: c),
          _ =>
            fixed
                ? (c) => FlowSlot(column: slots[id], lift: id == 'week' ? 44 : 0, child: c)
                : (c) => FlowSlot(child: c),
        });
      }
    }
    final risen = riseAll(tiles, from: 1);
    return RiseScope(
      id: 'home',
      child: SingleChildScrollView(
        key: const PageStorageKey('home'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(32, 30, 32, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Rise(index: 0, child: _topBar(gc)),
            const SizedBox(height: 26),
            CardFlow(
              minColumn: 340,
              gap: 22,
              children: [for (var i = 0; i < risen.length; i++) wraps[i](risen[i])],
            ),
            if (fit.sessions.isNotEmpty) ...[
              const SizedBox(height: 30),
              Rise(index: risen.length + 1, child: _lastWorkouts(gc)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _periodShortcut(GymColors gc) => GestureDetector(
    key: const ValueKey('home-period-log'),
    behavior: HitTestBehavior.opaque,
    onTap: () => fit.pushRoute('period'),
    child: SoftCard(
      radius: 18,
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.drop, size: 20, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.periodLogTitle,
                  style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
                ),
                const SizedBox(height: 2),
                Text(t.periodCalendarIntro, style: AppTheme.f(11.5, color: gc.textSecondary, height: 1.35)),
              ],
            ),
          ),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ],
      ),
    ),
  );

  Widget _lastWorkouts(GymColors gc) {
    final last = [...fit.sessions]..sort((a, b) => b.day.compareTo(a.day));
    final shown = last.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _heading(gc, t.historyTitle, onMore: fit.goHistory),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, box) {
            final n = CardFlow.columnsFor(box.maxWidth, minColumn: 340, gap: 22);
            final items = shown.take(n).toList();
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < n; i++) ...[
                  if (i > 0) const SizedBox(width: 22),
                  Expanded(
                    child: i < items.length ? WorkoutHistoryCard(session: items[i]) : const SizedBox.shrink(),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  List<Widget> _homeBlocks(
    BuildContext context,
    GymColors gc,
    List<Routine> routines,
    List<Exercise> recommended,
  ) {
    final blocks = _blockMap(context, gc, routines, recommended);
    final out = <Widget>[];
    String? last;
    for (final id in fit.homeOrderShown) {
      final b = blocks[id];
      if (b == null || b.isEmpty) continue;
      final card = id == 'weekdays' || id == 'steps';
      final gap = last == null
          ? (fit.photoDue ? (card ? 14.0 : 30.0) : (card ? 0.0 : 16.0))
          : (card && (last == 'weekdays' || last == 'steps'))
          ? 14.0
          : (id == 'nutrition' || id == 'recovery' || id == 'routes') &&
                (last == 'folders' || last == 'nutrition' || last == 'recovery')
          ? 12.0
          : 30.0;
      out.add(SizedBox(height: gap));
      out.addAll(b);
      last = id;
    }
    return out;
  }

  Widget _pairedFolders() => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Expanded(
        child: HomeFolder(
          title: _tc(t.recoveryTitle),
          detail: t.recoveryHomeDetail(
            ((fit.recoveryWeek.heat + fit.recoveryWeek.cold + fit.recoveryWeek.breath) / 60).round(),
          ),
          peek: const RecoveryPeek(compact: true),
          badge: BetaTag(t.sectionBeta, small: true),
          onTap: fit.goRecovery,
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: HomeFolder(
          title: _tc(t.routesBeta),
          detail: routesHomeDetail(),
          peek: const RoutesPeek(compact: true),
          badge: BetaTag(t.sectionBeta, small: true),
          onTap: fit.goRoutes,
        ),
      ),
    ],
  );

  Map<String, List<Widget>> _blockMap(
    BuildContext context,
    GymColors gc,
    List<Routine> routines,
    List<Exercise> recommended,
  ) {
    final pair = fit.recoveryOn && fit.routesOn;
    final order = fit.homeOrderShown;
    final pairFirst = order.indexOf('recovery') <= order.indexOf('routes') ? 'recovery' : 'routes';
    return <String, List<Widget>>{
      'weekdays': [_away(_weekCard(context, gc))],
      'steps': [if (fit.stepsOn && fit.stepsAvailable) _away(StepsCard())],
      'week': [
        if (fit.showWeekStats) ...[_section(gc, t.thisWeek, null, _weekStats(context, gc))],
      ],
      'routines': [
        if (fit.showRoutineRow && routines.isNotEmpty) ...[
          _section(
            gc,
            t.routines,
            fit.goRoutines,
            LayoutBuilder(
              builder: (context, box) => SizedBox(
                height: routineFolderHeight(context),
                child: ListView.separated(
                  key: const PageStorageKey('home-routines'),
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  itemCount: routines.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => SizedBox(
                    width: (box.maxWidth - 12) / 2,
                    child: RoutineFolder(
                      routine: routines[i],
                      lastDone: true,
                      onMenu: () => showRoutineMenu(context, routines[i]),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
      'activity': [
        _section(
          gc,
          t.activityLabel,
          fit.goProgress,
          SoftCard(
            radius: 22,
            borderColor: Colors.transparent,
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
            child: fit.heatmapYear
                ? HeatmapYear(
                    levels: fit.heatmapShown,
                    firstDay: fit.heatmapShownDate(0),
                    weekdays: fit.heatmapLabels,
                    onTapDay: (i) => showDaySheet(context, fit.heatmapShownDate(i)),
                  )
                : Heatmap(
                    levels: fit.heatmapWeeks,
                    firstDay: fit.heatmapWeekDate(0),
                    labels: fit.heatmapLabels,
                    onTapDay: (i) => showDaySheet(context, fit.heatmapWeekDate(i)),
                  ),
          ),
        ),
      ],
      'recommended': [
        if (fit.showRecommended && recommended.isNotEmpty) ...[
          _section(
            gc,
            t.recommended,
            fit.goExercises,
            SizedBox(
              height: 158,
              child: ListView.separated(
                key: const PageStorageKey('home-recommended'),
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                itemCount: recommended.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) => _recCard(gc, recommended[i]),
              ),
            ),
          ),
        ],
      ],
      'folders': [
        _away(
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: HomeFolder(
                  title: _tc(t.routines),
                  detail: t.routineCount(fit.activeRoutines.length),
                  peek: const RoutinesPeek(),
                  onTap: fit.goRoutines,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HomeFolder(
                  title: _tc(t.tools),
                  detail: t.calculatorsInside,
                  peek: const ToolsPeek(),
                  onTap: fit.goTools,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HomeFolder(
                  title: _tc(t.journal),
                  detail: t.noteCount(fit.notes.length),
                  peek: const NotesPeek(),
                  onTap: fit.goNotes,
                ),
              ),
            ],
          ),
          dim: 0,
        ),
      ],
      'nutrition': [
        if (fit.nutritionBeta) ...[
          HomeFolder(
            title: _tc(t.nutrition),
            detail: _nutritionDetail,
            peek: const NutritionPeek(),
            onTap: fit.goNutrition,
          ),
        ],
      ],
      'recovery': [
        if (pair && pairFirst == 'recovery')
          _pairedFolders()
        else if (fit.recoveryOn && !pair)
          HomeFolder(
            title: _tc(t.recoveryTitle),
            detail: fit.recoveryWeek.sessions == 0
                ? t.recoverySettingHint
                : t.recoveryHomeDetail(
                    ((fit.recoveryWeek.heat + fit.recoveryWeek.cold + fit.recoveryWeek.breath) / 60).round(),
                  ),
            peek: const RecoveryPeek(),
            badge: BetaTag(t.sectionBeta, small: true),
            onTap: fit.goRecovery,
          ),
      ],
      'routes': [
        if (pair && pairFirst == 'routes')
          _pairedFolders()
        else if (fit.routesOn && !pair)
          HomeFolder(
            title: _tc(t.routesBeta),
            detail: routesHomeDetail(),
            peek: const RoutesPeek(),
            badge: BetaTag(t.sectionBeta, small: true),
            onTap: fit.goRoutes,
          ),
      ],
      'period': [if (fit.periodTrackingEnabled && fit.showPeriodCard) _periodShortcut(gc)],
    };
  }

  Widget _away(Widget child, {double dim = 0.45}) => ScrollAway(radius: 22, dim: dim, child: child);

  Widget _section(GymColors gc, String title, VoidCallback? onMore, Widget child) => _away(
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _heading(gc, title, onMore: onMore),
        const SizedBox(height: 14),
        child,
      ],
    ),
    dim: 0,
  );

  Widget _topBar(GymColors gc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _todayLabel().toUpperCase(),
                style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
              ),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  t.longDate(todayDate()),
                  maxLines: 1,
                  style: AppTheme.f(
                    30,
                    weight: FontWeight.w800,
                    color: gc.text,
                    letterSpacing: -0.8,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        if (yearPillYear() case final year?) ...[YearPill(year: year), const SizedBox(width: 12)],
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: fit.goProgress,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(100)),
            child: Row(
              children: [
                SvgPathIcon(Ic.flame, size: 15, color: gc.accent),
                const SizedBox(width: 6),
                Text(
                  '${fit.currentStreak}',
                  style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _todayLabel() {
    if (!fit.festive) return t.today;
    final d = seasonNow();
    return switch ((d.month, d.day)) {
      (12, 24) => t.festiveEve,
      (12, 25) => t.festiveChristmas,
      (12, 31) => t.festiveNewYearsEve,
      (1, 1) => t.festiveNewYear,
      (1, 6) => t.festiveKings,
      _ => t.today,
    };
  }

  String _tc(String s) => titleCase(s);

  String get _nutritionDetail {
    final now = todayDate();
    final total = fit.totalOn(now);
    final water = fit.waterOn(now);
    if (total.isEmpty && water == 0) return t.nutritionHomeEmpty;
    return t.nutritionHomeDetail('${fit.energyOf(total.kcal)} ${fit.energyUnit}', total.protein.round());
  }

  Widget? _periodTrainingAdviceBanner(GymColors gc) {
    if (!fit.periodTrackingEnabled || !fit.periodAdviceEnabled) return null;
    final today = todayDate();
    final logged = fit.isPeriodDay(today);
    final estimated =
        !logged &&
        fit.periodForecastEnabled &&
        PeriodDateForecast.forDate(entries: fit.periodEntries, date: today) != null;
    if (!logged && !estimated) return null;

    return SoftCard(
      key: const ValueKey('home-period-training-advisory'),
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.heart, size: 18, color: gc.sage),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              estimated ? t.periodTodayEstimatedAdvice : t.periodTodayAdvice,
              style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.text, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(GymColors gc, String title, {VoidCallback? onMore}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onMore,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: SizedBox(
          height: 30,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  titleCase(title),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 0),
                ),
              ),
              if (onMore != null)
                Container(
                  height: 28,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
                  child: Text(
                    t.healthSeeAll,
                    style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, GymColors gc) {
    final resting = fit.restingToday;
    final next = resting && !fit.rotating ? fit.nextPlannedAfter(todayDate()) : null;
    final rest = !resting ? null : next?.routine ?? fit.rotationUpcoming;
    final routine = fit.rotating ? rest ?? fit.todayRoutine : fit.todayRoutine;
    final focus = fit.suggestedFocus;
    final isRoutine = routine != null && routine.exerciseIds.isNotEmpty;
    final label = rest != null
        ? (fit.rotating ? t.rotationTitle : t.weeklyPlan)
        : isRoutine
        ? t.todaysRoutine
        : t.todaysFocus;
    final title = rest != null
        ? t.restDayShort
        : isRoutine
        ? fit.routineTitle(routine)
        : titleCase(focus.title);
    final today = fit.routinesOn(todayDate());
    final done = rest == null && isRoutine && fit.pendingRoutinesOn(todayDate()).isEmpty;
    final logged = done ? fit.sessionsOn(todayDate()) : const <LoggedSession>[];
    final doneSession = logged.where((s) => s.routineId == routine!.id).firstOrNull ?? logged.firstOrNull;
    final subtitle = rest != null
        ? [
            t.rotationRestUpNext(fit.routineTitle(rest)),
            if (next != null)
              t.weekdayShort(next.day.weekday)
            else
              t.rotationPlace(fit.rotationStep + 1, fit.rotationSteps.length),
          ].join(' · ')
        : done
        ? t.routineDoneToday
        : isRoutine
        ? [
            t.exerciseCount(routine.exerciseIds.length),
            if (fit.rotating)
              t.rotationPlace(fit.rotationStep + 1, fit.rotationSteps.length)
            else if (today.length > 1)
              t.routineOfDay(today.indexOf(routine) + 1, today.length),
          ].join(' · ')
        : (fit.hasData
              ? '${focus.subtitle} · ${t.exerciseCount(fit.getFilteredExercises(focus.muscles).length)}'
              : t.firstSessionHint);

    final card = ClipRRect(
      key: const ValueKey('home-today-card'),
      borderRadius: BorderRadius.circular(26),
      child: Container(
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
        child: Stack(
          children: [
            Positioned(
              left: -52,
              top: 34,
              child: Container(
                width: 176,
                height: 176,
                decoration: BoxDecoration(color: gc.accentSoft, shape: BoxShape.circle),
              ),
            ),
            Positioned(
              left: 150,
              top: -44,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(color: gc.emberSoft, shape: BoxShape.circle),
              ),
            ),
            Positioned(
              right: 4,
              top: 12,
              bottom: 76,
              child: Opacity(
                opacity: 0.6,
                child: Image.asset('assets/img/runner.png', fit: BoxFit.fitHeight),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (done) ...[
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                          child: Center(child: SvgPathIcon(Ic.checkBold, size: 8, color: gc.onEmber)),
                        ),
                        const SizedBox(width: 7),
                      ],
                      if (rest != null) ...[
                        Icon(PhosphorIconsFill.bed, size: 14, color: gc.sage),
                        const SizedBox(width: 7),
                      ],
                      Flexible(
                        child: Text(
                          label.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(
                            10.5,
                            weight: FontWeight.w700,
                            color: gc.textTertiary,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Padding(
                    padding: const EdgeInsets.only(right: 96),
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, height: 1.1),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Padding(
                    padding: EdgeInsets.only(right: isRoutine && rest == null ? 0 : 84),
                    child: Row(
                      children: [
                        if (isRoutine && rest == null && fit.showMiniBody) ...[
                          MiniBody(sets: fit.routineMuscleSets(routine), height: 38),
                          const SizedBox(width: 10),
                        ],
                        Flexible(
                          child: Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary),
                          ),
                        ),
                        if (doneSession != null) ...[
                          const SizedBox(width: 4),
                          Icon(PhosphorIconsBold.caretRight, size: 12, color: gc.textTertiary),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: rest != null
                              ? t.trainAnyway
                              : done
                              ? t.trainAgain
                              : t.startWorkout,
                          icon: Ic.play,
                          height: 52,
                          bg: done || rest != null ? gc.bgRaised2 : null,
                          fg: done || rest != null ? gc.text : null,
                          onTap: next != null
                              ? () => showStartSheet(context)
                              : isRoutine
                              ? () => fit.startRoutine(routine)
                              : fit.startFocusWorkout,
                        ),
                      ),
                      if (isRoutine && !done && rest == null) ...[
                        const SizedBox(width: 10),
                        RoundAction(
                          label: t.moreOptions,
                          size: 52,
                          onTap: () => showTodayPlanMenu(context, routine),
                          child: Icon(PhosphorIconsBold.dotsThree, size: 22, color: gc.textSecondary),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (doneSession == null) return card;
    return Pressable(scale: 0.98, onTap: () => fit.openWorkout(doneSession), child: card);
  }

  Widget _weekCard(BuildContext context, GymColors gc) {
    final card = SoftCard(
      radius: 22,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: _WeekPager(day: (context, date) => _weekDay(context, gc, date)),
    );
    return _cap(card, 3);
  }

  Widget _cap(
    Widget child,
    int seed, {
    double radius = 22,
    double from = 0,
    double to = 1,
    double depth = 1,
  }) => fit.festive
      ? SnowCap(seed: seed, radius: radius, from: from, to: to, depth: depth, child: child)
      : child;

  Widget _weekDay(BuildContext context, GymColors gc, DateTime date) {
    final today = todayDate();
    final done = fit.isDateDone(date) && !fit.isDatePartial(date);
    final isToday = date == today;
    final isFuture = date.isAfter(today);
    final past = date.isBefore(fit.weekStartDate);
    final off = fit.dayOffOn(date);
    final session = fit.isSessionDate(date);
    final reason = off ?? (fit.restOn(date) ? 'rest' : null);
    final tint = off == null || done ? null : dayOffTint(gc, off);
    final ring = reason == null ? gc.ember : dayOffTint(gc, reason);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: session
          ? () => showDaySheet(context, date)
          : isToday && off == null
          ? () => fit.setCheckedIn(date, !fit.isCheckedIn(date))
          : fit.isCheckedIn(date) && !past
          ? () => fit.setCheckedIn(date, false)
          : () => showDayOffSheet(context, date),
      onLongPress: session ? null : () => showDayOffSheet(context, date),
      child: Opacity(
        opacity: isFuture && tint == null ? 0.5 : 1,
        child: Column(
          children: [
            Text(
              t.weekdayInitial(date.weekday),
              style: AppTheme.f(
                10,
                weight: FontWeight.w700,
                color: isToday ? gc.text : gc.textTertiary,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 9),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: done ? gc.ember : tint?.withValues(alpha: 0.2) ?? gc.bgRaised2,
                shape: BoxShape.circle,
                border: isToday && !done ? Border.all(color: ring, width: 2) : null,
              ),
              child: done
                  ? Center(child: SvgPathIcon(Ic.checkBold, size: 13, color: gc.onEmber))
                  : off != null
                  ? Icon(dayOffFill(off), size: 15, color: tint)
                  : fit.restOn(date)
                  ? Icon(PhosphorIconsFill.bed, size: 14, color: gc.sage)
                  : past
                  ? Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${date.day}',
                          style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textTertiary),
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _weekStats(BuildContext context, GymColors gc) {
    return _cap(_weekStatsCard(context, gc), 5, to: 0.42, depth: 0.85);
  }

  Widget _weekStatsCard(BuildContext context, GymColors gc) {
    return SoftCard(
      radius: 22,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _stat(gc, t.volume, fit.volumeValue(fit.volumeThisWeekKg), unit: fit.volumeUnit),
                ),
                Expanded(child: _stat(gc, t.statSets, '${fit.weekSetCount}')),
                Expanded(child: _stat(gc, t.prs, '${fit.prsThisWeek}')),
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => showWeeklyGoalSheet(context),
            child: Column(
              children: [
                GoalRing(pct: fit.goalPct.toDouble(), size: 44),
                const SizedBox(height: 7),
                Text(
                  t.goalDaysShort(fit.daysDoneThisWeek, fit.weeklyTarget),
                  style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(GymColors gc, String label, String value, {String unit = ''}) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FitText(
            label.toUpperCase(),
            style: AppTheme.f(9.5, weight: FontWeight.w600, color: gc.textTertiary, letterSpacing: 0.9),
          ),
          const SizedBox(height: 6),
          Ltr(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: RollIn(
                      value,
                      style: AppTheme.f(23, weight: FontWeight.w800, color: gc.text),
                    ),
                  ),
                ),
                if (unit.isNotEmpty) ...[
                  const SizedBox(width: 3),
                  Text(
                    unit,
                    style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoNudge(GymColors gc) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: fit.goMoments,
      child: SoftCard(
        radius: 22,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Row(
          children: [
            Icon(PhosphorIconsRegular.camera, size: 19, color: gc.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.photoDueNow, style: AppTheme.f(14.5, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(
                    t.photoInterval(fit.photoIntervalDays),
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary),
                  ),
                ],
              ),
            ),
            Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _recCard(GymColors gc, Exercise ex) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => fit.openExercise(ex.id),
      child: Container(
        width: 132,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExerciseMedia(ex: ex, height: 88, radius: 12),
            const SizedBox(height: 9),
            Expanded(
              child: Text(
                exerciseName(ex),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(12, weight: FontWeight.w600, color: gc.text, height: 1.25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showWeeklyGoalSheet(BuildContext context) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(titleCase(t.weeklyGoal), subtitle: t.sessionsLogged(fit.sessionsThisWeek)),
            const SizedBox(height: 20),
            Center(
              child: StepperControl(
                value: t.perWeek(fit.profile.weeklyGoal),
                minWidth: 148,
                onDec: () => setSheet(() => fit.updateProfile(weeklyGoalDelta: -1)),
                onInc: () => setSheet(() => fit.updateProfile(weeklyGoalDelta: 1)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              t.onbGoalWhy,
              textAlign: TextAlign.center,
              style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45),
            ),
            const SizedBox(height: 22),
            PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
          ],
        ),
      ),
    ),
  );
}

class _WeekPager extends StatefulWidget {
  const _WeekPager({required this.day});

  final Widget Function(BuildContext context, DateTime date) day;

  @override
  State<_WeekPager> createState() => _WeekPagerState();
}

class _WeekPagerState extends State<_WeekPager> {
  final _pages = PageController(keepPage: false);
  final _back = ValueNotifier(0);
  final _past = ValueNotifier(false);

  @override
  void dispose() {
    _pages.dispose();
    _back.dispose();
    _past.dispose();
    super.dispose();
  }

  bool _settled(ScrollEndNotification _) {
    _past.value = (_pages.page ?? 0).round() > 0;
    return false;
  }

  void _go(int page) =>
      _pages.animateToPage(page, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);

  Widget _arrow(GymColors gc, bool older) => Semantics(
    button: true,
    label: older ? t.weekOlder : t.weekNewer,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _go(_back.value + (older ? 1 : -1)),
      child: SizedBox(
        width: 22,
        height: 44,
        child: Align(
          alignment: older ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Icon(
              older ? PhosphorIconsBold.caretLeft : PhosphorIconsBold.caretRight,
              size: 10,
              color: gc.textTertiary,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _shown(bool Function(int back) when, Widget child) => ValueListenableBuilder<int>(
    valueListenable: _back,
    child: child,
    builder: (context, back, child) => when(back) ? child! : const SizedBox(),
  );

  Widget _range(GymColors gc) {
    final start = shiftDays(fit.weekStartDate, -7 * _back.value);
    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: !_past.value
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 12, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${t.shortDate(start)} – ${t.shortDate(shiftDays(start, 6))}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Pill(
                    label: t.nutritionToday,
                    bg: gc.bgRaised2,
                    fg: gc.text,
                    hPad: 14,
                    vPad: 6,
                    fontSize: 12,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      _back.value > 2 ? _pages.jumpToPage(0) : _go(0);
                    },
                  ),
                ],
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final weeks = fit.weeksToLookBack;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListenableBuilder(listenable: Listenable.merge([_back, _past]), builder: (context, _) => _range(gc)),
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(10) * 1.5 + 43,
          child: Stack(
            children: [
              NotificationListener<ScrollEndNotification>(
                onNotification: _settled,
                child: PageView.builder(
                  key: const ValueKey('home-weeks'),
                  controller: _pages,
                  physics: const _WeekPhysics(),
                  allowImplicitScrolling: true,
                  reverse: true,
                  itemCount: weeks + 1,
                  onPageChanged: (page) {
                    HapticFeedback.selectionClick();
                    _back.value = page;
                  },
                  itemBuilder: (context, page) {
                    final first = shiftDays(fit.weekStartDate, -7 * page);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [for (var i = 0; i < 7; i++) widget.day(context, shiftDays(first, i))],
                      ),
                    );
                  },
                ),
              ),
              PositionedDirectional(
                start: 0,
                bottom: -1.5,
                child: _shown((back) => back < weeks, _arrow(gc, true)),
              ),
              PositionedDirectional(
                end: 0,
                bottom: -1.5,
                child: _shown((back) => back > 0, _arrow(gc, false)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WeekPhysics extends PageScrollPhysics {
  const _WeekPhysics({super.parent});

  @override
  _WeekPhysics applyTo(ScrollPhysics? ancestor) => _WeekPhysics(parent: buildParent(ancestor));

  @override
  SpringDescription get spring => SpringDescription.withDampingRatio(mass: 0.5, stiffness: 320, ratio: 1);
}
