import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/desktop.dart';
import '../l10n/l10n.dart';
import '../models/profile.dart';
import '../services/route_import.dart';
import '../widgets/activity_guide.dart';
import '../widgets/hevy_paste_sheet.dart';
import '../services/graphics_mode.dart';
import '../services/alarm_store.dart';
import '../services/auto_backup.dart';
import '../services/backup_zip.dart';
import '../services/fit_file.dart';
import '../services/gpx_file.dart';
import '../services/fitnotes_backup.dart';
import '../services/flex_backup.dart';
import '../services/gymkeeper_backup.dart';
import '../services/heart_rate.dart';
import '../services/home_widget_bridge.dart';
import '../services/notif_sound.dart';
import '../services/rest_alarm.dart';
import '../services/realm_reader.dart';
import '../services/sqlite_reader.dart';
import '../services/workout_import.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../services/app_icon.dart';
import '../services/nfc_tags.dart';
import '../services/quick_tiles.dart';
import '../services/watch_link.dart';
import 'help_topics.dart';
import '../widgets/app_icon_sheet.dart';
import '../widgets/nfc_sheet.dart';
import '../widgets/quick_tiles_sheet.dart';
import '../widgets/watch_sheet.dart';
import '../widgets/auto_backup_sheet.dart';
import '../widgets/body_rulers.dart';
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/file_thumb.dart';
import '../widgets/glass.dart';
import '../widgets/health_cards.dart';
import '../widgets/home_cards_panel.dart';
import '../widgets/import_card.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/photo_source_sheet.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/report_sheet.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/settings_showcase.dart';
import '../widgets/sheet_page.dart';
import '../widgets/steps_card.dart';
import '../widgets/svg_icon.dart';
import '../widgets/timer_panel.dart';
import '../widgets/ui_kit.dart';
import '../widgets/voice_sheet.dart';
import '../widgets/widget_glass_sheet.dart';
import '../widgets/widget_showcase.dart';
import 'profile_screen.dart';
import 'strava_sheet.dart';

import '../services/host.dart';
import '../services/librepods_hrm.dart';
import '../services/file_share.dart';
import '../services/server/server_link.dart';
import '../widgets/server_card.dart';
import 'about_screen.dart';

