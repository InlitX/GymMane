import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:home_widget/home_widget.dart';

import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/home_widget_views.dart';
import 'nutrition_widgets.dart';
import 'steps_widget.dart';
import 'widget_facts.dart';
import 'widget_group.dart';

class HomeWidgetBridge {
  HomeWidgetBridge._();

  static const _pkg = 'com.gymmane.app';
  static String get appGroup => WidgetGroup.id;
  static const darkKey = 'widget_dark';
  static const themeKey = 'widget_theme';
  static const providers = [
    'HeatmapWidgetProvider',
    'BodyWidgetProvider',
    'TodayWidgetProvider',
    'TodayMiniWidgetProvider',
    'StatsWidgetProvider',
    'WeekWidgetProvider',
    'MonthWidgetProvider',
    'MusclesWidgetProvider',
    WidgetFacts.session,
    StepsWidget.provider,
    ...NutritionWidgets.providers,
  ];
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
      bool wants(String provider) => installed == null || installed.contains(provider);
      if (_ios && !_groupReady) {
        await HomeWidget.setAppGroupId(appGroup);
        _groupReady = true;
      }
      final pref = fit.themePref;
      final darkColors = pref == 'amoled' ? GymColors.amoled : GymColors.dark;
      final glass = fit.widgetGlass && !_ios;
      GymColors ink(GymColors c) => glass ? glassWidgetColors(c) : c;
      GymColors look(GymColors c) => ink(c).copyWith(bgRaised: const Color(0x00000000));
      Color card(GymColors c) => glass ? c.bgRaised.withValues(alpha: fit.widgetOpacity / 100) : c.bgRaised;
      final dayBase = pref == 'dark' || pref == 'amoled' ? darkColors : GymColors.light;
      final nightBase = pref == 'light' ? GymColors.light : darkColors;
      final day = look(dayBase);
      final night = identical(dayBase, nightBase) ? day : look(nightBase);
      await HomeWidget.saveWidgetData<String>('widget_card', _hex(card(dayBase)));
      await HomeWidget.saveWidgetData<String>('widget_card_night', _hex(card(nightBase)));
      await WidgetFacts.save(day: day, night: night, wants: wants);
      await NutritionWidgets.save(wants: wants, day: day, night: night);
      if (wants(StepsWidget.provider)) await StepsWidget.save(day: day, night: night);
      if (everyone) _allPainted = today;
      await HomeWidget.saveWidgetData<String>('day_cutoff', '$dayCutoffHour');
      if (_ios) {
        await HomeWidget.saveWidgetData<bool>(darkKey, fit.dark);
        await HomeWidget.saveWidgetData<String>(themeKey, pref);
      }
      for (final provider in providers) {
        if (wants(provider)) await _reload(provider);
      }
    } catch (e) {
      debugPrint('HomeWidgetBridge.update falló: $e');
    }
  }

  static String _stamp(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String _hex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';

  static Future<void> _reload(String provider) => HomeWidget.updateWidget(
        qualifiedAndroidName: '$_pkg.$provider',
        iOSName: provider.replaceFirst('Provider', ''),
      );
}
