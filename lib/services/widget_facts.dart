import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart' show Bidi;

import '../catalog/body_svg.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart' show exerciseName;
import '../models/workout.dart' show Routine, SetKind;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/body_map.dart';
import '../widgets/exercise_art.dart' show loadExerciseArt;
import '../widgets/nutrition_art.dart';
import '../widgets/ui_kit.dart' show sentenceCase;
import 'widget_group.dart';

class WidgetFacts {
  const WidgetFacts._();

  static const session = 'SessionWidgetProvider';
  static const history = 372;
  static const ahead = 13;
  static const bodyDays = 7;
  static const _bodyScale = 1.6;
  static String _bodyDrawn = '';

  static Map<String, Object?> build({Map<String, String> arts = const {}}) {
    final today = todayDate();
    return {
      'end': stamp(today),
      'rtl': Bidi.isRtlLanguage(intlLocale),
      'first': fit.weekStartDay,
      'streak': fit.currentStreak,
      'goal': fit.weeklyTarget,
      'levels': fit.heatmapLevelsFor(history).join(),
      'states': [
        for (var i = history - 1; i >= 0; i--) _state(shiftDays(today, -i)),
      ].join(),
      'names': [for (var d = 1; d <= 7; d++) t.weekdayInitial(d)],
      'shorts': [for (var d = 1; d <= 7; d++) sentenceCase(t.weekdayShort(d))],
      'months': [for (var m = 1; m <= 12; m++) t.monthName(m)],
      'counts': [for (var n = 0; n <= 31; n++) t.dayCount(n)],
      'words': _words(),
      'plan': {
        for (var i = -6; i <= ahead; i++)
          stamp(shiftDays(today, i)): ?_day(shiftDays(today, i), arts, detailed: i >= 0),
      },
      'muscles': [
        for (final r in fit.muscleProgress(bodyDays))
          {
            'name': t.muscle(r.id),
            'sets': r.sets,
            'target': r.target,
            'label': _half(r.sets),
            'goal': _half(r.target),
          },
      ],
      'body': _body(),
      'food': _food(today),
    };
  }

  static int _state(DateTime day) => !fit.isDateDone(day)
      ? 0
      : fit.isDatePartial(day)
          ? 2
          : 1;

  static String _half(double v) => fmt((v * 2).round() / 2);

