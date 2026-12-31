import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart';
import '../widgets/ui_kit.dart';

void showStartSheet(BuildContext context, {DateTime? day, bool marked = false}) {
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => StartSheet(day: day, marked: marked),
  );
}

class StartSheet extends StatefulWidget {
  const StartSheet({super.key, this.day, this.marked = false});

  final DateTime? day;
  final bool marked;

  @override
  State<StartSheet> createState() => _StartSheetState();
}

class _StartSheetState extends State<StartSheet> {
  DateTime? get day => widget.day;
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final planned = fit.routinesOn(day ?? todayDate()).where((r) => r.exerciseIds.isNotEmpty).toList();
    final others = [
      for (final group in fit.routineGroups) ...fit.routinesInGroup(group),
      ...fit.routinesInGroup(''),
    ].where((r) => !planned.contains(r) && r.exerciseIds.isNotEmpty).toList();
    final few = planned.isEmpty ? 3 : 2;
    final folds = others.length > few + 1;
    final recent = !folds ? others : [for (final r in fit.routinesByLastDone) if (others.contains(r)) r].take(few).toList();
    final shown = _all ? others : recent;
    final low = MediaQuery.sizeOf(context).height < 620 || MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final options = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (planned.isNotEmpty || others.isNotEmpty) _label(gc, t.orStartFrom),
        _option(context, gc, PhosphorIconsRegular.listPlus, t.pickExercisesOption, () => fit.startPicking(on: day)),
        const SizedBox(height: 8),
        _option(context, gc, PhosphorIconsRegular.person, t.chooseFocusOption, () => fit.startWorkout(null, day)),
        if (widget.marked) ...[
          const SizedBox(height: 14),
          GhostButton(
              label: t.trainedJustMark,
              icon: PhosphorIconsRegular.check,
              onTap: () => Navigator.of(context).pop()),
        ],
      ],
    );
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
      padding: sheetPad(context),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(widget.marked ? t.trainedWhat : day == null ? t.startTitle : t.logTitle,
              subtitle: t.longDate(day ?? todayDate())),
          if (day != null) ...[
            const SizedBox(height: 12),
            Text(widget.marked ? t.trainedWhatHint : t.logHint,
                textAlign: TextAlign.center, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textTertiary)),
          ],
          const SizedBox(height: 18),
          Flexible(
            child: SheetScroll(
              child: AnimatedSize(
                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final r in planned) ...[
                      _plannedCard(context, gc, r),
                      const SizedBox(height: 10),
                    ],
                    if (others.isNotEmpty) ...[
                      if (planned.isNotEmpty) const SizedBox(height: 8),
                      _label(gc, t.yourRoutines),
                      for (final r in shown) ...[
                        _routineRow(context, gc, r),
                        const SizedBox(height: 8),
                      ],
                      if (folds) _more(gc, others.length - few),
                      const SizedBox(height: 6),
                    ],
                    if (low) options,
                  ],
                ),
              ),
            ),
          ),
          if (!low) ...[
            if (planned.isNotEmpty || others.isNotEmpty) const SizedBox(height: 12),
            options,
          ],
        ],
      ),
    );
  }

  Widget _more(GymColors gc, int hidden) => Pressable(
        scale: 0.98,
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _all = !_all);
        },
        child: SizedBox(
          height: 44,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Flexible(
              child: Text(_all ? t.showLess : t.startMoreRoutines(hidden),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.textSecondary)),
            ),
            const SizedBox(width: 7),
            AnimatedRotation(
              turns: _all ? 0.5 : 0,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: Icon(PhosphorIconsBold.caretDown, size: 12, color: gc.textSecondary),
            ),
          ]),
        ),
      );

  String _detail(Routine r) {
    final ago = fit.daysSinceDone(r.id);
    return [t.exerciseCount(r.exerciseIds.length), if (ago != null) t.lastDoneAgo(ago)].join(' · ');
  }

  Widget _label(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8),
        child: Text(text.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  Widget _plannedCard(BuildContext context, GymColors gc, Routine r) {
    return Pressable(
      scale: 0.98,
      onTap: () => _go(context, () => fit.startRoutine(r, on: day)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: gc.emberSoft,
          border: Border.all(color: gc.ember.withValues(alpha: 0.4)),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(day == null ? t.todaysRoutine : t.plannedRoutine,
                    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.brass, letterSpacing: 1.4)),
                const SizedBox(height: 6),
                Text(fit.routineTitle(r),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 2),
                Text(_detail(r),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
            child: Icon(PhosphorIconsFill.play, size: 18, color: gc.onEmber),
          ),
        ]),
      ),
    );
  }

  Widget _routineRow(BuildContext context, GymColors gc, Routine r) {
    return Pressable(
      scale: 0.98,
      onTap: () => _go(context, () => fit.startRoutine(r, on: day)),
      child: SoftCard(
        radius: 16,
        color: gc.bgRaised2,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(r.group.isEmpty ? fit.routineTitle(r) : '${r.group} · ${fit.routineTitle(r)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 2),
                Text(_detail(r),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(PhosphorIconsFill.play, size: 14, color: gc.textSecondary),
        ]),
      ),
    );
  }

  Widget _option(
      BuildContext context, GymColors gc, IconData icon, String label, VoidCallback action) {
    return Pressable(
      scale: 0.98,
      onTap: () => _go(context, action),
      child: SoftCard(
        radius: 16,
        color: gc.bgRaised2,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          Icon(icon, size: 19, color: gc.textSecondary),
          const SizedBox(width: 13),
          Expanded(child: Text(label, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text))),
        ]),
      ),
    );
  }

  void _go(BuildContext context, VoidCallback action) {
    Navigator.of(context).pop();
    action();
  }
}