const _kRepoUrl = 'https://github.com/InlitX/GymMane';
const _kBugUrl = '$_kRepoUrl/issues/new?labels=bug';
const _kFeatureUrl = '$_kRepoUrl/issues/new?labels=enhancement';
const _kKofiUrl = 'https://ko-fi.com/inlitx';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.section});

  final String? section;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final id = section;
    WidgetShowcase.warm(context);
    if (id == null && DesktopScope.of(context)) {
      _deskOn = true;
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: 400, child: _SettingsHome(screen: this)),
          const SizedBox(width: 30),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: _desk,
              builder: (context, sec, _) => RiseScope(
                id: 'settings-$sec',
                once: false,
                child: SingleChildScrollView(
                  key: ValueKey(sec),
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.fromLTRB(0, 112, 32, 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 4, bottom: 18),
                        child: Text(
                          titleCase(_sectionTitle(sec)),
                          style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text),
                        ),
                      ),
                      if (sec == 'about')
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 720),
                            child: const AboutScreen(embedded: true),
                          ),
                        )
                      else
                        ...riseAll(_sectionBody(context, gc, sec)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }
    if (id == null) {
      _deskOn = false;
      return _SettingsHome(screen: this);
    }
    return RiseScope(
      id: 'settings-$id',
      once: false,
      child: SheetPage(
        title: titleCase(_sectionTitle(id)),
        eyebrow: t.settings,
        onBack: fit.popRoute,
        children: riseAll(_sectionBody(context, gc, id)),
      ),
    );
  }

  List<Widget> _sectionBody(BuildContext context, GymColors gc, String id) {
    switch (id) {
      case 'general':
        return [
          _card(gc, [
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.moon,
              t.theme,
              [
                ('system', t.themeAuto, PhosphorIconsRegular.circleHalf),
                ('dark', t.darkTheme, PhosphorIconsRegular.moon),
                ('amoled', t.amoledTheme, PhosphorIconsRegular.moonStars),
                ('light', t.lightTheme, PhosphorIconsRegular.sun),
              ],
              () => fit.themePref,
              fit.setThemePref,
              hint: t.themeAutoHint,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _editLanguage(context),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.translate,
                t.languageLabel,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      languageNameOf(fit.language),
                      style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                    ),
                    const SizedBox(width: 6),
                    Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  ],
                ),
              ),
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.scales,
              t.unitsLabel,
              SegToggle([
                SegOption('kg', fit.units == 'kg', () => fit.setUnits('kg')),
                SegOption('lb', fit.units == 'lb', () => fit.setUnits('lb')),
              ]),
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.ruler,
              t.lengthUnitsLabel,
              SegToggle([
                SegOption('cm', !fit.isInches, () => fit.setLengthUnits('cm')),
                SegOption('in', fit.isInches, () => fit.setLengthUnits('in')),
              ]),
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.calendarBlank,
              t.weekStartSetting,
              [
                for (final d in SettingsState.weekStarts)
                  ('$d', t.weekday(d), PhosphorIconsRegular.calendarBlank),
              ],
              () => '${fit.weekStartDay}',
              (v) => fit.setWeekStart(int.parse(v)),
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.moonStars,
              t.dayStartSetting,
              [
                for (var h = 0; h <= kMaxDayCutoff; h++)
                  (
                    '$h',
                    h == 0 ? t.dayStartMidnight : t.clockTime(DateTime(2000, 1, 1, h)),
                    h == 0 ? PhosphorIconsRegular.moon : PhosphorIconsRegular.moonStars,
                  ),
              ],
              () => '$dayCutoffHour',
              (v) => fit.setDayCutoff(int.parse(v)),
              hint: t.dayStartHint,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleStreakByGoal,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.flame,
                t.streakByGoalSetting,
                TinySwitch(on: fit.streakByGoal),
              ),
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.calendarDots,
              t.heatRangeSetting,
              [
                ('weeks', t.heatRangeWeeks, PhosphorIconsRegular.squaresFour),
                ('year', t.heatRangeYear, PhosphorIconsRegular.calendarDots),
              ],
              () => fit.heatmapRange,
              fit.setHeatmapRange,
              hint: t.heatRangeHint,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleHeatmapLabels,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.gridNine,
                t.heatmapLabelsSetting,
                TinySwitch(on: fit.heatmapLabels),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _editBackground(context),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.image,
                t.background,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _bgName(fit.bgPattern),
                      style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                    ),
                    const SizedBox(width: 6),
                    Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  ],
                ),
              ),
            ),
            if (AppIcon.available)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showAppIconSheet(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.appWindow,
                  t.appIcon,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ValueListenableBuilder<String>(
                        valueListenable: AppIcon.current,
                        builder: (_, _, _) => AppIconThumb(AppIcon.style, size: 26),
                      ),
                      const SizedBox(width: 8),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                ),
              ),

            if (fit.festiveSeason)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: fit.toggleFestive,
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.snowflake,
                  t.festiveSetting,
                  TinySwitch(on: fit.festiveOn),
                  hint: t.festiveSettingHint,
                ),
              ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _performanceSheet(context),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.lightning,
                t.perfSetting,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 128),
                      child: Text(
                        _perfName(fit.perfLevel),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  ],
                ),
              ),
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.textAa,
              t.textSizeSetting,
              [
                ('small', t.textSizeSmall, PhosphorIconsRegular.textAa),
                ('normal', t.textSizeNormal, PhosphorIconsRegular.textAa),
                ('large', t.textSizeLarge, PhosphorIconsRegular.textAa),
              ],
              () => fit.textSize,
              fit.setTextSize,
              hint: t.textSizeHint,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleAi,
              child: _prefRow(gc, PhosphorIconsRegular.sparkle, t.aiSetting, TinySwitch(on: fit.aiOn)),
            ),
            GestureDetector(
              key: const ValueKey('settings-period-tracking'),
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.setPeriodTrackingEnabled(!fit.periodTrackingEnabled),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.drop,
                t.periodTracking,
                TinySwitch(on: fit.periodTrackingEnabled),
                hint: t.periodTrackingHint,
              ),
            ),
            if (fit.periodTrackingEnabled)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => fit.pushRoute('period'),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.calendarBlank,
                  t.periodLogTitle,
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  hint: t.periodCalendarIntro,
                ),
              ),
          ]),
          const SizedBox(height: 22),
          const LookShowcase(),
        ];
      case 'training':
        return [
          _subhead(gc, t.settingsRests, top: 6),
          _card(gc, [
            _prefRow(
              gc,
              PhosphorIconsRegular.timer,
              t.restTimer,
              StepperControl(
                value: fit.restSeconds == 0 ? t.restOff : clockLabel(fit.restSeconds),
                minWidth: 48,
                btnSize: 28,
                gap: 10,
                fontSize: 14,
                onDec: () => fit.setRestSeconds(fit.restSeconds - 15),
                onInc: () => fit.setRestSeconds(fit.restSeconds + 15),
                onEdit: () async {
                  final v = await askRuler(
                    context,
                    title: t.restTimer,
                    value: fit.restSeconds.toDouble(),
                    min: 0,
                    max: 600,
                    step: 5,
                    majorEvery: 6,
                    format: (v) => clockLabel(v.round()),
                    tickLabel: (v) => clockLabel(v.round()),
                  );
                  if (v != null) fit.setRestSeconds(v.round());
                },
              ),
              hint: t.restRowHint,
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.fire,
              t.warmupRest,
              StepperControl(
                value: fit.warmupRestSeconds == 0 ? t.restOff : clockLabel(fit.warmupRestSeconds),
                minWidth: 48,
                btnSize: 28,
                gap: 10,
                fontSize: 14,
                onDec: () => fit.setWarmupRest(fit.warmupRestSeconds - 5),
                onInc: () => fit.setWarmupRest(fit.warmupRestSeconds == 0 ? 45 : fit.warmupRestSeconds + 5),
                onEdit: () async {
                  final v = await askRuler(
                    context,
                    title: t.warmupRest,
                    value: fit.warmupRestSeconds.toDouble(),
                    min: 0,
                    max: 300,
                    step: 5,
                    majorEvery: 6,
                    format: (v) => clockLabel(v.round()),
                    tickLabel: (v) => clockLabel(v.round()),
                  );
                  if (v != null) fit.setWarmupRest(v.round());
                },
              ),
              hint: t.warmupRestHint,
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.timer,
              t.miniRest,
              StepperControl(
                value: fit.miniRestSeconds == 0 ? t.restOff : clockLabel(fit.miniRestSeconds),
                minWidth: 48,
                btnSize: 28,
                gap: 10,
                fontSize: 14,
                onDec: () => fit.setMiniRest(fit.miniRestSeconds - 5),
                onInc: () => fit.setMiniRest(fit.miniRestSeconds + 5),
                onEdit: () async {
                  final v = await askRuler(
                    context,
                    title: t.miniRest,
                    value: fit.miniRestSeconds.toDouble(),
                    min: 0,
                    max: 180,
                    step: 5,
                    majorEvery: 6,
                    format: (v) => clockLabel(v.round()),
                    tickLabel: (v) => clockLabel(v.round()),
                  );
                  if (v != null) fit.setMiniRest(v.round());
                },
              ),
              hint: t.miniRestHint,
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.timer,
              t.changeRest,
              StepperControl(
                value: fit.changeRestSeconds == 0 ? t.restOff : clockLabel(fit.changeRestSeconds),
                minWidth: 48,
                btnSize: 28,
                gap: 10,
                fontSize: 14,
                onDec: () => fit.setChangeRest(fit.changeRestSeconds - 15),
                onInc: () => fit.setChangeRest(
                  fit.changeRestSeconds == 0 ? fit.restSeconds : fit.changeRestSeconds + 15,
                ),
                onEdit: () async {
                  final v = await askRuler(
                    context,
                    title: t.changeRest,
                    value: fit.changeRestSeconds.toDouble(),
                    min: 0,
                    max: 900,
                    step: 5,
                    majorEvery: 6,
                    format: (v) => clockLabel(v.round()),
                    tickLabel: (v) => clockLabel(v.round()),
                  );
                  if (v != null) fit.setChangeRest(v.round());
                },
              ),
              hint: t.changeRestHint,
            ),
            _prefRow(
              gc,
              PhosphorIconsRegular.arrowsLeftRight,
              t.sideRest,
              StepperControl(
                value: fit.sideRestSeconds == 0 ? t.restOff : clockLabel(fit.sideRestSeconds),
                minWidth: 48,
                btnSize: 28,
                gap: 10,
                fontSize: 14,
                onDec: () => fit.setSideRest(fit.sideRestSeconds - 5),
                onInc: () => fit.setSideRest(fit.sideRestSeconds == 0 ? 15 : fit.sideRestSeconds + 5),
                onEdit: () async {
                  final v = await askRuler(
                    context,
                    title: t.sideRest,
                    value: fit.sideRestSeconds.toDouble(),
                    min: 0,
                    max: 300,
                    step: 5,
                    majorEvery: 6,
                    format: (v) => clockLabel(v.round()),
                    tickLabel: (v) => clockLabel(v.round()),
                  );
                  if (v != null) fit.setSideRest(v.round());
                },
              ),
              hint: t.sideRestHint,
            ),
          ]),
          _subhead(gc, t.settingsDuring),
          _card(gc, [
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.gauge,
              t.effortSetting,
              [
                ('', t.restOff, PhosphorIconsRegular.prohibit),
                ('rpe', 'RPE', PhosphorIconsRegular.gauge),
                ('rir', 'RIR', PhosphorIconsRegular.arrowCounterClockwise),
              ],
              () => fit.effortMode,
              fit.setEffortMode,
              hint: t.effortHint,
              rowHint: t.effortRowHint,
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.barbell,
              t.weightStepSetting,
              [
                for (final s in fit.weightSteps)
                  ('$s', ltr('${fmt(s)} ${fit.units}'), PhosphorIconsRegular.barbell),
              ],
              () => '${fit.weightStep}',
              (v) => fit.setWeightStep(double.parse(v)),
              rowHint: t.weightStepHint,
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.trendUp,
              t.autoProgressSetting,
              [
                ('off', t.autoProgressOff, PhosphorIconsRegular.prohibit),
                ('weight', t.autoProgressWeight, PhosphorIconsRegular.barbell),
                ('reps', t.autoProgressReps, PhosphorIconsRegular.repeat),
              ],
              () => fit.autoProgress,
              fit.setAutoProgress,
              hint: t.autoProgressHint,
              rowHint: t.autoProgressRowHint,
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.feather,
              t.deloadSetting,
              [
                ('0', t.deloadOff, PhosphorIconsRegular.prohibit),
                for (final w in [4, 5, 6, 8]) ('$w', t.deloadEvery(w), PhosphorIconsRegular.calendarBlank),
              ],
              () => '${fit.deloadEvery}',
              (v) => fit.setDeloadEvery(int.parse(v)),
              hint: t.deloadHint,
              rowHint: fit.deloadEvery == 0
                  ? t.deloadRowHint
                  : (fit.deloadWeek ? t.deloadNow : t.deloadIn(fit.weeksToDeload)),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleAutoAdvance,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.skipForward,
                t.autoAdvance,
                TinySwitch(on: fit.autoAdvance),
                hint: t.autoAdvanceHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleAutoHold,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.hourglassMedium,
                t.autoHold,
                TinySwitch(on: fit.autoHold),
                hint: t.autoHoldHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleStartCountdown,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.timer,
                t.countdownSetting,
                TinySwitch(on: fit.startCountdown),
                hint: t.countdownHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleKeepScreenOn,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.sun,
                t.keepScreenOn,
                TinySwitch(on: fit.keepScreenOn),
                hint: t.keepScreenOnHint,
              ),
            ),
            if (HeartStrap.available)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _strapTap(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.heartbeat,
                  t.hrStrapSetting,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 120),
                        child: Text(
                          fit.strapId.isEmpty
                              ? t.hrStrapConnect
                              : (fit.strapName.isEmpty ? t.hrStrapSetting : fit.strapName),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: t.hrStrapHint,
                ),
              ),
            if (onAndroid)
              FutureBuilder<bool>(
                future: LibrePodsHrm.installed(),
                builder: (context, installed) => GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => fit.setLibrePodsHrm(!fit.librePodsHrm),
                  child: _prefRow(
                    gc,
                    PhosphorIconsRegular.headphones,
                    t.librePodsHrmSetting,
                    TinySwitch(on: fit.librePodsHrm),
                    hint: installed.data == false ? t.librePodsHrmMissing : t.librePodsHrmHint,
                  ),
                ),
              ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleAskCheckIn,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.moon,
                t.checkInSetting,
                TinySwitch(on: fit.askCheckIn),
                hint: t.checkInSettingHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleMuscleTune,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.equalizer,
                t.tuneSetting,
                TinySwitch(on: fit.muscleTune),
                hint: t.tuneSettingHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                fit.toggleVoiceCoach();
                if (fit.voiceCoach) showVoiceSheet(context);
              },
              child: _prefRow(
                gc,
                PhosphorIconsRegular.waveform,
                t.voiceSetting,
                TinySwitch(on: fit.voiceCoach),
                hint: t.voiceSettingHint,
                badge: BetaTag(t.sectionBeta, small: true),
              ),
            ),
            if (fit.voiceCoach)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _editVoiceLanguage(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.translate,
                  t.voiceLangLabel,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        fit.voiceLang == null ? t.voiceLangSame : languageNameOf(fit.voiceLang!),
                        style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                      ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                ),
              ),
            if (NfcTags.available)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showNfcSheet(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.contactlessPayment,
                  t.nfcRow,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!onIOS) ...[
                        Text(
                          fit.nfcTag ? t.nfcOn : t.nfcOff,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                        ),
                        const SizedBox(width: 6),
                      ],
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: t.nfcRowHint,
                ),
              ),
            if (QuickTiles.available)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showQuickTilesSheet(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.squaresFour,
                  t.qsRow,
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  hint: t.qsRowHint,
                ),
              ),
          ]),
          _subhead(gc, t.routines),
          _card(gc, [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleMiniBody,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.person,
                t.miniBodySetting,
                TinySwitch(on: fit.showMiniBody),
                hint: t.miniBodySettingHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleMultiPlan,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.stack,
                t.multiPlanSetting,
                TinySwitch(on: fit.multiPlan),
                hint: t.multiPlanSettingHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleLevelHints,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.stairs,
                t.levelHintsSetting,
                TinySwitch(on: fit.levelHints),
                hint: t.levelHintsHint,
              ),
            ),
          ]),
          _subhead(gc, t.settingsLook),
          _card(gc, [
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.rows,
              t.layoutSetting,
              [
                ('cards', t.layoutCards, PhosphorIconsRegular.cards),
                ('list', t.layoutList, PhosphorIconsRegular.listBullets),
              ],
              () => fit.sessionLayout,
              fit.setSessionLayout,
              hint: t.layoutHint,
              rowHint: t.layoutRowHint,
            ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.filmStrip,
              t.demoSizeTitle,
              [
                ('large', t.demoLarge, PhosphorIconsRegular.rectangle),
                ('small', t.demoSmall, PhosphorIconsRegular.square),
                ('off', t.demoOff, PhosphorIconsRegular.eyeSlash),
              ],
              () => fit.demoSize,
              fit.setDemoSize,
              rowHint: t.demoSizeRowHint,
            ),
            if (fit.demoSize != 'off')
              _choiceRow(
                context,
                gc,
                PhosphorIconsRegular.repeat,
                t.demoLoopTitle,
                [
                  ('always', t.demoLoopAlways, PhosphorIconsRegular.repeat),
                  ('short', t.demoLoopShort, PhosphorIconsRegular.timer),
                ],
                () => fit.demoLoop,
                fit.setDemoLoop,
                hint: t.demoLoopHint,
                rowHint: t.demoLoopRowHint,
              ),
          ]),
          const SizedBox(height: 18),
          _linkGroup(
            gc,
            [(PhosphorIconsRegular.mapPin, t.placesGear, fit.goPlaces)],
            hints: [t.placesGearHint],
          ),
        ];
      case 'alerts':
        return [
          _card(gc, [
            if (!kIsWeb)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _editTrainReminder(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.bellSimple,
                  t.trainReminder,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 150),
                        child: Text(
                          _reminderValue(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: t.trainReminderRowHint,
                ),
              ),
            if (onMobile)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showAppSheet<void>(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const _NotifSoundSheet(),
                ),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.musicNotes,
                  t.notifSoundSetting,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        NotifSound.uris.isEmpty ? t.notifSoundNormal : t.perfCustom,
                        style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                      ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: t.notifSoundRowHint,
                ),
              ),
            if (!kIsWeb)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _editAlarmSound(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.speakerHigh,
                  t.alarmSound,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 128),
                        child: Text(
                          fit.alarmSoundName ?? t.alarmDefaultName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: t.alarmSoundRowHint,
                ),
              ),
            _choiceRow(
              context,
              gc,
              PhosphorIconsRegular.vibrate,
              t.alarmStyleTitle,
              [
                ('loud', t.alarmStyleLoud, PhosphorIconsRegular.bellRinging),
                ('quiet', t.alarmStyleQuiet, PhosphorIconsRegular.bellSimpleSlash),
                ('vibrate', t.alarmStyleVibrate, PhosphorIconsRegular.vibrate),
              ],
              () => fit.alarmStyle,
              fit.setAlarmStyle,
              hint: t.alarmStyleHint,
              rowHint: t.alarmStyleRowHint,
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleRestGlow,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.sunDim,
                t.restGlowSetting,
                TinySwitch(on: fit.restGlow),
                hint: t.restGlowHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleToastSound,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.bellSimple,
                t.toastSoundSetting,
                TinySwitch(on: fit.toastSound),
                hint: t.toastSoundHint,
              ),
            ),
            if (!kIsWeb && !fit.alarmAllowed) ...[
              const SizedBox(height: 14),
              _alarmWarning(context, gc),
              const SizedBox(height: 14),
            ],
          ]),
          const SizedBox(height: 22),
          const AlertsShowcase(),
        ];
      case 'home':
        return [
          HomeCardsPanel(
            onSteps: () async {
              if (await fit.setStepsOn(!fit.stepsOn) || !context.mounted) return;
              showStepsSheet(context);
            },
          ),
          const SizedBox(height: 22),
          _card(gc, [
            GestureDetector(
              key: const ValueKey('period-tracking-setting'),
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.setPeriodTrackingEnabled(!fit.periodTrackingEnabled),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.drop,
                t.periodTracking,
                TinySwitch(on: fit.periodTrackingEnabled),
                hint: t.periodTrackingHint,
              ),
            ),
            if (fit.periodTrackingEnabled)
              GestureDetector(
                key: const ValueKey('period-log-setting-link'),
                behavior: HitTestBehavior.opaque,
                onTap: () => fit.pushRoute('period'),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.calendarBlank,
                  t.periodSettingsOpenCalendar,
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ),
              ),
          ]),
          const SizedBox(height: 22),
          _card(gc, [
            if (fit.stepsAvailable)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showHealthPicker(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.heartbeat,
                  t.healthSetting,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (fit.healthShown.isNotEmpty || fit.stepsOn)
                        Text(
                          '${fit.healthShown.length + (fit.stepsOn ? 1 : 0)}',
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
                        ),
                      const SizedBox(width: 6),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                  hint: health(t.healthSettingHint),
                ),
              ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.toggleGamification,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.medal,
                t.gamificationSetting,
                TinySwitch(on: fit.gamification),
                hint: t.gamificationHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.setNutritionBeta(!fit.nutritionBeta),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.forkKnife,
                t.nutritionBeta,
                TinySwitch(on: fit.nutritionBeta),
                hint: t.nutritionBetaHint,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.togglePass,
              child: _prefRow(
                gc,
                PhosphorIconsRegular.qrCode,
                t.gymPass,
                TinySwitch(on: fit.passOn),
                hint: t.gymPassSettingHint,
              ),
            ),
          ]),
          if (fit.nutritionBeta) ...[
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 0, 12),
              child: Text(
                t.nutritionAboutTitle.toUpperCase(),
                style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (icon, title, body) in [
                    (PhosphorIconsRegular.barbell, t.nutritionAboutWhatTitle, t.nutritionAboutWhat),
                    (PhosphorIconsRegular.shieldCheck, t.nutritionAboutScanTitle, t.nutritionAboutScan),
                    (PhosphorIconsRegular.deviceMobile, t.nutritionAboutLocalTitle, t.nutritionAboutLocal),
                    (PhosphorIconsRegular.lightbulb, t.nutritionAboutIdeasTitle, t.nutritionAboutBeta),
                  ])
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _rowIcon(gc, icon),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(
                                  title,
                                  style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  body,
                                  style: AppTheme.f(
                                    13,
                                    weight: FontWeight.w500,
                                    color: gc.textSecondary,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _linkGroup(gc, [
              (
                PhosphorIconsRegular.githubLogo,
                t.nutritionAboutSuggest,
                () => _open(context, '$_kRepoUrl/issues'),
              ),
            ]),
          ],
          const SizedBox(height: 22),
          const HomeExtrasShowcase(),
        ];
      case 'beta':
        return [
          _card(gc, [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.setRoutesOn(!fit.routesOn),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.path,
                t.routesBeta,
                TinySwitch(on: fit.routesOn),
                hint: t.routesBetaHint,
                badge: BetaTag(t.sectionBeta, small: true),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.setRecoveryOn(!fit.recoveryOn),
              child: _prefRow(
                gc,
                PhosphorIconsRegular.thermometerSimple,
                t.recoveryTitle,
                TinySwitch(on: fit.recoveryOn),
                hint: t.recoverySettingHint,
                badge: BetaTag(t.sectionBeta, small: true),
              ),
            ),
          ]),
          const SizedBox(height: 22),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 0, 12),
            child: Text(
              t.betaAboutTitle.toUpperCase(),
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (icon, title, body) in [
                  (PhosphorIconsRegular.flask, t.betaAboutWhyTitle, t.betaAboutWhy),
                  (PhosphorIconsRegular.shieldCheck, t.betaAboutDataTitle, t.betaAboutData),
                  (PhosphorIconsRegular.trendUp, t.betaAboutNextTitle, t.betaAboutNext),
                  (PhosphorIconsRegular.lightbulb, t.nutritionAboutIdeasTitle, t.betaAboutIdeas),
                ])
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _rowIcon(gc, icon),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 2),
                              Text(
                                title,
                                style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                body,
                                style: AppTheme.f(
                                  13,
                                  weight: FontWeight.w500,
                                  color: gc.textSecondary,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _linkGroup(gc, [
            (
              PhosphorIconsRegular.githubLogo,
              t.nutritionAboutSuggest,
              () => _open(context, '$_kRepoUrl/issues'),
            ),
          ]),
        ];
      case 'widgets':
        return [
          _linkGroup(
            gc,
            [
              (
                PhosphorIconsRegular.squaresFour,
                t.addActivityWidget,
                () => _addWidget(context, 'HeatmapWidgetProvider'),
              ),
              (
                PhosphorIconsRegular.chartBar,
                t.addStatsWidget,
                () => _addWidget(context, 'StatsWidgetProvider'),
              ),
              (PhosphorIconsRegular.person, t.addBodyWidget, () => _addWidget(context, 'BodyWidgetProvider')),
              (
                PhosphorIconsRegular.checkCircle,
                t.addTodayWidget,
                () => _addWidget(context, 'TodayWidgetProvider'),
              ),
              (
                PhosphorIconsRegular.calendarCheck,
                t.addWeekWidget,
                () => _addWidget(context, 'WeekWidgetProvider'),
              ),
              (
                PhosphorIconsRegular.play,
                t.addSessionWidget,
                () => _addWidget(context, 'SessionWidgetProvider'),
              ),
              (
                PhosphorIconsRegular.calendarBlank,
                t.addMonthWidget,
                () => _addWidget(context, 'MonthWidgetProvider'),
              ),
              if (fit.stepsAvailable)
                (PhosphorIconsRegular.footprints, t.addStepsWidget, () => _addStepsWidget(context)),
              (
                PhosphorIconsRegular.listBullets,
                t.addMusclesWidget,
                () => _addWidget(context, 'MusclesWidgetProvider'),
              ),
              if (onAndroid)
                (
                  PhosphorIconsRegular.check,
                  t.addTodayMiniWidget,
                  () => _addWidget(context, 'TodayMiniWidgetProvider'),
                ),
            ],
            hints: [
              t.widgetHintActivity,
              t.widgetHintStats,
              t.widgetHintBody,
              t.widgetHintToday,
              t.widgetHintWeek,
              t.widgetHintSession,
              t.widgetHintMonth,
              if (fit.stepsAvailable) t.widgetHintSteps,
              t.widgetHintMuscles,
              if (onAndroid) t.widgetHintTodayMini,
            ],
          ),
          if (onAndroid) ...[
            const SizedBox(height: 12),
            _card(gc, [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  fit.toggleWidgetGlass();
                  fit.refreshWidgets();
                },
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.drop,
                  t.widgetGlassSetting,
                  TinySwitch(on: fit.widgetGlass),
                  hint: t.widgetGlassHint,
                ),
              ),
              if (fit.widgetGlass) _opacityRow(gc),
            ]),
          ],
          if (onIOS) ...[
            const SizedBox(height: 12),
            _card(gc, [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => showWidgetGlassSheet(context),
                child: _prefRow(
                  gc,
                  PhosphorIconsRegular.drop,
                  t.widgetGlassIos,
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                  hint: t.widgetGlassIosHint,
                ),
              ),
            ]),
          ],
          const SizedBox(height: 22),
          const WidgetShowcase(),
        ];
      case 'data':
        return [
          if (kIsWeb && ServerLink.instance.available) ...[const ServerCard(), const SizedBox(height: 12)],
          ImportCard(onTap: () => _openImportApps(context)),
          const SizedBox(height: 12),
          _linkGroup(gc, [
            if (fit.routesOn) (PhosphorIconsRegular.mapTrifold, t.importRoute, () => importRoutes(context)),
            (PhosphorIconsRegular.fileCsv, t.exportCsv, () => _exportCsv(context)),
            (PhosphorIconsRegular.fileText, t.reportTitle, () => showReportSheet(context)),
            (PhosphorIconsRegular.fileZip, t.exportBackup, () => _exportBackup(context)),
            (PhosphorIconsRegular.downloadSimple, t.importBackup, () => _importBackup(context)),
            if (AutoBackup.instance.supported)
              (PhosphorIconsRegular.clockCounterClockwise, t.autoBackup, () => showAutoBackupSheet(context)),
            if (WatchLink.instance.available)
              (PhosphorIconsRegular.watch, t.watchRow, () => showWatchSheet(context)),
            (PhosphorIconsRegular.export, t.stravaRow, () => showStravaSheet(context)),
          ], beta: t.stravaRow),
          const SizedBox(height: 12),
          _linkGroup(gc, [
            (PhosphorIconsRegular.barbell, t.clearWorkouts, () => _clearWorkouts(context)),
            (PhosphorIconsRegular.trash, t.resetData, () => _resetAll(context)),
          ], danger: 0),
        ];
      default:
        return [
          _linkGroup(
            gc,
            [
              (PhosphorIconsRegular.bug, t.reportBug, () => _open(context, _kBugUrl)),
              (PhosphorIconsRegular.lightbulb, t.requestFeature, () => _open(context, _kFeatureUrl)),
              (PhosphorIconsRegular.githubLogo, t.starOnGithub, () => _open(context, _kRepoUrl)),
              (PhosphorIconsRegular.coffee, t.buyCoffee, () => _open(context, _kKofiUrl)),
            ],
            hints: [t.supportHintBug, t.supportHintFeature, t.supportHintStar, t.supportHintCoffee],
          ),
          const SizedBox(height: 28),
          Center(
            child: ExcludeSemantics(
              child: Image.asset(
                'assets/img/support-cat.png',
                width: 300,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            t.supportThanksTitle,
            textAlign: TextAlign.center,
            style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, height: 1.2),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              t.supportThanksBody,
              textAlign: TextAlign.center,
              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45),
            ),
          ),
          const SizedBox(height: 22),
        ];
    }
  }

  Widget _subhead(GymColors gc, String label, {double top = 18}) => Padding(
    padding: EdgeInsets.fromLTRB(6, top, 0, 10),
    child: Text(
      label.toUpperCase(),
      style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
    ),
  );

  Widget _card(GymColors gc, List<Widget> rows) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
    child: Column(children: rows),
  );

  static String _sectionTitle(String id) => switch (id) {
    'general' => t.sectionGeneral,
    'training' => t.sectionTraining,
    'alerts' => t.sectionAlerts,
    'home' => t.sectionHome,
    'widgets' => t.sectionWidgets,
    'beta' => t.sectionBeta,
    'data' => t.sectionData,
    'about' => t.aboutGymmane,
    _ => titleCase(t.support),
  };

  static String sectionTitleOf(String id) => _sectionTitle(id);

  List<(String, String)> get searchRows => [
    for (final c in _categories())
      for (final r in c.rows) (c.id, r.$1),
  ];

  List<_Category> _categories() {
    const r = PhosphorIconsRegular.gearSix;
    return [
      _Category('general', PhosphorIconsRegular.slidersHorizontal, _sectionTitle('general'), [
        (t.theme, PhosphorIconsRegular.moon),
        (t.languageLabel, PhosphorIconsRegular.translate),
        (t.unitsLabel, PhosphorIconsRegular.scales),
        (t.lengthUnitsLabel, PhosphorIconsRegular.ruler),
        (t.weekStartSetting, PhosphorIconsRegular.calendarBlank),
        (t.dayStartSetting, PhosphorIconsRegular.moonStars),
        (t.streakByGoalSetting, PhosphorIconsRegular.flame),
        (t.heatRangeSetting, PhosphorIconsRegular.calendarDots),
        if (fit.festiveSeason) (t.festiveSetting, PhosphorIconsRegular.snowflake),
        (t.heatmapLabelsSetting, PhosphorIconsRegular.gridNine),
        (t.background, PhosphorIconsRegular.image),
        if (AppIcon.available) (t.appIcon, PhosphorIconsRegular.appWindow),
        (t.perfSetting, PhosphorIconsRegular.lightning),
        (t.textSizeSetting, PhosphorIconsRegular.textAa),
        (t.aiSetting, PhosphorIconsRegular.sparkle),
      ]),
      _Category('training', PhosphorIconsRegular.barbell, _sectionTitle('training'), [
        (t.restTimer, PhosphorIconsRegular.timer),
        (t.warmupRest, PhosphorIconsRegular.fire),
        (t.miniRest, PhosphorIconsRegular.timer),
        (t.changeRest, PhosphorIconsRegular.timer),
        (t.sideRest, PhosphorIconsRegular.arrowsLeftRight),
        (t.effortSetting, PhosphorIconsRegular.gauge),
        (t.weightStepSetting, PhosphorIconsRegular.barbell),
        (t.autoProgressSetting, PhosphorIconsRegular.trendUp),
        (t.deloadSetting, PhosphorIconsRegular.feather),
        (t.voiceSetting, PhosphorIconsRegular.waveform),
        if (fit.voiceCoach) (t.voiceLangLabel, PhosphorIconsRegular.translate),
        if (NfcTags.available) (t.nfcRow, PhosphorIconsRegular.contactlessPayment),
        if (QuickTiles.available) (t.qsRow, PhosphorIconsRegular.squaresFour),
        (t.autoAdvance, PhosphorIconsRegular.skipForward),
        (t.autoHold, PhosphorIconsRegular.hourglassMedium),
        (t.countdownSetting, PhosphorIconsRegular.timer),
        (t.keepScreenOn, PhosphorIconsRegular.sun),
        if (HeartStrap.available) (t.hrStrapSetting, PhosphorIconsRegular.heartbeat),
        if (onAndroid) (t.librePodsHrmSetting, PhosphorIconsRegular.headphones),
        (t.checkInSetting, PhosphorIconsRegular.moon),
        (t.tuneSetting, PhosphorIconsRegular.equalizer),
        (t.miniBodySetting, PhosphorIconsRegular.person),
        (t.multiPlanSetting, PhosphorIconsRegular.stack),
        (t.levelHintsSetting, PhosphorIconsRegular.stairs),
        (t.layoutSetting, PhosphorIconsRegular.rows),
        (t.demoSizeTitle, PhosphorIconsRegular.filmStrip),
        if (fit.demoSize != 'off') (t.demoLoopTitle, PhosphorIconsRegular.repeat),
        (t.placesGear, PhosphorIconsRegular.mapPin),
      ]),
      _Category('alerts', PhosphorIconsRegular.bellSimple, _sectionTitle('alerts'), [
        if (!kIsWeb) (t.trainReminder, PhosphorIconsRegular.bellSimple),
        if (onMobile) (t.notifSoundSetting, PhosphorIconsRegular.musicNotes),
        if (!kIsWeb) (t.alarmSound, PhosphorIconsRegular.speakerHigh),
        (t.alarmStyleTitle, PhosphorIconsRegular.vibrate),
        (t.restGlowSetting, PhosphorIconsRegular.sunDim),
        (t.toastSoundSetting, PhosphorIconsRegular.bellSimple),
      ]),
      _Category('home', PhosphorIconsRegular.house, _sectionTitle('home'), [
        (t.focusCard, PhosphorIconsRegular.target),
        (t.homeRecommended, PhosphorIconsRegular.sparkle),
        (t.homeRoutines, PhosphorIconsRegular.folders),
        (t.homeWeekStats, PhosphorIconsRegular.chartBar),
        if (fit.stepsAvailable) (health(t.stepsSetting), PhosphorIconsRegular.footprints),
        if (fit.stepsAvailable) (t.healthSetting, PhosphorIconsRegular.heartbeat),
        (t.gamificationSetting, PhosphorIconsRegular.medal),
        (t.nutritionBeta, PhosphorIconsRegular.forkKnife),
        (t.gymPass, PhosphorIconsRegular.qrCode),
      ]),
      if (onMobile)
        _Category('widgets', PhosphorIconsRegular.squaresFour, _sectionTitle('widgets'), [
          (t.addActivityWidget, PhosphorIconsRegular.squaresFour),
          (t.addStatsWidget, PhosphorIconsRegular.chartBar),
          (t.addBodyWidget, PhosphorIconsRegular.person),
          (t.addTodayWidget, PhosphorIconsRegular.checkCircle),
          (t.addWeekWidget, PhosphorIconsRegular.calendarCheck),
          (t.addSessionWidget, PhosphorIconsRegular.play),
          if (fit.stepsAvailable) (t.addStepsWidget, PhosphorIconsRegular.footprints),
          (t.addMusclesWidget, PhosphorIconsRegular.listBullets),
          if (onAndroid) (t.widgetGlassSetting, PhosphorIconsRegular.drop),
          if (onIOS) (t.widgetGlassIos, PhosphorIconsRegular.drop),
          if (onAndroid && fit.widgetGlass) (t.widgetOpacity, PhosphorIconsRegular.circleHalf),
        ]),
      _Category('beta', PhosphorIconsRegular.flask, _sectionTitle('beta'), [
        (t.recoveryTitle, PhosphorIconsRegular.thermometerSimple),
        (t.routesBeta, PhosphorIconsRegular.path),
      ]),
      _Category('data', PhosphorIconsRegular.database, _sectionTitle('data'), [
        (t.exportCsv, PhosphorIconsRegular.fileCsv),
        (t.reportTitle, PhosphorIconsRegular.fileText),
        (t.exportBackup, PhosphorIconsRegular.fileZip),
        (t.importBackup, PhosphorIconsRegular.downloadSimple),
        if (AutoBackup.instance.supported) (t.autoBackup, PhosphorIconsRegular.clockCounterClockwise),
        if (WatchLink.instance.available) (t.watchRow, PhosphorIconsRegular.watch),
        (t.importFromApp, PhosphorIconsRegular.arrowSquareIn),
        if (fit.routesOn) (t.importRoute, PhosphorIconsRegular.mapTrifold),
        (t.stravaRow, PhosphorIconsRegular.export),
        (t.clearWorkouts, PhosphorIconsRegular.barbell),
        (t.resetData, PhosphorIconsRegular.trash),
      ]),
      _Category('support', PhosphorIconsRegular.heart, _sectionTitle('support'), [
        (t.reportBug, PhosphorIconsRegular.bug),
        (t.requestFeature, PhosphorIconsRegular.lightbulb),
        (t.starOnGithub, PhosphorIconsRegular.githubLogo),
        (t.buyCoffee, PhosphorIconsRegular.coffee),
      ]),
      _Category('about', PhosphorIconsRegular.info, t.aboutGymmane, [(t.aboutGymmane, r)]),
    ];
  }

  static final ValueNotifier<String> _desk = ValueNotifier('general');
  static bool _deskOn = false;

  static void _openCategory(String id) {
    if (_deskOn) {
      _desk.value = id;
    } else if (id == 'about') {
      fit.goAbout();
    } else {
      fit.pushRoute('preferences/$id');
    }
  }

  Future<void> _strapTap(BuildContext context) async {
    if (fit.strapId.isEmpty) {
      if (onIOS) showNotchToast(context, t.hrStrapSearching, icon: PhosphorIconsRegular.heartbeat);
      final picked = await HeartStrap.pair();
      if (picked != null) {
        fit.setStrap(picked.id, picked.name);
      } else if (onIOS && context.mounted) {
        showNotchToast(
          context,
          t.hrStrapNone,
          icon: PhosphorIconsFill.warningCircle,
          accent: context.gc.warn,
        );
      }
      return;
    }
    final ok = await askConfirm(
      context,
      title: t.hrStrapForgetTitle,
      body: t.hrStrapForgetBody,
      confirmLabel: t.hrStrapForget,
      danger: true,
    );
    if (!ok) return;
    await HeartStrap.forget(fit.strapId);
    fit.setStrap('', '');
  }

  Widget _prefRow(GymColors gc, IconData icon, String label, Widget control, {String? hint, Widget? badge}) =>
      control is TinySwitch
      ? _prefLine(gc, icon, label, control, hint: hint, badge: badge)
      : Builder(
          builder: (context) {
            if (MediaQuery.textScalerOf(context).scale(1) < 1.25) {
              return _prefLine(gc, icon, label, control, hint: hint, badge: badge);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _prefLine(gc, icon, label, const SizedBox.shrink(), hint: hint, badge: badge),
                Align(alignment: AlignmentDirectional.centerEnd, child: control),
                const SizedBox(height: 10),
              ],
            );
          },
        );

  Widget _prefLine(GymColors gc, IconData icon, String label, Widget control, {String? hint, Widget? badge}) {
    if (hint == null) {
      return _Flash(
        label: label,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Row(
            children: [
              _rowIcon(gc, icon),
              Expanded(
                child: Text(
                  label,
                  style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text),
                ),
              ),
              const SizedBox(width: 12),
              control,
            ],
          ),
        ),
      );
    }
    return _Flash(
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              _rowIcon(gc, icon),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (badge == null)
                      Text(
                        label,
                        style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text),
                      )
                    else
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              label,
                              style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text),
                            ),
                          ),
                          const SizedBox(width: 7),
                          badge,
                        ],
                      ),
                    const SizedBox(height: 3),
                    Text(
                      hint,
                      style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              control,
            ],
          ),
        ),
      ),
    );
  }

  Widget _choiceRow(
    BuildContext context,
    GymColors gc,
    IconData icon,
    String label,
    List<(String, String, IconData)> options,
    String Function() current,
    void Function(String) onPick, {
    String? hint,
    String? rowHint,
  }) {
    final now = current();
    final shown = options.firstWhere((o) => o.$1 == now, orElse: () => options.first);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _choiceSheet(context, label, options, current, onPick, hint: hint),
      child: _prefRow(
        gc,
        icon,
        label,
        hint: rowHint,
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 128),
              child: Text(
                shown.$2,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
              ),
            ),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  void _choiceSheet(
    BuildContext context,
    String title,
    List<(String, String, IconData)> options,
    String Function() current,
    void Function(String) onPick, {
    String? hint,
  }) {
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final now = current();
          return Container(
            padding: sheetPad(sheet),
            decoration: sheetDecoration(gc),
            child: SheetScroll(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SheetHandle(),
                  const SizedBox(height: 16),
                  SheetTitle(title),
                  const SizedBox(height: 14),
                  OptionGroup([
                    for (final o in options)
                      OptionItem(
                        o.$2,
                        icon: o.$3,
                        selected: now == o.$1,
                        onTap: () {
                          onPick(o.$1);
                          Navigator.of(sheet).pop();
                        },
                      ),
                  ]),
                  if (hint != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      hint,
                      textAlign: TextAlign.center,
                      style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static String _perfName(String level) => switch (level) {
    'lite' => t.perfLite,
    'balanced' => t.perfBalanced,
    'max' => t.perfMax,
    _ => t.perfCustom,
  };

  Future<void> _switchGraphics(BuildContext context) async {
    final ok = await askConfirm(
      context,
      title: t.gfxRestartTitle,
      body: t.gfxRestartBody,
      confirmLabel: t.gfxRestart,
    );
    if (!ok) return;
    fit.persistNow();
    await GraphicsMode.restartWith(!GraphicsMode.compat);
  }

  void _performanceSheet(BuildContext context) {
    fit.readDisplay();
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final level = fit.perfLevel;
          final hz = fit.maxRefresh.round();
          Widget toggle(IconData icon, String label, String hint, bool on, VoidCallback flip) =>
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  flip();
                },
                child: _prefRow(gc, icon, label, TinySwitch(on: on), hint: hint),
              );
          return AppSheet(
            children: [
              SheetTitle(t.perfSetting, subtitle: t.perfSheetHint),
              const SizedBox(height: 16),
              OptionGroup([
                for (final l in SettingsState.perfLevels)
                  OptionItem(
                    _perfName(l),
                    icon: switch (l) {
                      'lite' => PhosphorIconsRegular.leaf,
                      'balanced' => PhosphorIconsRegular.scales,
                      _ => PhosphorIconsRegular.lightning,
                    },
                    detail: switch (l) {
                      'lite' => t.perfLiteHint,
                      'balanced' => t.perfBalancedHint,
                      _ => t.perfMaxHintNoHz,
                    },
                    selected: level == l,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      fit.setPerfLevel(l);
                    },
                  ),
              ]),
              _subhead(gc, t.perfTweak, top: 22),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
                child: Column(
                  children: [
                    toggle(
                      PhosphorIconsRegular.drop,
                      t.blurSetting,
                      t.blurSettingHint,
                      fit.blurOn,
                      () => fit.setBlur(!fit.blurOn),
                    ),
                    if (fit.blurOn)
                      toggle(
                        PhosphorIconsRegular.dropHalf,
                        t.perfFine,
                        t.perfFineHint,
                        fit.fineOn,
                        () => fit.setFine(!fit.fineOn),
                      ),
                    if (fit.canHighRefresh)
                      toggle(
                        PhosphorIconsRegular.deviceMobile,
                        t.perfHz(hz),
                        t.perfHzHint,
                        fit.highRefresh,
                        () => fit.setHighRefresh(!fit.highRefresh),
                      ),
                    toggle(
                      PhosphorIconsRegular.waveSine,
                      t.calmMotionSetting,
                      t.calmMotionHint,
                      fit.calmMotion,
                      () => fit.setCalmMotion(!fit.calmMotion),
                    ),
                    if (GraphicsMode.available)
                      toggle(
                        PhosphorIconsRegular.textAa,
                        t.gfxCompat,
                        t.gfxCompatHint,
                        GraphicsMode.compat,
                        () => _switchGraphics(sheet),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _opacityRow(GymColors gc) => _Flash(
    label: t.widgetOpacity,
    child: SizedBox(
      height: 52,
      child: Row(
        children: [
          _rowIcon(gc, PhosphorIconsRegular.circleHalf),
          Text(
            t.widgetOpacity,
            style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text),
          ),
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: 4,
                activeTrackColor: gc.text,
                inactiveTrackColor: gc.bgRaised2,
                thumbColor: gc.text,
                overlayColor: gc.text.withValues(alpha: 0.08),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                trackShape: const RoundedRectSliderTrackShape(),
              ),
              child: Slider(
                value: fit.widgetOpacity.toDouble(),
                max: 100,
                divisions: 20,
                onChanged: (v) => fit.setWidgetOpacity(v.round(), save: false),
                onChangeEnd: (v) {
                  fit.setWidgetOpacity(v.round());
                  fit.refreshWidgets();
                },
              ),
            ),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '${fit.widgetOpacity} %',
              textAlign: TextAlign.end,
              style: AppTheme.f(
                13,
                weight: FontWeight.w600,
                color: gc.textSecondary,
              ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _rowIcon(GymColors gc, IconData icon, {Color? color}) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 14),
    child: Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(color: (color ?? gc.text).withValues(alpha: 0.09), shape: BoxShape.circle),
      child: Icon(icon, size: 17, color: color ?? gc.text),
    ),
  );

  Widget _linkGroup(
    GymColors gc,
    List<(IconData, String, VoidCallback)> items, {
    int? danger,
    List<String>? hints,
    String? beta,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++)
            _Flash(
              label: items[i].$2,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: items[i].$3,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 52),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: hints == null ? 0 : 10),
                  child: Row(
                    children: [
                      _rowIcon(gc, items[i].$1, color: danger != null && i >= danger ? gc.danger : null),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    items[i].$2,
                                    style: AppTheme.f(
                                      14.5,
                                      weight: FontWeight.w500,
                                      color: danger != null && i >= danger ? gc.danger : gc.text,
                                    ),
                                  ),
                                ),
                                if (items[i].$2 == beta) ...[
                                  const SizedBox(width: 7),
                                  BetaTag(t.sectionBeta, small: true),
                                ],
                              ],
                            ),
                            if (hints != null && i < hints.length) ...[
                              const SizedBox(height: 3),
                              Text(
                                hints[i],
                                style: AppTheme.f(
                                  11.5,
                                  weight: FontWeight.w500,
                                  color: gc.textSecondary,
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _exportCsv(BuildContext context) async {
    if (!fit.hasData) {
      _snack(context, t.nothingToExport);
      return;
    }
    final stamp = DateTime.now().toIso8601String().split('T').first;
    await shareFile(
      'gymmane-workouts-$stamp.csv',
      utf8Bytes(fit.exportCsv()),
      mime: 'text/csv',
      subject: 'GymMane workouts',
    );
  }

  Future<void> _clearWorkouts(BuildContext context) async {
    if (fit.sessions.isEmpty) {
      _snack(context, t.clearWorkoutsNone);
      return;
    }
    final ok = await askConfirm(
      context,
      title: t.clearWorkoutsTitle(fit.sessions.length),
      body: t.clearWorkoutsBody,
      confirmLabel: t.clearWorkoutsConfirm,
      danger: true,
    );
    if (!ok) return;
    fit.clearWorkouts();
    if (context.mounted) _snack(context, t.clearWorkoutsDone);
  }

  Future<void> _resetAll(BuildContext context) async {
    final ok = await askConfirm(
      context,
      title: t.resetTitle,
      body: t.resetBody,
      confirmLabel: t.resetConfirm,
      danger: true,
    );
    if (!ok) return;
    fit.resetAllData();
    final sync = AutoBackup.instance;
    if (sync.mode == AutoBackupMode.sync) sync.setMode(AutoBackupMode.off);
    sync.forgetHistory();
    if (context.mounted) _snack(context, t.resetDone);
  }

  Future<void> _exportBackup(BuildContext context) async {
    final stamp = DateTime.now().toIso8601String().split('T').first;
    final zip = await buildBackupZip();
    if (!context.mounted) return;
    await shareFile('gymmane-backup-$stamp.zip', zip, mime: 'application/zip', subject: 'GymMane backup');
  }

  Future<void> _importBackup(BuildContext context) async {
    final ok = await askConfirm(
      context,
      title: t.importBackup,
      body: t.importHint,
      confirmLabel: t.chooseFile,
    );
    if (!ok) return;

    Uint8List? bytes;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['zip', 'json'],
        withData: true,
      );
      if (result == null) return;
      final picked = result.files.single;
      bytes = picked.bytes ?? (picked.path == null ? null : await File(picked.path!).readAsBytes());
    } catch (_) {
      bytes = null;
    }

    if (!context.mounted) return;
    if (bytes == null) {
      _snack(context, t.backupFailed);
      return;
    }
    final success = looksLikeZip(bytes)
        ? await restoreBackupZip(bytes)
        : fit.importJson(utf8.decode(bytes, allowMalformed: true));
    if (success) AutoBackup.instance.forgetHistory();
    if (context.mounted) {
      _snack(context, success ? t.backupImported : t.backupFailed);
    }
  }

  Widget _alarmWarning(BuildContext context, GymColors gc) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: fit.openNotificationSettings,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: gc.accentSoft,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: gc.accent.withValues(alpha: .3)),
        ),
        child: Row(
          children: [
            Icon(PhosphorIconsRegular.bellSlash, size: 18, color: gc.accent),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.alarmBlockedTitle,
                    style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.alarmBlockedBody,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              t.alarmBlockedAction,
              style: AppTheme.f(12, weight: FontWeight.w700, color: gc.accent, letterSpacing: 1),
            ),
          ],
        ),
      ),
    );
  }

  void _openImportApps(BuildContext context) => showImportSheet(
    context,
    onFile: () => _importFromApp(context),
    onPaste: () => showHevyPasteSheet(context, onImport: (r) => _applyImport(context, r)),
    onAsk: () => _open(context, _kFeatureUrl),
  );

  Future<void> _importFromApp(BuildContext context) async {
    Uint8List? bytes;
    final fits = <Uint8List>[];
    final gpxs = <String>[];
    try {
      final result = await FilePicker.platform.pickFiles(withData: true, allowMultiple: true);
      if (result == null || result.files.isEmpty) return;
      for (final picked in result.files) {
        final read = picked.bytes ?? (picked.path == null ? null : await File(picked.path!).readAsBytes());
        if (read == null) continue;
        if (looksLikeFit(read)) {
          fits.add(read);
        } else if (looksLikeGpx(read)) {
          gpxs.add(utf8.decode(read, allowMalformed: true));
        } else {
          bytes ??= read;
        }
      }
    } catch (_) {
      bytes = null;
    }
    if (!context.mounted) return;
    if (bytes != null &&
        fits.isEmpty &&
        gpxs.isEmpty &&
        bytes.length > 2 &&
        bytes[0] == 0x50 &&
        bytes[1] == 0x4B) {
      fits.addAll(fitFilesFromZip(bytes));
      gpxs.addAll(gpxFilesFromZip(bytes));
    }
    if (fits.isNotEmpty || gpxs.isNotEmpty) {
      final parsed = [
        ...parseFitFiles(fits, unknownName: t.recapCardLift).sessions,
        ...parseGpxFiles(gpxs).sessions,
      ];
      _applyImport(context, ImportResult(ImportFormat.gpx, parsed));
      return;
    }
    if (bytes == null) {
      _snack(context, t.importReadFailed);
      return;
    }

    if (RealmDb.looksLikeRealm(bytes)) {
      final parsed = parseGymKeeper(bytes);
      if (parsed == null) {
        _snack(context, t.importUnknownFormat);
        return;
      }
      _applyImport(context, parsed);
      return;
    }

    if (SqliteDb.looksLikeSqlite(bytes)) {
      final parsed = parseFitNotes(bytes) ?? parseFlex(bytes);
      if (parsed == null) {
        _snack(context, t.importUnknownFormat);
        return;
      }
      _applyImport(context, parsed);
      return;
    }

    String? raw;
    try {
      if (bytes.length > 2 && bytes[0] == 0x50 && bytes[1] == 0x4B) {
        final flex = parseFlexZip(bytes) ?? parseGymKeeperZip(bytes);
        if (flex != null) {
          _applyImport(context, flex);
          return;
        }
        raw = openGymBackupFromZip(bytes) ?? weightCsvFromZip(bytes);
        if (raw == null) {
          _snack(context, t.importZipNoWeights);
          return;
        }
      } else {
        raw = decodeImportText(bytes);
      }
    } catch (_) {
      raw = null;
    }
    if (!context.mounted) return;
    if (raw == null) {
      _snack(context, t.importReadFailed);
      return;
    }
    final format = detectFormat(raw);
    if (format == ImportFormat.unknown) {
      _snack(context, t.importUnknownFormat);
      return;
    }
    var isLb = fit.isLb;
    if (needsUnitChoice(raw)) {
      final choice = await _askImportUnit(context);
      if (choice == null) return;
      isLb = choice;
    }
    if (!context.mounted) return;
    _applyImport(context, parseImport(raw, isLb: isLb));
  }

  void _applyImport(BuildContext context, ImportResult parsed) {
    final sessions = fit.importParsedSessions(parsed.sessions);
    final weights = fit.importParsedWeights(parsed.weights);
    if (!context.mounted) return;
    _snack(context, _importSummary(sessions, weights));
  }

  String _importSummary(int sessions, int weights) {
    if (sessions > 0 && weights > 0) return '${t.importDone(sessions)} · ${t.importWeights(weights)}';
    if (sessions > 0) return t.importDone(sessions);
    if (weights > 0) return t.importWeights(weights);
    return t.importNothing;
  }

  Future<bool?> _askImportUnit(BuildContext context) {
    final gc = context.gc;
    return showAppDialog<bool>(
      context: context,
      builder: (dctx) => appDialog(
        gc,
        title: Text(
          t.importUnitTitle,
          style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text),
        ),
        content: Text(
          t.importUnitBody,
          style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary),
        ),
        actions: [
          dialogAction('kg', gc.accent, () => Navigator.of(dctx).pop(false)),
          dialogAction('lb', gc.accent, () => Navigator.of(dctx).pop(true)),
        ],
      ),
    );
  }

  Future<void> _open(BuildContext context, String url) async {
    var ok = false;
    try {
      ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) _snack(context, t.cantOpenLink);
  }

  Future<void> _addStepsWidget(BuildContext context) async {
    await fit.allowLiveSteps(again: true);
    if (context.mounted) await _addWidget(context, 'StepsWidgetProvider');
  }

  Future<void> _addWidget(BuildContext context, String provider) async {
    await HomeWidgetBridge.updateNow(provider: provider);
    try {
      final supported = await HomeWidget.isRequestPinWidgetSupported() ?? false;
      if (!supported) {
        if (context.mounted) _pinByHand(context);
        return;
      }
      await HomeWidget.requestPinWidget(qualifiedAndroidName: 'com.gymmane.app.$provider');
    } catch (_) {
      if (context.mounted) _pinByHand(context);
    }
  }

  String _clockLabel(BuildContext context, int minuteOfDay) =>
      TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60).format(context);

  String _reminderValue(BuildContext context) {
    if (fit.trainReminderMin == null) return t.photoEveryOff;
    if (!fit.smartReminder) return _clockLabel(context, fit.trainReminderMin!);
    return _habitLabel(context) ?? t.reminderSmart;
  }

  String? _habitLabel(BuildContext context) {
    final days = fit.usualWeekdays;
    final at = fit.usualStartMinute;
    if (days.isEmpty || at == null) return null;
    final initials = days.map(t.weekdayInitial).join(' ');
    return '$initials · ${_clockLabel(context, at)}';
  }

  void _editTrainReminder(BuildContext context) {
    final gc = context.gc;
    var minutes = fit.trainReminderMin ?? 19 * 60;
    var smart = fit.smartReminder;
    var again = fit.trainAgainMin;
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) => AppSheet(
          children: [
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                const SizedBox(height: 36, width: double.infinity),
                SheetTitle(t.trainReminder),
                if (!smart)
                  PositionedDirectional(
                    start: 0,
                    child: RoundAction(
                      label: t.reminderExactTime,
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: sheet,
                          initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
                          initialEntryMode: TimePickerEntryMode.inputOnly,
                          helpText: t.reminderExactTime,
                        );
                        if (picked != null) setSheet(() => minutes = picked.hour * 60 + picked.minute);
                      },
                      child: Icon(PhosphorIconsRegular.pencilSimple, size: 16, color: gc.text),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: SegToggle([
                SegOption(t.reminderFixed, !smart, () => setSheet(() => smart = false)),
                SegOption(t.reminderSmart, smart, () => setSheet(() => smart = true)),
              ]),
            ),
            const SizedBox(height: 18),
            if (smart) ...[
              Text(
                _habitLabel(sheet) ?? t.reminderSmartEmpty,
                textAlign: TextAlign.center,
                style: _habitLabel(sheet) == null
                    ? AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)
                    : AppTheme.f(22, weight: FontWeight.w700, color: gc.ember),
              ),
              const SizedBox(height: 12),
              Text(
                t.reminderSmartHint,
                textAlign: TextAlign.center,
                style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4),
              ),
            ] else ...[
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StepperControl(
                      value: (minutes ~/ 60).toString().padLeft(2, '0'),
                      minWidth: 34,
                      btnSize: 30,
                      gap: 10,
                      fontSize: 22,
                      onDec: () => setSheet(() => minutes = (minutes - 60 + 1440) % 1440),
                      onInc: () => setSheet(() => minutes = (minutes + 60) % 1440),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        ':',
                        style: AppTheme.f(22, weight: FontWeight.w700, color: gc.textTertiary),
                      ),
                    ),
                    StepperControl(
                      value: (minutes % 60).toString().padLeft(2, '0'),
                      minWidth: 34,
                      btnSize: 30,
                      gap: 10,
                      fontSize: 22,
                      onDec: () => setSheet(() => minutes = (minutes - 15 + 1440) % 1440),
                      onInc: () => setSheet(() => minutes = (minutes + 15) % 1440),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _clockLabel(sheet, minutes),
                textAlign: TextAlign.center,
                style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.ember),
              ),
              const SizedBox(height: 14),
              Text(
                t.trainReminderHint,
                textAlign: TextAlign.center,
                style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4),
              ),
            ],
            const SizedBox(height: 20),
            Container(height: 1, color: gc.border),
            const SizedBox(height: 16),
            Text(
              t.trainAgainLabel,
              textAlign: TextAlign.center,
              style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text),
            ),
            const SizedBox(height: 10),
            Center(
              child: SegToggle([
                for (final m in SettingsState.trainAgainOptions)
                  SegOption(
                    m == 0 ? t.trainAgainOff : t.trainAgainAfter(m ~/ 60),
                    again == m,
                    () => setSheet(() => again = m),
                  ),
              ]),
            ),
            const SizedBox(height: 8),
            Text(
              t.trainAgainHint,
              textAlign: TextAlign.center,
              style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4),
            ),
            const SizedBox(height: 18),
            PrimaryButton(
              label: t.save,
              onTap: () {
                fit.setSmartReminder(smart);
                fit.setTrainAgain(again);
                fit.setTrainReminder(minutes);
                fit.askAlarmPermission(force: true);
                Navigator.of(sheet).pop();
              },
            ),
            const SizedBox(height: 6),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                fit.setTrainReminder(null);
                Navigator.of(sheet).pop();
              },
              child: Container(
                height: 46,
                alignment: Alignment.center,
                child: Text(
                  t.photoEveryOff,
                  style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _bgName(String pattern) => switch (pattern) {
    'none' => t.bgNone,
    'grid' => t.bgGrid,
    'photo' => t.bgPhoto,
    _ => t.bgDots,
  };

  void _editBackground(BuildContext context) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) {
          final photo = fit.bgPhotoPath;
          return Container(
            padding: sheetPad(sheet),
            decoration: sheetDecoration(gc),
            child: SheetScroll(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SheetHandle(),
                  const SizedBox(height: 16),
                  SheetTitle(t.background),
                  const SizedBox(height: 14),
                  OptionGroup([
                    for (final (pattern, icon) in const [
                      ('none', PhosphorIconsRegular.square),
                      ('dots', PhosphorIconsRegular.dotsNine),
                      ('grid', PhosphorIconsRegular.gridFour),
                    ])
                      OptionItem(
                        _bgName(pattern),
                        icon: icon,
                        selected: fit.bgPattern == pattern,
                        onTap: () => setSheet(() => fit.setBgPattern(pattern)),
                      ),
                    if (photo != null)
                      OptionItem(
                        t.bgPhoto,
                        selected: fit.bgPattern == 'photo',
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: FileThumb(
                            photo,
                            width: 26,
                            height: 20,
                            errorBuilder: (_, _, _) => const SizedBox(width: 26, height: 20),
                          ),
                        ),
                        onTap: () => setSheet(() => fit.setBgPattern('photo')),
                      ),
                  ]),
                  const SizedBox(height: 16),
                  if (photo != null) ...[
                    Text(
                      t.bgDim,
                      style: AppTheme.f(
                        10,
                        weight: FontWeight.w700,
                        color: gc.textTertiary,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: SegToggle([
                        SegOption(t.dimSoft, fit.bgDim < 0.5, () => setSheet(() => fit.setBgDim(0.4))),
                        SegOption(
                          t.dimMedium,
                          fit.bgDim >= 0.5 && fit.bgDim < 0.65,
                          () => setSheet(() => fit.setBgDim(0.55)),
                        ),
                        SegOption(t.dimStrong, fit.bgDim >= 0.65, () => setSheet(() => fit.setBgDim(0.72))),
                      ]),
                    ),
                    const SizedBox(height: 14),
                  ],
                  GhostButton(
                    label: photo == null ? t.bgPhotoPick : t.bgPhotoChange,
                    icon: PhosphorIconsRegular.image,
                    onTap: () async {
                      await _pickBackground();
                      setSheet(() {});
                    },
                  ),
                  if (photo != null) ...[
                    const SizedBox(height: 6),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setSheet(fit.clearBgPhoto),
                      child: Container(
                        height: 44,
                        alignment: Alignment.center,
                        child: Text(
                          t.bgPhotoRemove,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    t.bgPhotoHint,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickBackground() async {
    try {
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      final path = result?.files.single.path;
      if (path != null) await fit.setBgPhoto(path);
    } catch (_) {}
  }

  void _editLanguage(BuildContext context) {
    showAppSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _LanguageSheet(),
    );
  }

  void _editVoiceLanguage(BuildContext context) {
    showAppSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _LanguageSheet(voice: true),
    );
  }

  void _editAlarmSound(BuildContext context) {
    showAppSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _AlarmSoundSheet(
        onPreview: () => RestAlarm.instance.preview(),
        onChoose: () async {
          Navigator.of(context).pop();
          await _pickAlarmSound(context);
        },
        onReset: fit.alarmSound == null
            ? null
            : () async {
                Navigator.of(context).pop();
                await fit.clearAlarmSound();
                if (context.mounted) _snack(context, t.alarmChangedDefault);
              },
      ),
    );
  }

  Future<void> _pickAlarmSound(BuildContext context) async {
    String? path;
    String? name;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: AlarmStore.audioExtensions,
      );
      if (result == null) return;
      final picked = result.files.single;
      path = picked.path;
      name = picked.name;
    } catch (_) {
      path = null;
    }
    if (!context.mounted) return;
    if (path == null) {
      _snack(context, t.alarmInvalid);
      return;
    }

    final dur = await RestAlarm.instance.probeDuration(path);
    if (!context.mounted) return;
    if (dur == null) {
      _snack(context, t.alarmInvalid);
      return;
    }
    if (dur > AlarmStore.maxDuration) {
      _snack(context, t.alarmTooLong);
      return;
    }
    final basename = await AlarmStore.importSound(path);
    if (!context.mounted) return;
    if (basename == null) {
      _snack(context, t.alarmInvalid);
      return;
    }
    final display = _prettyName(name ?? basename);
    fit.setAlarmSound(basename, display);
    _snack(context, t.alarmChanged(display));
  }

  String _prettyName(String fileName) {
    final slash = fileName.replaceAll('\\', '/');
    final base = slash.contains('/') ? slash.substring(slash.lastIndexOf('/') + 1) : slash;
    final dot = base.lastIndexOf('.');
    final noExt = dot > 0 ? base.substring(0, dot) : base;
    return noExt.length > 28 ? '${noExt.substring(0, 27)}…' : noExt;
  }

  void _pinByHand(BuildContext context) => showNotchToast(
    context,
    t.pinByHand,
    subtitle: onIOS ? t.pinIos : t.pinUnsupported,
    icon: PhosphorIconsFill.squaresFour,
    accent: context.gc.sage,
  );

  void _snack(BuildContext context, String msg) {
    showNotchToast(context, msg, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
  }
}

String get _phoneLabel => onIOS ? t.notifSoundTones : t.notifSoundPhone;

class _NotifSoundSheet extends StatelessWidget {
  const _NotifSoundSheet();

  Future<void> _phone(BuildContext context, SoundGroup g) async {
    final sounds = await NotifSound.phoneSounds();
    if (!context.mounted) return;
    if (sounds.isEmpty) return _system(g);
    await showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _PhoneSoundSheet(group: g, sounds: sounds, onMore: () => _system(g)),
    );
    await NotifSound.stopPreview();
  }

  Future<void> _system(SoundGroup g) async {
    final picked = await NotifSound.pick(NotifSound.uriOf(g));
    if (picked == null) return;
    await fit.setNotifSound(g, picked.uri, name: picked.name);
  }

  Widget _group(BuildContext context, GymColors gc, SoundGroup g, IconData icon, String title) {
    final uri = NotifSound.uriOf(g);
    final phone = uri.isNotEmpty && uri != NotifSound.silent;
    final name = fit.notifSoundNames[g] ?? '';
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: gc.textSecondary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SegToggle([
            SegOption(t.notifSoundNormal, uri.isEmpty, () => fit.setNotifSound(g, '')),
            SegOption(_phoneLabel, phone, () => _phone(context, g)),
            SegOption(
              t.notifSoundSilent,
              uri == NotifSound.silent,
              () => fit.setNotifSound(g, NotifSound.silent),
            ),
          ]),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !phone
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Pressable(
                      onTap: () => _phone(context, g),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 44),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: gc.bgRaised,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(PhosphorIconsRegular.musicNote, size: 16, color: gc.accent),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                name.isEmpty ? _phoneLabel : name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text),
                              ),
                            ),
                            Text(
                              t.notifSoundChange,
                              style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return AnimatedBuilder(
      animation: fit,
      builder: (context, _) => Container(
        padding: sheetPad(context),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.notifSoundSetting, subtitle: onIOS ? t.notifSoundHintIos : t.notifSoundHint),
              const SizedBox(height: 16),
              _group(context, gc, SoundGroup.train, PhosphorIconsRegular.barbell, t.notifSoundTrain),
              if (fit.nutritionBeta) ...[
                const SizedBox(height: 10),
                _group(context, gc, SoundGroup.food, PhosphorIconsRegular.forkKnife, t.notifSoundFood),
              ],
              const SizedBox(height: 10),
              _group(context, gc, SoundGroup.other, PhosphorIconsRegular.camera, t.notifSoundOther),
            ],
          ),
        ),
      ),
    );
  }
}

