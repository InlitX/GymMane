import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:home_widget/home_widget.dart';

import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/home_widget_views.dart';
import 'nutrition_widgets.dart';
import 'widget_group.dart';

class HomeWidgetBridge {
  HomeWidgetBridge._();

  static const _pkg = 'com.gymmane.app';
  static String get appGroup => WidgetGroup.id;
  static const heatmapKey = 'heatmap_img';
  static const statsKey = 'stats_img';
  static const bodyKey = 'body_img';
  static const musclesKey = 'muscles_img';
  static const todayKey = 'today_img';
  static const todayPlanKey = 'today_plan_img';
  static const todayRestKey = 'today_rest_img';
  static const todayNextKey = 'today_next_img';
  static const todayMiniKey = 'today_mini_img';
  static const weekKey = 'week_img';
  static const weekFreshKey = 'week_fresh_img';
  static const darkKey = 'widget_dark';
  static const themeKey = 'widget_theme';
  static const bodyDays = 7;
  static const monthKey = 'month_img';
  static const monthNextKey = 'month_next_img';
  static bool get _ios => !kIsWeb && Platform.isIOS;
  static bool get _supported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);
  static bool _groupReady = false;
  static Timer? _debounce;
  static Future<void>? _job;
  static String? _allPainted;
  static final Set<String> _forced = {};

  static void update() {
    if (!_supported) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), _run);
  }

  static Future<void> _run() async {
    while (_job != null) {
      await _job;
    }
    final job = _paint();
    _job = job;
    try {
      await job;
    } finally {
      _job = null;
    }
  }

  static Future<void> updateNow({String? provider}) {
    if (provider != null) _forced.add(provider);
    _debounce?.cancel();
    return _run();
  }

  static Future<void> _paint() async {
    try {
      if (_ios && await WidgetGroup.open() == null) return;
      final today = _stamp(todayDate());
      final everyone = _allPainted != today;
      final placed = _ios
          ? null
          : {
              ..._forced,
              for (final w in await HomeWidget.getInstalledWidgets()) w.androidClassName?.split('.').last,
            };
      _forced.clear();
      if (placed != null && placed.isEmpty) return;
      final installed = everyone ? null : placed;
      bool wants(String provider) =>
          installed == null ||
          installed.contains(provider) ||
          (provider == 'TodayWidgetProvider' && installed.contains('TodayMiniWidgetProvider'));
      if (_ios && !_groupReady) {
        await HomeWidget.setAppGroupId(appGroup);
        _groupReady = true;
      }
      final pref = fit.themePref;
      final darkColors = pref == 'amoled' ? GymColors.amoled : GymColors.dark;
      final glass = fit.widgetGlass && !_ios;
      GymColors ink(GymColors c) => glass ? glassWidgetColors(c) : c;
      GymColors look(GymColors c) => _ios ? ink(c) : ink(c).copyWith(bgRaised: const Color(0x00000000));
      Color card(GymColors c) => glass ? c.bgRaised.withValues(alpha: fit.widgetOpacity / 100) : c.bgRaised;
      final dayBase = pref == 'dark' || pref == 'amoled' ? darkColors : GymColors.light;
      final nightBase = pref == 'light' ? GymColors.light : darkColors;
      final day = look(dayBase);
      final night = identical(dayBase, nightBase) ? day : look(nightBase);
      if (!_ios) {
        await HomeWidget.saveWidgetData<String>('widget_card', _hex(card(dayBase)));
        await HomeWidget.saveWidgetData<String>('widget_card_night', _hex(card(nightBase)));
      }
      final framed = !_ios;
      const heatmapSize = Size(320, 150);
      const statsSize = Size(155, 155);
      final bodySize = _ios ? const Size(320, 336) : const Size(320, 220);
      final todaySize = _ios ? const Size(155, 155) : const Size(120, 120);
      const weekSize = Size(320, 150);
      const musclesSize = Size(320, 220);
      final week = [for (var i = 0; i < 7; i++) fit.isDayDone(i) && !fit.isDayPartial(i)];
      const monthSize = Size(240, 240);
      final month = DateTime(todayDate().year, todayDate().month);
      final monthNext = DateTime(month.year, month.month + 1);
      final monthDone = [
        for (var d = 1; d <= MonthWidgetView.daysOf(month); d++)
          fit.isDateDone(DateTime(month.year, month.month, d)) && !fit.isDatePartial(DateTime(month.year, month.month, d)),
      ];
      final levels = fit.heatmapWeeksFor(26);
      final heat = fit.muscleHeatOver(bodyDays);
      final todayPlan = fit.todayRoutine;
      final plannedToday = todayPlan != null;
      final tomorrow = shiftDays(todayDate(), 1);
      final nextPlan = fit.routineOn(tomorrow);

      final views = <(String, String, Size, Widget Function(GymColors))>[
        (
          'HeatmapWidgetProvider',
          heatmapKey,
          heatmapSize,
          (gc) => HeatmapWidgetView(
                gc: gc,
                levels: levels,
                streak: fit.currentStreak,
                size: heatmapSize,
                framed: framed,
              ),
        ),
        (
          'StatsWidgetProvider',
          statsKey,
          statsSize,
          (gc) => StatsWidgetView(
                gc: gc,
                streak: fit.currentStreak,
                sessionsThisWeek: fit.daysDoneThisWeek,
                goalPct: fit.goalPct,
                size: statsSize,
                framed: framed,
              ),
        ),
        (
          'BodyWidgetProvider',
          bodyKey,
          bodySize,
          (gc) => BodyWidgetView(
                gc: gc,
                intensity: heat,
                days: bodyDays,
                size: bodySize,
                framed: framed,
              ),
        ),
        if (!_ios)
          (
            'MusclesWidgetProvider',
            musclesKey,
            musclesSize,
            (gc) => MusclesWidgetView(gc: gc, rows: fit.muscleProgress(7), size: musclesSize, framed: framed),
          ),
        (
          'TodayWidgetProvider',
          todayKey,
          todaySize,
          (gc) => TodayWidgetView(
                gc: gc,
                done: fit.todayPlanDone,
                planned: plannedToday,
                rest: !plannedToday,
                streak: fit.currentStreak,
                label: todayPlan == null ? null : fit.routineTitle(todayPlan),
                size: todaySize,
                framed: framed,
              ),
        ),
        if (nextPlan != null)
          (
            'TodayWidgetProvider',
            todayNextKey,
            todaySize,
            (gc) => TodayWidgetView(
                  gc: gc,
                  done: false,
                  planned: true,
                  streak: 0,
                  label: fit.routineTitle(nextPlan),
                  size: todaySize,
                  framed: framed,
                ),
          ),
        for (final (key, done, planned, rest) in [
          (todayPlanKey, false, true, false),
          (todayRestKey, false, false, true),
          if (!_ios) (todayMiniKey, fit.todayPlanDone, plannedToday, !plannedToday),
        ])
          (
            'TodayWidgetProvider',
            key,
            todaySize,
            (gc) => TodayWidgetView(
                  gc: gc,
                  done: done,
                  planned: planned,
                  rest: rest,
                  streak: 0,
                  size: todaySize,
                  framed: framed,
                ),
          ),
        (
          'WeekWidgetProvider',
          weekKey,
          weekSize,
          (gc) => WeekWidgetView(gc: gc, done: week, goal: fit.weeklyTarget, size: weekSize, framed: framed),
        ),
        (
          'WeekWidgetProvider',
          weekFreshKey,
          weekSize,
          (gc) => WeekWidgetView(
                gc: gc,
                done: List.filled(7, false),
                goal: fit.weeklyTarget,
                size: weekSize,
                framed: framed,
              ),
        ),
        if (!_ios)
          for (final (key, first, days) in [
            (monthKey, month, monthDone),
            (monthNextKey, monthNext, const <bool>[]),
          ])
            (
              'MonthWidgetProvider',
              key,
              monthSize,
              (gc) => MonthWidgetView(gc: gc, month: first, done: days, size: monthSize, framed: framed),
            ),
      ];
      for (final (provider, key, size, build) in views) {
        if (!wants(provider)) continue;
        await _render(build(day), key, size);
        if (!identical(day, night)) {
          await _render(build(night), '${key}_night', size);
        } else {
          final path = await HomeWidget.getWidgetData<String>(key);
          if (path != null) await HomeWidget.saveWidgetData<String>('${key}_night', path);
        }
      }
      if (NutritionWidgets.providers.any(wants)) {
        await NutritionWidgets.paint(render: _render, wants: wants, day: day, night: night, framed: framed);
      }
      final now = todayDate();
      if (everyone) _allPainted = today;
      await HomeWidget.saveWidgetData<String>('day_cutoff', '$dayCutoffHour');
      await HomeWidget.saveWidgetData<String>('today_stamp', _stamp(now));
      final plan = [
        for (var d = 1; d <= 7; d++) fit.routineOn(shiftDays(now, d - now.weekday)) != null ? '1' : '0',
      ];
      await HomeWidget.saveWidgetData<String>('today_week', plan.join());
      await HomeWidget.saveWidgetData<String>('today_next_stamp', nextPlan == null ? (_ios ? '' : null) : _stamp(tomorrow));
      await HomeWidget.saveWidgetData<String>('week_start', _stamp(fit.weekStartDate));
      await HomeWidget.saveWidgetData<String>('week_first', '${fit.weekStartDay}');
      await HomeWidget.saveWidgetData<String>('week_done', [for (final d in week) d ? '1' : '0'].join());
      await HomeWidget.saveWidgetData<String>(
          'week_geo', WeekWidgetView.geometry(weekSize, framed: framed).map((v) => v.toStringAsFixed(5)).join(','));
      await HomeWidget.saveWidgetData<String>('week_ring', _hex(day.ember));
      await HomeWidget.saveWidgetData<String>('week_ring_night', _hex(night.ember));
      if (!_ios) {
        String geo(DateTime m) =>
            MonthWidgetView.geometry(m, monthSize, framed: framed).map((v) => v.toStringAsFixed(5)).join(',');
        await HomeWidget.saveWidgetData<String>('month_stamp', _stamp(month).substring(0, 7));
        await HomeWidget.saveWidgetData<String>('month_next_stamp', _stamp(monthNext).substring(0, 7));
        await HomeWidget.saveWidgetData<String>('month_geo', geo(month));
        await HomeWidget.saveWidgetData<String>('month_next_geo', geo(monthNext));
        await HomeWidget.saveWidgetData<String>('month_done', [for (final d in monthDone) d ? '1' : '0'].join());
        await HomeWidget.saveWidgetData<String>('month_ring', _hex(day.ember));
        await HomeWidget.saveWidgetData<String>('month_ring_night', _hex(night.ember));
      }
      if (_ios) {
        await HomeWidget.saveWidgetData<bool>(darkKey, fit.dark);
        await HomeWidget.saveWidgetData<String>(themeKey, pref);
        await HomeWidget.saveWidgetData<String>('widget_card', _hex(card(dayBase)));
        await HomeWidget.saveWidgetData<String>('widget_card_night', _hex(card(nightBase)));
        for (final kind in const ['WaterWidget', 'ProteinWidget', 'KcalWidget']) {
          await HomeWidget.updateWidget(iOSName: kind);
        }
      }

      for (final (android, ios) in const [
        ('HeatmapWidgetProvider', 'HeatmapWidget'),
        ('BodyWidgetProvider', 'BodyWidget'),
        ('TodayWidgetProvider', 'TodayWidget'),
        ('StatsWidgetProvider', 'StatsWidget'),
        ('WeekWidgetProvider', 'WeekWidget'),
      ]) {
        if (wants(android)) await _reload(android, ios);
      }
      if (!_ios) {
        if (wants('TodayWidgetProvider')) await _reload('TodayMiniWidgetProvider', 'TodayMiniWidgetProvider');
        if (wants('MusclesWidgetProvider')) await _reload('MusclesWidgetProvider', 'MusclesWidgetProvider');
        for (final android in NutritionWidgets.providers) {
          if (wants(android)) await _reload(android, android);
        }
        if (wants('MonthWidgetProvider')) await _reload('MonthWidgetProvider', 'MonthWidgetProvider');
      }
    } catch (e) {
      debugPrint('HomeWidgetBridge.update falló: $e');
    }
  }

  static String _stamp(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String _hex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';

  static Future<void> _render(Widget view, String key, Size size) =>
      HomeWidget.renderFlutterWidget(view, key: key, logicalSize: size, pixelRatio: 3);

  static Future<void> _reload(String android, String ios) => HomeWidget.updateWidget(
        qualifiedAndroidName: '$_pkg.$android',
        iOSName: ios,
      );
}
