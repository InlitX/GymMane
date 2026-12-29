import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

class PlaceFixCard extends StatelessWidget {
  const PlaceFixCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final off = fit.routineMisfits;
    final names = {for (final m in off) fit.routineTitle(m.routine)}.join(' · ');
    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: off.isEmpty
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Semantics(
                button: true,
                child: Pressable(
                  scale: 0.98,
                  onTap: () => showPlaceFixSheet(context),
                  child: Container(
                    padding: const EdgeInsetsDirectional.fromSTEB(14, 13, 12, 13),
                    decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t.placeFixTitle(off.length),
                              style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                          const SizedBox(height: 3),
                          Text(names,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                          const SizedBox(height: 8),
                          Text(t.placeFixSee, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent)),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      _Fan(off.take(3).map((m) => m.ex).toList()),
                    ]),
                  ),
                ),
              ),
            ),
    );
  }
}

class _Fan extends StatelessWidget {
  const _Fan(this.exercises);

  final List<Exercise> exercises;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const side = 44.0, step = 16.0;
    return SizedBox(
      width: side + step * (exercises.length - 1),
      height: side,
      child: Stack(children: [
        for (final (i, ex) in exercises.indexed.toList().reversed)
          PositionedDirectional(
            start: step * i,
            child: Container(
              width: side,
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: gc.bgRaised2, width: 2),
              ),
              child: ExerciseMedia(ex: ex, height: side, radius: 12, bordered: false),
            ),
          ),
      ]),
    );
  }
}

void showPlaceFixSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(listenable: fit, builder: (_, _) => const _PlaceFixSheet()),
    );

void _swap(BuildContext context, RoutineMisfit m, Exercise to) {
  final undo = fit.swapInRoutine(m.routine.id, m.slot, to.id);
  if (undo == null) return;
  HapticFeedback.lightImpact();
  showNotchToast(
    context,
    t.placeFixDone(fit.routineTitle(m.routine)),
    icon: PhosphorIconsFill.checkCircle,
    accent: context.gc.sage,
    action: t.undo,
    onTap: undo,
    duration: const Duration(seconds: 5),
  );
}

class _PlaceFixSheet extends StatelessWidget {
  const _PlaceFixSheet();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final off = fit.routineMisfits;
    if (off.isEmpty) {
      return AppSheet(children: [
        const SizedBox(height: 10),
        Icon(PhosphorIconsRegular.checkCircle, size: 40, color: gc.sage),
        const SizedBox(height: 12),
        Text(t.placeFixClear,
            textAlign: TextAlign.center,
            style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.35)),
        const SizedBox(height: 22),
        PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop(), height: 52),
      ]);
    }
    return AppSheet(children: [
      SheetTitle(t.placeFixSheet, subtitle: t.placeFixHint),
      for (final (i, m) in off.indexed) ...[
        if (i == 0 || off[i - 1].routine.id != m.routine.id) ...[
          const SizedBox(height: 20),
          SectionLabel(fit.routineTitle(m.routine)),
        ],
        const SizedBox(height: 10),
        _MisfitCard(key: ValueKey('${m.routine.id}/${m.slot}'), misfit: m),
      ],
    ]);
  }
}

class _MisfitCard extends StatelessWidget {
  const _MisfitCard({super.key, required this.misfit});

  final RoutineMisfit misfit;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ex = misfit.ex;
    final to = fit.replacementsHere(misfit.routine, ex).firstOrNull;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Opacity(
          opacity: 0.6,
          child: _line(gc, ex, t.placeFixNeeds(t.equipment(gearOf(ex)))),
        ),
        const SizedBox(height: 10),
        if (to == null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 56, bottom: 4),
            child: Text(t.placeFixNone, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
          )
        else ...[
          _line(gc, to, '${muscleLabel(to.primary)} · ${t.equipment(gearOf(to))}'),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: _action(gc, t.placeFixOther, () => _pick(context, misfit)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _action(gc, t.placeFixSwap, () => _swap(context, misfit, to), strong: true),
            ),
          ]),
        ],
      ]),
    );
  }

  Widget _action(GymColors gc, String label, VoidCallback onTap, {bool strong = false}) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: strong ? gc.ember : gc.bgRaised,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(13.5, weight: FontWeight.w700, color: strong ? gc.onEmber : gc.text)),
          ),
        ),
      );
}

Widget _line(GymColors gc, Exercise ex, String detail) => Row(children: [
      SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 12)),
      const SizedBox(width: 12),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(exerciseName(ex),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.25)),
          const SizedBox(height: 2),
          Text(detail,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
        ]),
      ),
    ]);

void _pick(BuildContext context, RoutineMisfit m) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        return AppSheet(children: [
          SheetTitle(t.placeFixOther, subtitle: t.placeFixInstead(exerciseName(m.ex))),
          const SizedBox(height: 16),
          for (final to in fit.replacementsHere(m.routine, m.ex).take(15))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Pressable(
                scale: 0.98,
                onTap: () {
                  Navigator.of(sheet).pop();
                  _swap(context, m, to);
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                  child: _line(gc, to, '${muscleLabel(to.primary)} · ${t.equipment(gearOf(to))}'),
                ),
              ),
            ),
        ]);
      },
    );