class _PhoneSoundSheet extends StatefulWidget {
  const _PhoneSoundSheet({required this.group, required this.sounds, required this.onMore});

  final SoundGroup group;
  final List<({String uri, String name})> sounds;
  final Future<void> Function() onMore;

  @override
  State<_PhoneSoundSheet> createState() => _PhoneSoundSheetState();
}

class _PhoneSoundSheetState extends State<_PhoneSoundSheet> {
  late String _uri = NotifSound.uriOf(widget.group);

  void _choose(({String uri, String name}) s) {
    setState(() => _uri = s.uri);
    NotifSound.preview(s.uri);
    fit.setNotifSound(widget.group, s.uri, name: s.name);
  }

  Future<void> _more() async {
    await NotifSound.stopPreview();
    await widget.onMore();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.72),
      padding: sheetPad(context),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(_phoneLabel, subtitle: t.notifSoundPhoneHint),
          const SizedBox(height: 14),
          Flexible(
            child: OptionGroup(scroll: true, [
              for (final s in widget.sounds)
                OptionItem(
                  s.name,
                  icon: s.uri == _uri ? PhosphorIconsRegular.speakerHigh : PhosphorIconsRegular.musicNote,
                  selected: s.uri == _uri,
                  onTap: () => _choose(s),
                ),
              OptionItem(t.notifSoundMore, icon: PhosphorIconsRegular.folderOpen, onTap: _more),
            ]),
          ),
        ],
      ),
    );
  }
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet({this.voice = false});

  final bool voice;

  @override
  Widget build(BuildContext context) {
    void pick(String? code) {
      voice ? fit.setVoiceLang(code) : fit.setLanguage(code!);
      Navigator.of(context).pop();
    }

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.66),
      padding: sheetPad(context),
      decoration: sheetDecoration(context.gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(voice ? t.voiceLangLabel : t.languageLabel, subtitle: voice ? t.voiceLangHint : null),
          const SizedBox(height: 14),
          Flexible(
            child: OptionGroup(scroll: true, [
              if (voice)
                OptionItem(t.voiceLangSame, selected: fit.voiceLang == null, onTap: () => pick(null)),
              for (final code in appLanguages)
                OptionItem(
                  languageNameOf(code),
                  selected: voice ? fit.voiceLang == code : fit.language == code,
                  onTap: () => pick(code),
                ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _AlarmSoundSheet extends StatelessWidget {
  const _AlarmSoundSheet({required this.onPreview, required this.onChoose, this.onReset});

  final VoidCallback onPreview;
  final VoidCallback onChoose;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final current = fit.alarmSoundName ?? t.alarmDefaultName;
    return Container(
      padding: sheetPad(context),
      decoration: sheetDecoration(context.gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(t.alarmSound, subtitle: '$current · ${t.alarmSoundHint}'),
          const SizedBox(height: 14),
          OptionGroup([
            OptionItem(t.alarmPreview, icon: PhosphorIconsRegular.play, onTap: onPreview),
            OptionItem(t.alarmChoose, icon: PhosphorIconsRegular.uploadSimple, onTap: onChoose),
            if (onReset != null)
              OptionItem(t.alarmReset, icon: PhosphorIconsRegular.arrowCounterClockwise, onTap: onReset!),
          ]),
        ],
      ),
    );
  }
}

void showProfileSheet(BuildContext context) {
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _ProfileSheet(),
  );
}

class _ProfileSheet extends StatefulWidget {
  const _ProfileSheet();
  @override
  State<_ProfileSheet> createState() => _ProfileSheetState();
}

class _ProfileSheetState extends State<_ProfileSheet> {
  late final TextEditingController _name = TextEditingController(text: fit.profile.name);
  late final TextEditingController _handle = TextEditingController(text: fit.profile.handle);

  @override
  void dispose() {
    _name.dispose();
    _handle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final p = fit.profile;
    final sheet = gc.bgRaised;
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: sheetDecoration(gc),
      child: SheetScroll(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 20),
            Text(
              sentenceCase(t.yourProfile),
              style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.4),
            ),
            const SizedBox(height: 3),
            Text(
              t.autofills,
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary),
            ),
            const SizedBox(height: 18),
            _top(gc, sheet),
            const SizedBox(height: 16),
            _group(gc, [
              _field(
                gc,
                t.nameLabel,
                TextField(
                  controller: _name,
                  style: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.text),
                  cursorColor: gc.accent,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (v) => fit.updateProfile(name: v),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: kDefaultName,
                    hintStyle: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.textTertiary),
                  ),
                ),
              ),
              _field(
                gc,
                t.handleLabel,
                Row(
                  children: [
                    Text(
                      '@',
                      style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.textTertiary),
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: TextField(
                        controller: _handle,
                        style: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.text),
                        cursorColor: gc.accent,
                        onChanged: fit.setProfileHandle,
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: fit.profileHandle,
                          hintStyle: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.textTertiary),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _row(gc, t.pickBadge, _badgeDots(gc)),
            ]),
            const SizedBox(height: 12),
            _group(gc, [
              _row(
                gc,
                t.sexLabel,
                SegToggle([
                  SegOption(t.male, p.sex == 'male', () => _up(() => fit.updateProfile(sex: 'male'))),
                  SegOption(t.female, p.sex == 'female', () => _up(() => fit.updateProfile(sex: 'female'))),
                ]),
              ),
              _stepRow(
                gc,
                t.ageLabel,
                '${p.age}',
                () => _up(() => fit.updateProfile(ageDelta: -1)),
                () => _up(() => fit.updateProfile(ageDelta: 1)),
                edit: editAge,
              ),
              _stepRow(
                gc,
                t.heightLabel,
                fit.heightLabel(p.heightCm),
                () => _up(() => fit.updateProfile(heightDelta: -fit.heightStep)),
                () => _up(() => fit.updateProfile(heightDelta: fit.heightStep)),
                edit: editHeight,
              ),
              _stepRow(
                gc,
                t.weightLabel,
                fit.weightLabel(p.weightKg),
                () => _up(() => fit.updateProfile(weightDelta: -fit.fromDisplayWeight(fit.isLb ? 1 : 0.5))),
                () => _up(() => fit.updateProfile(weightDelta: fit.fromDisplayWeight(fit.isLb ? 1 : 0.5))),
                edit: editBodyWeight,
              ),
              _stepRow(
                gc,
                t.weeklyGoal,
                '${p.weeklyGoal}×',
                () => _up(() => fit.updateProfile(weeklyGoalDelta: -1)),
                () => _up(() => fit.updateProfile(weeklyGoalDelta: 1)),
              ),
            ]),
            const SizedBox(height: 18),
            Padding(padding: const EdgeInsetsDirectional.only(start: 4), child: _label(gc, t.activityLabel)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _act(gc, t.activityName('Sedentary'), 1.2),
                _act(gc, t.activityName('Light'), 1.375),
                _act(gc, t.activityName('Moderate'), 1.55),
                _act(gc, t.activityName('Active'), 1.725),
              ],
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: ActivityGuide(
                value: fit.profile.activity,
                onPick: (v) => _up(() => fit.updateProfile(activity: v)),
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop()),
          ],
        ),
      ),
    );
  }

  void _up(VoidCallback action) {
    action();
    setState(() {});
  }

  Widget _top(GymColors gc, Color sheet) {
    final banner = fit.profileBanner;
    final photo = fit.profilePhoto != null;
    Widget chip(IconData icon) => Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Icon(icon, size: 14, color: Colors.white),
    );
    Widget remove(String label, VoidCallback onTap) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(
          label,
          style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary),
        ),
      ),
    );
    return SizedBox(
      height: 168,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 120,
            child: GestureDetector(
              onTap: _pickBanner,
              child: Container(
                decoration: BoxDecoration(
                  color: gc.bgRaised2,
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: banner == null ? kDefaultBanner : MemoryImage(banner),
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.topRight,
                padding: const EdgeInsets.all(10),
                child: chip(PhosphorIconsRegular.image),
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 74,
            child: GestureDetector(
              onTap: _pickPhoto,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: sheet, shape: BoxShape.circle),
                    child: ProfileAvatar(size: 82),
                  ),
                  Positioned(right: 0, bottom: 2, child: chip(PhosphorIconsRegular.camera)),
                ],
              ),
            ),
          ),
          Positioned(
            left: 118,
            right: 0,
            top: 128,
            child: Row(
              children: [
                if (photo) remove(t.removePhoto, () => _up(fit.clearProfilePhoto)),
                if (photo && banner != null) Text('  ·  ', style: AppTheme.f(12, color: gc.textTertiary)),
                if (banner != null) remove(t.removeCover, () => _up(fit.clearProfileBanner)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _group(GymColors gc, List<Widget> rows) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) Container(height: 1, color: gc.text.withValues(alpha: 0.06)),
            rows[i],
          ],
        ],
      ),
    );
  }

  Widget _field(GymColors gc, String label, Widget input) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_label(gc, label), const SizedBox(height: 6), input],
      ),
    );
  }

  Future<void> _pickBanner() async {
    final source = await pickPhotoSource(context);
    if (source == null) return;

    final shot = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 900,
      imageQuality: 82,
    );
    if (shot == null) return;
    final bytes = await shot.readAsBytes();
    if (!mounted) return;
    _up(() => fit.setProfileBanner(bytes));
  }

  Future<void> _pickPhoto() async {
    final source = await pickPhotoSource(context);
    if (source == null) return;

    final shot = await ImagePicker().pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (shot == null) return;
    final bytes = await shot.readAsBytes();
    if (!mounted) return;
    _up(() => fit.setProfilePhoto(bytes));
  }

  Widget _badgeDots(GymColors gc) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final id in kProfileBadges) ...[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _up(() => fit.setProfileBadge(id)),
            child: Semantics(
              button: true,
              selected: fit.profile.badge == id,
              label: t.badgeName(id),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Icon(
                  PhosphorIconsFill.sealCheck,
                  textDirection: TextDirection.ltr,
                  size: fit.profile.badge == id ? 26 : 22,
                  color: fit.profile.badge == id ? badgeColor(id) : badgeColor(id).withValues(alpha: 0.32),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _label(GymColors gc, String t) => Text(
    t.toUpperCase(),
    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
  );

  Widget _row(GymColors gc, String label, Widget control) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Row(
        children: [
          Expanded(
            child: Text(
              sentenceCase(label),
              style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text),
            ),
          ),
          control,
        ],
      ),
    );
  }

  Widget _stepRow(
    GymColors gc,
    String label,
    String value,
    VoidCallback dec,
    VoidCallback inc, {
    Future<void> Function(BuildContext)? edit,
  }) {
    return _row(
      gc,
      label,
      StepperControl(
        value: value,
        minWidth: 64,
        btnSize: 30,
        gap: 12,
        fontSize: 15,
        onDec: dec,
        onInc: inc,
        onEdit: edit == null ? null : () => edit(context).then((_) => _up(() {})),
      ),
    );
  }

  Widget _act(GymColors gc, String label, double v) {
    final active = fit.profile.activity == v;
    return Pill(
      label: label,
      bg: active ? gc.text : gc.bgRaised,
      fg: active ? gc.bg : gc.textSecondary,
      onTap: () => _up(() => fit.updateProfile(activity: v)),
      hPad: 12,
      vPad: 8,
      fontSize: 12,
    );
  }
}