  static Map<String, String> _words() => {
        'days': t.daysUnit(fit.currentStreak),
        'streak': sentenceCase(t.streakCaps),
        'week': t.thisWeekTitle,
        'activity': sentenceCase(t.activityLabel),
        'yearDays': '${sentenceCase(t.activityLabel)} · ${t.dayCount([
          for (var i = 0; i < 365; i++) shiftDays(todayDate(), -i),
        ].where(fit.isDateDone).length)}',
        'rest': t.restDayShort,
        'body': sentenceCase(t.muscleMap),
        'window': t.daysShort(bodyDays),
        'empty': t.muscleMapEmpty,
        'sets': t.muscleSetsList,
        'setsShort': t.statSets,
        'left': sentenceCase(t.kcalRemaining),
        'over': t.kcalOver,
        'today': t.homeCardFocus,
        'tomorrow': t.tomorrow,
        'start': t.circuitStart,
        'choose': t.startTitle,
        'ready': t.widgetSessionDone,
        'recover': t.widgetSessionRest,
        for (var m = 1; m <= 12; m++) 'm${m - 1}': t.monthShort(m),
      };

  static Map<String, Object?>? _day(DateTime day, Map<String, String> arts, {required bool detailed}) {
    final past = day.isBefore(todayDate());
    if (past) {
      final done = fit.sessionsOn(day);
      if (done.isNotEmpty) {
        final s = done.first;
        final routine = fit.routineById(s.routineId ?? '');
        final title = s.name ?? (routine == null ? (s.bare ? t.kindStrength : t.stickerWorkout) : fit.routineTitle(routine));
        return {'title': title, 'detail': s.bare ? durationLabel(s.durationSec) : t.setCount(s.setCount), 'done': true};
      }
    }
    final routine = fit.routineOn(day);
    if (routine == null) return null;
    final slots = fit.routineSlots(routine);
    return {
      'title': fit.routineTitle(routine),
      'detail': t.exerciseCount(slots.length),
      'done': day == todayDate() ? fit.todayPlanDone : false,
      if (detailed)
        'items': [
          for (final s in slots.take(14))
            {
              'name': exerciseName(s.ex),
              'sets': _sets(routine, s.slot),
              'art': ?arts[s.ex.art],
            },
        ],
    };
  }

  static String _sets(Routine r, String slot) {
    final n = fit.routineSets(r, slot);
    final planned = fit.plannedSets(r, slot).where((p) => p.kind != SetKind.warmup && p.reps != null);
    return planned.isEmpty ? t.setCount(n) : ltr('$n × ${planned.first.reps}');
  }

  static List<Map<String, Object?>> _body() {
    final heat = fit.muscleHeatOver(bodyDays);
    final sets = fit.muscleSetsOver(bodyDays);
    final ids = [
      for (final e in heat.entries)
        if (heatLevel(e.value) > 0) e.key,
    ]..sort((a, b) {
        final c = heat[b]!.compareTo(heat[a]!);
        return c != 0 ? c : (sets[b] ?? 0).compareTo(sets[a] ?? 0);
      });
    return [
      for (final id in ids) {'name': t.muscle(id), 'level': heatLevel(heat[id]!), 'label': _half(sets[id] ?? 0)},
    ];
  }

  static Map<String, Object?> _food(DateTime today) {
    if (!fit.nutritionBeta) return {'off': t.widgetNutritionOffHome};
    final g = fit.goalsFor(today);
    final shake = fit.shakeFood;
    final days = [for (var i = 6; i >= 0; i--) shiftDays(today, -i)];
    double part(num value, num goal) => goal <= 0 ? 0 : double.parse((value / goal).toStringAsFixed(3));
    Map<String, Object?> card(double kcal, double protein, double carbs, double fat) {
      final left = fit.energyOf(g.kcal) - fit.energyOf(kcal);
      return {
        'left': '${left.abs()}',
        'over': left < 0,
        'eaten': '${fit.energyOf(kcal)}',
        'goal': '${fit.energyOf(g.kcal)} ${fit.energyUnit}',
        'share': part(kcal, g.kcal),
        'macros': [
          for (final (name, value, goal) in [
            (t.macroProtein, protein, g.protein),
            (t.macroCarbs, carbs, g.carbs),
            (t.macroFat, fat, g.fat),
          ])
            {'name': sentenceCase(name), 'value': '${value.round()}', 'goal': '$goal', 'share': part(value, goal)},
        ],
      };
    }

    final total = fit.totalOn(today);
    return {
      'today': card(total.kcal, total.protein, total.carbs, total.fat),
      'empty': card(0, 0, 0, 0),
      'kcal': [for (final d in days) part(fit.totalOn(d).kcal, fit.goalsFor(d).kcal)],
      'water': [for (final d in days) part(fit.waterOn(d), fit.goalsFor(d).waterMl)],
      'protein': [for (final d in days) part(fit.totalOn(d).protein, fit.goalsFor(d).protein)],
      'waterCard': {
        'title': sentenceCase(t.waterLabel),
        'goal': '/ ${fit.waterLabel(g.waterMl)}',
        'pill': '+ ${fit.waterLabel(g.glassMl)}',
      },
      'proteinCard': {
        'title': sentenceCase(t.macroProtein),
        'goal': '/ ${g.protein} g',
        'pill': shake == null ? t.widgetPickShake : '+ ${shake.macros.protein.round()} g',
      },
    };
  }

  static String tones(GymColors gc) => [
        gc.text,
        gc.textSecondary,
        gc.textTertiary,
        gc.border,
        gc.accent,
        gc.sage,
        gc.ember,
        gc.onEmber,
        gc.danger,
        gc.water,
        gc.protein,
        gc.carbs,
        gc.fat,
        gc.warn,
        gc.heatEmpty,
        for (var i = 1; i <= heatLevels; i++) heatLevelColor(gc, i),
      ].map(hex).join(',');

  static Future<void> save({
    required GymColors day,
    required GymColors night,
    required bool Function(String provider) wants,
  }) async {
    final dir = (await WidgetGroup.frames())..createSync(recursive: true);
    final arts = wants(session) ? await drawArts(dir) : const <String, String>{};
    if (wants('BodyWidgetProvider')) await _saveBody(dir, day, night);
    await HomeWidget.saveWidgetData<String>('art_tones', tones(day));
    await HomeWidget.saveWidgetData<String>('art_tones_night', tones(night));
    await HomeWidget.saveWidgetData<String>('art_facts', jsonEncode(build(arts: arts)));
  }

  static Future<void> _saveBody(Directory dir, GymColors day, GymColors night) async {
    final heat = fit.muscleHeatOver(bodyDays);
    final key = '${heatToken(heat)}|${tones(day)}|${tones(night)}|${currentBody.id}';
    if (key == _bodyDrawn && File('${dir.path}/body_back_night.png').existsSync()) return;
    for (final (suffix, gc) in [('', day), ('_night', night)]) {
      for (final front in [true, false]) {
        final path = '${dir.path}/body_${front ? 'front' : 'back'}$suffix.png';
        await File(path).writeAsBytes(await drawBody(gc, heat, front: front), flush: true);
      }
    }
    await HomeWidget.saveWidgetData<String>('art_body', '${dir.path}/body_');
    _bodyDrawn = key;
  }

  static Future<List<int>> drawBody(GymColors gc, Map<String, double> heat, {required bool front}) async {
    const half = bodyViewW / 2;
    const air = 16.0;
    final view = Rect.fromLTRB(front ? -air : half, -air, front ? half : bodyViewW + air, bodyViewH + air);
    final size = Size(view.width * _bodyScale, view.height * _bodyScale);
    final whole = await _image(size, (canvas) {
      BodyPainter(
        gc: gc,
        token: '',
        crop: view,
        color: (id) => heatColor(gc, heat[id] ?? 0),
      ).paint(canvas, size);
    });
    final box = await _drawnBounds(whole);
    final png = await _png(box.size, (canvas) => canvas.drawImage(whole, -box.topLeft, Paint()));
    whole.dispose();
    return png;
  }

  static Future<Rect> _drawnBounds(ui.Image image) async {
    final data = (await image.toByteData())!;
    var l = image.width, t = image.height, r = 0, b = 0;
    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        if (data.getUint8((y * image.width + x) * 4 + 3) < 8) continue;
        if (x < l) l = x;
        if (x > r) r = x;
        if (y < t) t = y;
        if (y > b) b = y;
      }
    }
    if (r < l) return Offset.zero & Size(image.width.toDouble(), image.height.toDouble());
    return Rect.fromLTRB(l - 3, t - 3, r + 4, b + 4);
  }

  static Future<Map<String, String>> drawArts(Directory dir) async {
    const side = 132.0;
    final out = <String, String>{};
    final today = todayDate();
    for (final day in [today, shiftDays(today, 1)]) {
      final routine = fit.routineOn(day);
      if (routine == null) continue;
      for (final s in fit.routineSlots(routine).take(14)) {
        final slug = s.ex.art;
        if (slug.isEmpty || out.containsKey(slug)) continue;
        final file = File('${dir.path}/art_${slug.replaceAll(RegExp(r'[^a-zA-Z0-9-]'), '_')}.png');
        if (!file.existsSync()) {
          try {
            final art = await loadExerciseArt(slug, still: true);
            final b = art.bounds;
            final k = side / b.longestSide;
            await file.writeAsBytes(
                await _png(Size(b.width * k, b.height * k), (canvas) {
                  canvas
                    ..scale(k)
                    ..translate(-b.left, -b.top)
                    ..drawPath(art.frames.first, Paint()..color = const Color(0xFFFFFFFF));
                }),
                flush: true);
          } catch (_) {
            continue;
          }
        }
        out[slug] = file.path;
      }
    }
    return out;
  }

  static Future<List<int>> _png(Size size, void Function(Canvas canvas) draw) async {
    final image = await _image(size, draw);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data!.buffer.asUint8List();
  }

  static Future<ui.Image> _image(Size size, void Function(Canvas canvas) draw) async {
    final recorder = ui.PictureRecorder();
    draw(Canvas(recorder));
    final picture = recorder.endRecording();
    final image = await picture.toImage(size.width.ceil(), size.height.ceil());
    picture.dispose();
    return image;
  }

  static String stamp(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static String hex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';
}