class _Category {
  const _Category(this.id, this.icon, this.title, this.rows);

  final String id;
  final IconData icon;
  final String title;
  final List<(String, IconData)> rows;
}

String? _flashPending;

class _Flash extends StatefulWidget {
  const _Flash({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  State<_Flash> createState() => _FlashState();
}

class _FlashState extends State<_Flash> with SingleTickerProviderStateMixin {
  late final _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    reverseDuration: const Duration(milliseconds: 900),
  );
  Timer? _off;

  @override
  void initState() {
    super.initState();
    if (_flashPending != widget.label) return;
    _flashPending = null;
    _off = Timer(const Duration(milliseconds: 320), () async {
      if (!mounted) return;
      await Scrollable.ensureVisible(
        context,
        alignment: 0.4,
        duration: const Duration(milliseconds: 480),
        curve: Curves.easeOutCubic,
      );
      if (!mounted) return;
      await _glow.forward();
      if (mounted) _glow.reverse();
    });
  }

  @override
  void dispose() {
    _off?.cancel();
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return AnimatedBuilder(
      animation: _glow,
      child: widget.child,
      builder: (context, child) {
        final v = _glow.value;
        if (v <= 0) return child!;
        return Stack(
          children: [
            Positioned(
              left: -8,
              right: -8,
              top: 4,
              bottom: 4,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: gc.text.withValues(alpha: 0.05 * v),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: gc.text.withValues(alpha: 0.7 * v), width: 1.5),
                ),
              ),
            ),
            child!,
          ],
        );
      },
    );
  }
}

class _SettingsHome extends StatefulWidget {
  const _SettingsHome({required this.screen});

  final SettingsScreen screen;

  @override
  State<_SettingsHome> createState() => _SettingsHomeState();
}

class _SettingsHomeState extends State<_SettingsHome> {
  final _query = TextEditingController();
  final _focus = FocusNode();
  final _scroll = ScrollController();
  String? _openHelp;
  static const _span = 96.0;
  static const _back = 36.0;
  static const _pill = 52.0;
  static const _titleSize = 32.0;
  static const _small = 0.56;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  double get _folded {
    if (!_scroll.hasClients) return 0;
    final v = (_scroll.offset / _span).clamp(0.0, 1.0);
    return Curves.easeInOut.transform(v);
  }

  Future<void> _openSearch() async {
    HapticFeedback.selectionClick();
    if (_scroll.hasClients && _scroll.offset > 0) {
      await _scroll.animateTo(0, duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);
    }
    if (mounted) _focus.requestFocus();
  }

  @override
  void dispose() {
    _query.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _go(_Category c, String? row) {
    _focus.unfocus();
    _flashPending = row;
    SettingsScreen._openCategory(c.id);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final cats = widget.screen._categories();
    final q = helpPlain(_query.text).trim();
    final searching = q.isNotEmpty || _focus.hasFocus;
    final hits = <(_Category, String, IconData)>[
      if (q.isNotEmpty)
        for (final c in cats)
          for (final r in c.rows)
            if (helpPlain(r.$1).contains(q) || helpPlain(c.title).contains(q)) (c, r.$1, r.$2),
    ];
    final topics = searching ? helpTopics() : const <HelpTopic>[];
    final asked = q.isEmpty
        ? [for (final id in kHelpCommon) ...topics.where((h) => h.id == id)]
        : topics.where((h) => h.matches(_query.text)).toList();

    final pad = MediaQuery.paddingOf(context).top;
    final titleTop = pad + 12 + _back + 18;
    final pillTop = titleTop + _titleSize * 1.05 + 18;

    return RiseScope(
      id: 'settings',
      once: false,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _focus.unfocus,
        child: Stack(
          children: [
            SingleChildScrollView(
              key: const PageStorageKey('settings-home'),
              controller: _scroll,
              clipBehavior: Clip.none,
              padding: EdgeInsets.fromLTRB(20, pillTop + _pill + 18, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: riseAll([
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(0, 0.02), end: Offset.zero).animate(a),
                        child: child,
                      ),
                    ),
                    child: searching
                        ? _results(gc, cats, hits, asked, q.isEmpty)
                        : Column(
                            key: const ValueKey('cats'),
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (fit.festiveSeason) ...[_festiveCard(gc), const SizedBox(height: 18)],
                              for (final (g, label) in [
                                (const {'general', 'training', 'alerts'}, t.settingsGroupApp),
                                (const {'home', 'widgets', 'beta'}, t.settingsGroupHome),
                                (const {'data', 'support', 'about'}, t.settingsGroupData),
                              ]) ...[
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(4, 6, 0, 10),
                                  child: Text(
                                    label.toUpperCase(),
                                    style: AppTheme.f(
                                      10.5,
                                      weight: FontWeight.w700,
                                      color: gc.textTertiary,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                ),
                                for (final c in cats.where((c) => g.contains(c.id))) ...[
                                  Rise(index: cats.indexOf(c) + 2, child: _bubble(gc, c)),
                                  const SizedBox(height: 10),
                                ],
                                const SizedBox(height: 12),
                              ],
                            ],
                          ),
                  ),
                ]),
              ),
            ),
            Positioned.fill(child: IgnorePointer(child: _bar(pad))),
            _header(gc, pad, titleTop, pillTop),
          ],
        ),
      ),
    );
  }

  Widget _bar(double pad) {
    final blur = HeadVeil(inset: pad);
    return AnimatedBuilder(
      animation: _scroll,
      builder: (context, _) {
        final p = _folded;
        if (p <= 0.001) return const SizedBox.shrink();
        return Align(
          alignment: Alignment.topCenter,
          child: Opacity(opacity: p, child: blur),
        );
      },
    );
  }

  Widget _header(GymColors gc, double pad, double titleTop, double pillTop) {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, box) {
          final w = box.maxWidth;
          return AnimatedBuilder(
            animation: _scroll,
            builder: (context, _) {
              final p = _folded;
              final blur = math.sin(p * math.pi) * 5;
              final scale = 1 - (1 - _small) * p;
              final titleH = _titleSize * 1.05;
              final small = pad + 12 + _back / 2 - titleH * _small / 2;
              final pillX = 20 + (w - 20 - _back - 20) * p;
              final pillY = pillTop + (pad + 12 - pillTop) * p;
              final pillW = (w - 40) + (_back - (w - 40)) * p;
              final pillH = _pill + (_back - _pill) * p;
              return Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: pad + 12,
                    child: RoundBtn(icon: Ic.chevronLeft, onTap: fit.backFromPreferences),
                  ),
                  Positioned(
                    left: 20 + (_back + 12) * p,
                    top: titleTop + (small - titleTop) * p,
                    child: IgnorePointer(
                      child: Transform.scale(
                        scale: scale,
                        alignment: Alignment.topLeft,
                        child: ImageFiltered(
                          enabled: blur > 0.3,
                          imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                          child: Text(
                            titleCase(t.settings),
                            style: AppTheme.f(
                              _titleSize,
                              weight: FontWeight.w800,
                              color: gc.text,
                              letterSpacing: -0.9,
                              height: 1.05,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: pillX,
                    top: pillY,
                    width: pillW,
                    height: pillH,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      decoration: BoxDecoration(
                        color: gc.bgRaised,
                        borderRadius: BorderRadius.circular(pillH / 2),
                        border: Border.all(
                          color: _focus.hasFocus
                              ? gc.text.withValues(alpha: 0.16)
                              : gc.border.withValues(alpha: gc.border.a * p),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          IgnorePointer(
                            ignoring: p > 0.5,
                            child: Opacity(
                              opacity: (1 - p / 0.6).clamp(0.0, 1.0),
                              child: OverflowBox(
                                alignment: Alignment.centerLeft,
                                minWidth: w - 40,
                                maxWidth: w - 40,
                                child: _search(gc),
                              ),
                            ),
                          ),
                          if (p > 0.45)
                            Positioned.fill(
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: _openSearch,
                                child: Opacity(
                                  opacity: ((p - 0.45) / 0.55).clamp(0.0, 1.0),
                                  child: Icon(PhosphorIconsRegular.magnifyingGlass, size: 16, color: gc.text),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _circle(GymColors gc, IconData icon, {double size = 40}) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: gc.text.withValues(alpha: 0.09), shape: BoxShape.circle),
    child: Icon(icon, size: size * 0.48, color: gc.text),
  );

  Widget _search(GymColors gc) {
    final on = _focus.hasFocus;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.magnifyingGlass, size: 18, color: on ? gc.text : gc.textTertiary),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _query,
              focusNode: _focus,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              style: AppTheme.f(16, weight: FontWeight.w500, color: gc.text),
              cursorColor: gc.text,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: t.settingsSearch,
                hintStyle: AppTheme.f(16, weight: FontWeight.w500, color: gc.textTertiary),
              ),
            ),
          ),
          AnimatedScale(
            scale: _query.text.isEmpty ? 0 : 1,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutBack,
            child: GestureDetector(
              onTap: () => setState(_query.clear),
              child: Icon(PhosphorIconsRegular.xCircle, size: 20, color: gc.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _festiveCard(GymColors gc) {
    return Pressable(
      onTap: fit.toggleFestive,
      scale: 0.975,
      child: Container(
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
        child: Row(
          children: [
            _circle(gc, PhosphorIconsRegular.snowflake),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.festiveSetting,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(16, weight: FontWeight.w600, color: gc.text),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.festiveSettingHint,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            TinySwitch(on: fit.festiveOn),
            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }

  Widget _bubble(GymColors gc, _Category c) {
    return ValueListenableBuilder<String>(
      valueListenable: SettingsScreen._desk,
      builder: (context, sec, _) => _bubbleBody(gc, c, SettingsScreen._deskOn && sec == c.id),
    );
  }

  Widget _bubbleBody(GymColors gc, _Category c, bool on) {
    return Pressable(
      onTap: () => _go(c, null),
      scale: 0.975,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: gc.bgRaised,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: on ? gc.text.withValues(alpha: 0.55) : Colors.transparent, width: 1.4),
        ),
        child: Row(
          children: [
            _circle(gc, c.icon),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                c.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(16, weight: FontWeight.w600, color: gc.text),
              ),
            ),
            Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textTertiary),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }

  void _goHelp(List<_Category> cats, HelpTopic h) {
    final section = h.section;
    if (section != null) {
      final c = cats.where((c) => c.id == section).firstOrNull;
      if (c != null) _go(c, h.row);
      return;
    }
    _focus.unfocus();
    h.go?.call();
  }

  Widget _helpLabel(GymColors gc, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 6, 0, 10),
    child: Text(
      text.toUpperCase(),
      style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4),
    ),
  );

  Widget _helpGroup(GymColors gc, List<_Category> cats, List<HelpTopic> list) => Container(
    decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < list.length; i++) _helpRow(gc, cats, list[i], last: i == list.length - 1),
      ],
    ),
  );

  Widget _helpRow(GymColors gc, List<_Category> cats, HelpTopic h, {required bool last}) {
    final open = _openHelp == h.id;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: gc.border.withValues(alpha: 0.6))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: open,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _openHelp = open ? null : h.id);
              },
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 15, 14, 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        h.question,
                        style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text, height: 1.3),
                      ),
                    ),
                    const SizedBox(width: 12),
                    AnimatedRotation(
                      turns: open ? 0.5 : 0,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      child: Icon(PhosphorIconsRegular.caretDown, size: 15, color: gc.textTertiary),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(h.answer, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
                        if (h.leads)
                          Semantics(
                            button: true,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                _goHelp(cats, h);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      t.helpGo,
                                      style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(PhosphorIconsBold.arrowUpRight, size: 13, color: gc.accent),
                                  ],
                                ),
                              ),
                            ),
                          )
                        else
                          const SizedBox(height: 10),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _results(
    GymColors gc,
    List<_Category> cats,
    List<(_Category, String, IconData)> hits,
    List<HelpTopic> asked,
    bool empty,
  ) {
    if (empty) {
      return Column(
        key: const ValueKey('common'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_helpLabel(gc, t.helpCommon), _helpGroup(gc, cats, asked)],
      );
    }
    if (hits.isEmpty && asked.isEmpty) {
      return Padding(
        key: const ValueKey('none'),
        padding: const EdgeInsets.fromLTRB(4, 12, 4, 12),
        child: Text(
          t.helpNoResults,
          style: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary),
        ),
      );
    }
    return Column(
      key: ValueKey('hits${hits.length}-${asked.length}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < hits.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          Pressable(
            onTap: () => _go(hits[i].$1, hits[i].$2),
            scale: 0.975,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  _circle(gc, hits[i].$3, size: 38),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hits[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(16, weight: FontWeight.w600, color: gc.text),
                        ),
                        Text(
                          hits[i].$1.title,
                          style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        if (asked.isNotEmpty) ...[
          if (hits.isNotEmpty) const SizedBox(height: 22),
          _helpLabel(gc, t.helpQuestions),
          _helpGroup(gc, cats, asked),
        ],
      ],
    );
  }
}
