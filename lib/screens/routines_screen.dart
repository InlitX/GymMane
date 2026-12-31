import 'package:flutter/material.dart';
import '../app/desktop.dart';
import '../widgets/body_map.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/program_templates.dart';
import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../services/plan_pdf.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/pdf_preview.dart';
import '../widgets/plan_muscles.dart';
import '../widgets/routine_folder.dart';
import '../widgets/svg_icon.dart';
import '../widgets/ui_kit.dart';
import 'circuit_screen.dart';
import 'plan_import_sheet.dart';

class RoutinesScreen extends StatelessWidget {
  const RoutinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final header = <Widget>[
      ScreenHeader(
        title: t.routines,
        onBack: fit.backFromRoutines,
        actions: [
          Semantics(
            button: true,
            label: t.importRoutines,
            child: RoundAction(
              onTap: () => showPlanImportSheet(context),
              child: Icon(PhosphorIconsRegular.downloadSimple, size: 17, color: gc.text),
            ),
          ),
          if (fit.activeRoutines.isNotEmpty) ...[
            const SizedBox(width: 8),
            Semantics(
              button: true,
              label: t.shareWeek,
              child: RoundAction(
                onTap: () => _shareMenu(context),
                child: Icon(PhosphorIconsRegular.shareNetwork, size: 17, color: gc.text),
              ),
            ),
          ],
        ],
      ),
    ];
    final plan = <Widget>[
      Row(children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: CurvedAnimation(parent: a, curve: const Interval(0.45, 1)),
              child: child,
            ),
            layoutBuilder: (current, previous) =>
                Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?current]),
            child: Padding(
              key: ValueKey(fit.rotation),
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text((fit.rotation ? t.rotationTitle : t.weeklyPlan).toUpperCase(), maxLines: 1, style: _label(gc)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SegToggle(
          [
            SegOption(t.planFixedWeek, !fit.rotation, () => fit.setRotation(false)),
            SegOption(t.planRotation, fit.rotation, () => fit.setRotation(true)),
          ],
          hPad: 10,
          vPad: 5,
          fontSize: 11,
        ),
      ]),
      const SizedBox(height: 10),
      AnimatedSize(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (current, previous) =>
              Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
          transitionBuilder: (child, a) => FadeTransition(
            opacity: CurvedAnimation(parent: a, curve: const Interval(0.45, 1)),
            child: SlideTransition(
              position: Tween(
                begin: Offset(child.key == const ValueKey(true) ? 0.06 : -0.06, 0),
                end: Offset.zero,
              ).animate(a),
              child: child,
            ),
          ),
          child: KeyedSubtree(
            key: ValueKey(fit.rotation),
            child: fit.rotation
                ? _rotationCard(context, gc)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SoftCard(
                        radius: 22,
                        borderColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        child: Column(children: [for (int i = 0; i < 7; i++) _dayRow(context, gc, i)]),
                      ),
                      if (fit.activeRoutines.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        _plansRow(context, gc),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    ];
    if (fit.planMuscles.isNotEmpty) plan.addAll(const [SizedBox(height: 12), PlanMusclesCard()]);
    final mine = <Widget>[
      Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: Text(t.yourRoutines.toUpperCase(), style: _label(gc)),
      ),
      const SizedBox(height: 12),
      if (fit.activeRoutines.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 26),
          child: Text(t.noRoutines,
              textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
        )
      else ...[
        for (final group in fit.routineGroups) ...[
          _groupBlock(context, gc, group),
          const SizedBox(height: 12),
        ],
        if (fit.routineGroups.isNotEmpty && fit.routinesInGroup('').isNotEmpty) const SizedBox(height: 6),
        _folders(context, fit.routinesInGroup('')),
      ],
      if (fit.archivedRoutines.isNotEmpty) ...[
        const SizedBox(height: 6),
        _archivedHeader(gc),
        AnimatedSize(
          duration: const Duration(milliseconds: 340),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 260),
            opacity: fit.showArchivedRoutines ? 0.6 : 0,
            child: fit.showArchivedRoutines
                ? _folders(context, fit.archivedRoutines)
                : const SizedBox(width: double.infinity),
          ),
        ),
      ],
    ];
    final acts = <Widget>[
      PrimaryButton(
        label: t.newRoutine,
        onTap: () => fit.openRoutine(fit.createRoutine()),
      ),
      const SizedBox(height: 10),
      GhostButton(
        label: t.templates,
        icon: PhosphorIconsRegular.stack,
        onTap: () => _openTemplates(context),
      ),
      const SizedBox(height: 10),
      GhostButton(
        label: t.importRoutines,
        icon: PhosphorIconsRegular.downloadSimple,
        onTap: () => showPlanImportSheet(context),
      ),
      if (fit.aiOn) ...[
        const SizedBox(height: 10),
        GhostButton(
          label: t.aiRoutine,
          icon: PhosphorIconsRegular.sparkle,
          onTap: fit.goAiPlan,
        ),
      ],
      const SizedBox(height: 30),
      const CircuitSection(),
    ];
    if (DesktopScope.of(context)) {
      return RiseScope(
        id: 'routines',
        child: SingleChildScrollView(
          key: const PageStorageKey('routines'),
          clipBehavior: Clip.none,
          padding: const EdgeInsets.fromLTRB(32, 30, 32, 48),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ...riseAll(header),
            const SizedBox(height: 22),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: 400,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll([...plan, const SizedBox(height: 16), ...acts], from: 1)),
              ),
              const SizedBox(width: 32),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll(mine, from: 2)),
              ),
            ]),
          ]),
        ),
      );
    }
    return RiseScope(
      id: 'routines',
      child: SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        key: const PageStorageKey('routines'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: riseAll([
            ...header,
            const SizedBox(height: 22),
            ...plan,
            const SizedBox(height: 30),
            ...mine,
            const SizedBox(height: 16),
            ...acts,
          ]),
        ),
      ),
      ),
    );
  }

  TextStyle _label(GymColors gc) =>
      AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4);

  void _shareMenu(BuildContext context) {
    final gc = context.gc;
    final planned = fit.activeRoutines.where((r) => [for (var d = 1; d <= 7; d++) ...fit.planIdsOn(d)].contains(r.id)).toList();
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.85),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 18),
              _shareOption(gc, PhosphorIconsRegular.calendarDots, t.shareWeek, t.shareWeekHint, () {
                Navigator.pop(sheet);
                sharePlan(planned.isEmpty ? fit.activeRoutines : [
                  ...planned,
                  ...fit.activeRoutines.where((r) => !planned.contains(r)),
                ], title: t.weeklyPlan);
              }),
              _shareOption(gc, PhosphorIconsRegular.filePdf, t.pdfPlan, t.pdfPlanHint, () {
                Navigator.pop(sheet);
                final list = planned.isEmpty ? fit.activeRoutines : [
                  ...planned,
                  ...fit.activeRoutines.where((r) => !planned.contains(r)),
                ];
                if (list.isNotEmpty) showPdfPreview(context, () => draftPlanPdf(list, week: true));
              }),
              const SizedBox(height: 14),
              Text(t.shareRoutine.toUpperCase(),
                  style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
              const SizedBox(height: 8),
              for (final r in [
                for (final group in fit.routineGroups) ...fit.routinesInGroup(group),
                ...fit.routinesInGroup(''),
              ])
                _shareOption(
                  gc,
                  PhosphorIconsRegular.listChecks,
                  fit.routineTitle(r),
                  [if (r.group.isNotEmpty) r.group, t.exerciseCount(r.exerciseIds.length)].join(' · '),
                  () {
                    Navigator.pop(sheet);
                    sharePlan([r]);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _plansRow(BuildContext context, GymColors gc) {
    Widget chip(String label, bool active, VoidCallback onTap, {IconData? icon}) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: active ? gc.ember : gc.bgRaised,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: active ? gc.ember : gc.border),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (icon != null) ...[
                Icon(icon, size: 13, color: gc.textSecondary),
                const SizedBox(width: 5),
              ],
              Text(label,
                  style: AppTheme.f(12.5,
                      weight: FontWeight.w600, color: active ? gc.onEmber : (icon != null ? gc.textSecondary : gc.text))),
            ]),
          ),
        );

    return SingleChildScrollView(
      key: const PageStorageKey('h-routines_screen-331'),
      scrollDirection: Axis.horizontal,
      child: Row(children: [
        for (final p in fit.savedPlans) ...[
          chip(p.name, p.id == fit.currentPlanId, () {
            if (p.id == fit.currentPlanId) return _planMenu(context, p);
            HapticFeedback.selectionClick();
            fit.switchPlan(p.id);
          }),
          const SizedBox(width: 8),
        ],
        chip(t.planNew, false, () => _newPlanSheet(context), icon: PhosphorIconsBold.plus),
      ]),
    );
  }

  Future<void> _namePlan(BuildContext context, {required bool empty}) async {
    final name = await askText(context, title: t.planName, hint: t.planNameHint);
    if (name != null && name.trim().isNotEmpty) fit.savePlanAs(name, empty: empty);
  }

  void _newPlanSheet(BuildContext context) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.planNew, subtitle: t.plansHint),
            const SizedBox(height: 14),
            _shareOption(gc, PhosphorIconsRegular.floppyDisk, t.planSaveWeek, t.planSaveWeekHint, () {
              Navigator.pop(sheet);
              _namePlan(context, empty: false);
            }, trailing: PhosphorIconsRegular.caretRight),
            _shareOption(gc, PhosphorIconsRegular.calendarBlank, t.planEmptyWeek, t.planEmptyWeekHint, () {
              Navigator.pop(sheet);
              _namePlan(context, empty: true);
            }, trailing: PhosphorIconsRegular.caretRight),
          ],
        ),
      ),
    );
  }

  void _planMenu(BuildContext context, SavedPlan p) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(p.name, subtitle: t.plansHint),
            const SizedBox(height: 14),
            OptionGroup([
              OptionItem(t.planRename, icon: PhosphorIconsRegular.pencilSimple, onTap: () async {
                Navigator.pop(sheet);
                final name = await askText(context, title: t.planName, initial: p.name, hint: t.planNameHint);
                if (name != null) fit.renamePlan(p.id, name);
              }),
              OptionItem(t.planDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
                Navigator.pop(sheet);
                final ok = await askConfirm(context,
                    title: t.planDelete, body: t.planDeleteBody, confirmLabel: t.delete, danger: true);
                if (ok) fit.deletePlan(p.id);
              }),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _shareOption(GymColors gc, IconData icon, String title, String hint, VoidCallback onTap,
      {IconData trailing = PhosphorIconsRegular.shareNetwork}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: gc.emberSoft, borderRadius: BorderRadius.circular(11)),
            child: Icon(icon, size: 19, color: gc.ember),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 2),
                Text(hint,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ],
            ),
          ),
          Icon(trailing, size: 16, color: gc.textSecondary),
        ]),
      ),
    );
  }

  void _openTemplates(BuildContext context) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.85),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.templates, subtitle: t.templatesHint),
              const SizedBox(height: 16),
              ListenableBuilder(
                listenable: fit,
                builder: (_, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [for (final template in kProgramTemplates) _templateCard(context, gc, template)],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _templateCard(
      BuildContext context, GymColors gc, ProgramTemplate template) {
    final have = fit.hasTemplate(template);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: have ? null : () {
        HapticFeedback.lightImpact();
        final made = fit.applyTemplate(template);
        if (made == 0 || !context.mounted) return;
        showNotchToast(context, t.templateAdded(made),
            subtitle: template.name, icon: PhosphorIconsFill.stack, accent: context.gc.sage);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: gc.bgRaised2,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: gc.emberSoft, borderRadius: BorderRadius.circular(12)),
              child: Icon(PhosphorIconsRegular.stack, size: 20, color: gc.ember),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(template.name,
                      style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, letterSpacing: 0.5)),
                  const SizedBox(height: 2),
                  Text(t.templateBlurb(template.id),
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  const SizedBox(height: 4),
                  Text(have ? t.templateHave : t.dayCount(template.days.length),
                      style: AppTheme.f(11, weight: FontWeight.w500, color: have ? gc.sage : gc.textTertiary)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AddMark(on: have),
          ],
        ),
      ),
    );
  }

  Widget _rotationCard(BuildContext context, GymColors gc) {
    final list = fit.rotationSteps;
    final step = fit.rotationStep;
    final routines = fit.rotationRoutines;
    return SoftCard(
      radius: 22,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(6, 14, 6, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(routines.isEmpty ? t.rotationEmpty : t.rotationHint,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ),
          if (list.length > 1) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(children: [
                for (var i = 0; i < list.length; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 260),
                      height: 5,
                      decoration: BoxDecoration(
                        color: i < step
                            ? gc.sage
                            : i == step
                                ? gc.ember
                                : gc.bgRaised2,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ],
              ]),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(t.rotationProgress(step, list.length),
                  style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
            ),
          ],
          const SizedBox(height: 8),
          ReorderableListView(
            shrinkWrap: true,
            buildDefaultDragHandles: false,
            physics: const NeverScrollableScrollPhysics(),
            proxyDecorator: liftedRow(14),
            onReorderStart: reorderPicked,
            onReorderEnd: reorderDropped,
            onReorder: fit.reorderRotation,
            children: [
              for (var i = 0; i < list.length; i++)
                if (RoutinesState.isRestStep(list[i]))
                  _rotationRestRow(context, gc, list[i], i, i == step)
                else
                  _rotationRow(context, gc, list[i], fit.rotationStepRoutine(list[i])!, i, i == step,
                      routines.indexWhere((r) => r.id == RoutinesState.routineOfStep(list[i]))),
            ],
          ),
          _rotationAddRow(gc, PhosphorIconsBold.plus, t.rotationAdd, () => _pickRotation(context)),
          if (routines.isNotEmpty)
            _rotationAddRow(gc, PhosphorIconsRegular.bed, t.rotationAddRest, () {
              HapticFeedback.selectionClick();
              fit.addRotationRest();
            }),
          if (list.length > 1) ...[
            Divider(height: 1, thickness: 1, indent: 12, endIndent: 12, color: gc.border.withValues(alpha: 0.6)),
            Row(children: [
              Expanded(child: _rotationAction(gc, PhosphorIconsRegular.skipForward, t.rotationSkip, fit.skipRotation)),
              Container(width: 1, height: 18, color: gc.border),
              Expanded(
                child: _rotationAction(
                    gc, PhosphorIconsRegular.arrowCounterClockwise, t.rotationRestart, fit.restartRotation),
              ),
            ]),
          ],
        ],
      ),
    );
  }

  Widget _rotationAddRow(GymColors gc, IconData icon, String label, VoidCallback onTap) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: gc.border, width: 1.5),
              ),
              child: Icon(icon, size: 13, color: gc.textSecondary),
            ),
            const SizedBox(width: 12),
            Text(label, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
          ]),
        ),
      );

  Widget _rotationRestRow(BuildContext context, GymColors gc, String id, int i, bool isNext) {
    final done = i < fit.rotationStep;
    final today = isNext && fit.restingToday;
    return Container(
      key: ValueKey('rot-$id'),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isNext ? gc.sageSoft : gc.bgRaised,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _rotationRestMenu(context, id, isNext),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 4, 10),
              child: Row(children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isNext ? gc.sage : (done ? gc.sageSoft : gc.bgRaised2),
                    shape: BoxShape.circle,
                  ),
                  child: done
                      ? Icon(PhosphorIconsBold.check, size: 13, color: gc.sage)
                      : Icon(PhosphorIconsFill.bed, size: 14, color: isNext ? gc.bg : gc.textSecondary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.restDayShort,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                      const SizedBox(height: 1),
                      Text(
                        [
                          if (today) t.rotationRestToday else if (isNext) t.rotationNext,
                          t.rotationRestHint,
                        ].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(11.5,
                            weight: isNext ? FontWeight.w700 : FontWeight.w500,
                            color: isNext ? gc.sage : gc.textTertiary),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ),
        ReorderableDragStartListener(
          index: i,
          child: Semantics(
            label: t.reorderHandle(t.restDayShort),
            child: SizedBox(
              width: 40,
              height: 48,
              child: Icon(PhosphorIconsRegular.dotsSixVertical, size: 18, color: gc.textTertiary),
            ),
          ),
        ),
      ]),
    );
  }

  void _rotationRestMenu(BuildContext context, String id, bool isNext) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.restDayShort, subtitle: t.rotationRestHint),
            const SizedBox(height: 14),
            OptionGroup([
              if (isNext)
                OptionItem(t.rotationSkipRest, icon: PhosphorIconsRegular.skipForward, onTap: () {
                  Navigator.pop(sheet);
                  fit.skipRotation();
                })
              else
                OptionItem(t.rotationMakeNext, icon: PhosphorIconsRegular.flagPennant, onTap: () {
                  Navigator.pop(sheet);
                  fit.setRotationNext(id);
                }),
              OptionItem(t.rotationRemove, icon: PhosphorIconsRegular.minusCircle, danger: true, onTap: () {
                Navigator.pop(sheet);
                fit.removeRotationRest(id);
              }),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _rotationAction(GymColors gc, IconData icon, String label, VoidCallback onTap) => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 14, color: gc.textSecondary),
              const SizedBox(width: 6),
              Flexible(
                child: FitText(label, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
              ),
            ]),
          ),
        ),
      );

  Widget _rotationRow(BuildContext context, GymColors gc, String stepId, Routine r, int i, bool isNext, int order) {
    final letter = String.fromCharCode(65 + order % 26);
    final done = i < fit.rotationStep;
    return Container(
      key: ValueKey('rot-$stepId'),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: isNext ? gc.emberSoft : gc.bgRaised,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _rotationMenu(context, stepId, r, isNext),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 4, 10),
              child: Row(children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isNext ? gc.ember : (done ? gc.sageSoft : gc.bgRaised2),
                    shape: BoxShape.circle,
                  ),
                  child: done
                      ? Icon(PhosphorIconsBold.check, size: 13, color: gc.sage)
                      : Text(letter,
                          style: AppTheme.f(13, weight: FontWeight.w800, color: isNext ? gc.onEmber : gc.text)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fit.routineTitle(r),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                      const SizedBox(height: 1),
                      Text(
                        [
                          if (isNext) t.rotationNext,
                          t.exerciseCount(r.exerciseIds.length),
                        ].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(11.5,
                            weight: isNext ? FontWeight.w700 : FontWeight.w500,
                            color: isNext ? gc.ember : gc.textTertiary),
                      ),
                    ],
                  ),
                ),
                if (r.exerciseIds.isNotEmpty && fit.showMiniBody) ...[
                  const SizedBox(width: 8),
                  MiniBody(sets: fit.routineMuscleSets(r), height: 38),
                ],
              ]),
            ),
          ),
        ),
        ReorderableDragStartListener(
          index: i,
          child: Semantics(
            label: t.reorderHandle(fit.routineTitle(r)),
            child: SizedBox(
              width: 40,
              height: 48,
              child: Icon(PhosphorIconsRegular.dotsSixVertical, size: 18, color: gc.textTertiary),
            ),
          ),
        ),
      ]),
    );
  }

  void _rotationMenu(BuildContext context, String stepId, Routine r, bool isNext) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(fit.routineTitle(r), subtitle: t.exerciseCount(r.exerciseIds.length)),
            const SizedBox(height: 14),
            OptionGroup([
              if (!isNext)
                OptionItem(t.rotationMakeNext, icon: PhosphorIconsRegular.flagPennant, onTap: () {
                  Navigator.pop(sheet);
                  fit.setRotationNext(stepId);
                }),
              if (r.exerciseIds.isNotEmpty)
                OptionItem(titleCase(t.startWorkout), icon: PhosphorIconsRegular.play, onTap: () {
                  Navigator.pop(sheet);
                  fit.startRoutine(r);
                }),
              OptionItem(t.editEntry, icon: PhosphorIconsRegular.pencilSimple, onTap: () {
                Navigator.pop(sheet);
                fit.openRoutine(r.id);
              }),
              OptionItem(t.routineAddAgain, icon: PhosphorIconsRegular.copySimple, onTap: () {
                Navigator.pop(sheet);
                fit.repeatRotationStep(stepId);
              }),
              OptionItem(t.rotationRemove, icon: PhosphorIconsRegular.minusCircle, danger: true, onTap: () {
                Navigator.pop(sheet);
                fit.removeRotationStep(stepId);
              }),
            ]),
          ],
        ),
      ),
    );
  }

  void _pickRotation(BuildContext context) {
    final gc = context.gc;
    final routines = [
      for (final group in fit.routineGroups) ...fit.routinesInGroup(group),
      ...fit.routinesInGroup(''),
    ];
    if (routines.isEmpty) {
      fit.openRoutine(fit.createRoutine());
      return;
    }
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) => Container(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.72),
          padding: sheetPad(sheet),
          decoration: sheetDecoration(gc),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.rotationAdd, subtitle: t.rotationPickHint),
              const SizedBox(height: 14),
              Flexible(
                child: OptionGroup(
                  scroll: true,
                  [
                    for (final r in routines)
                      OptionItem(
                        fit.routineTitle(r),
                        detail: fit.inRotation(r.id)
                            ? String.fromCharCode(65 + fit.rotationRoutines.indexOf(r) % 26)
                            : (r.group.isEmpty ? null : r.group),
                        selected: fit.inRotation(r.id),
                        onTap: () => fit.toggleRotationRoutine(r.id),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              PrimaryButton(label: t.done, onTap: () => Navigator.pop(sheet)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dayRow(BuildContext context, GymColors gc, int i) {
    final weekday = fit.weekdayAt(i);
    final day = fit.dateForWeekday(i);
    final assigned = fit.routinesOn(day);
    final isToday = todayDate().weekday == weekday;
    final moved = fit.movedOn(day);
    return Pressable(
      scale: 0.98,
      onTap: () => _pickRoutine(context, weekday, day),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Text(t.weekdayShort(weekday),
                maxLines: 1,
                softWrap: false,
                style: AppTheme.f(14, weight: FontWeight.w600, color: isToday ? gc.ember : gc.text)),
            const SizedBox(width: 14),
            if (moved) ...[
              Icon(PhosphorIconsBold.arrowsLeftRight, size: 12, color: gc.brass),
              const SizedBox(width: 6),
            ],
            Expanded(
              child: Text(assigned.isEmpty ? t.restDayShort : assigned.map(fit.routineTitle).join(' + '),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14, weight: FontWeight.w500, color: assigned.isNotEmpty ? gc.text : gc.textTertiary)),
            ),
            const SizedBox(width: 8),
            SvgPathIcon(Ic.chevronRight, size: 14, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _archivedHeader(GymColors gc) {
    final open = fit.showArchivedRoutines;
    return Semantics(
      button: true,
      expanded: open,
      label: t.archivedRoutines,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: fit.toggleArchivedRoutines,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 8, start: 4, top: 4),
          child: Row(
            children: [
              Icon(PhosphorIconsRegular.archive, size: 15, color: gc.textTertiary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(t.archivedRoutines,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary, letterSpacing: 1)),
              ),
              Text('${fit.archivedRoutines.length}',
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
              const SizedBox(width: 6),
              AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: Icon(PhosphorIconsBold.caretDown, size: 14, color: gc.textTertiary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _groupBlock(BuildContext context, GymColors gc, String name) {
    final list = fit.routinesInGroup(name);
    final open = !fit.collapsedGroups.contains(name);
    return SoftCard(
      color: Colors.transparent,
      radius: 26,
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _groupHeader(context, gc, name, list.length, open),
          AnimatedSize(
            duration: const Duration(milliseconds: 340),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: open
                ? Padding(padding: const EdgeInsets.only(top: 2), child: _folders(context, list))
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _groupHeader(BuildContext context, GymColors gc, String name, int count, bool open) {
    return Row(
      children: [
        Expanded(
          child: Semantics(
            button: true,
            expanded: open,
            label: name,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.toggleGroupCollapsed(name),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4, 14, 0, 14),
                child: Row(
                  children: [
                    Icon(PhosphorIconsRegular.folderSimple, size: 15, color: gc.brass),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text, letterSpacing: 1)),
                    ),
                    const SizedBox(width: 8),
                    Text('$count', style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
                    const SizedBox(width: 6),
                    AnimatedRotation(
                      turns: open ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(PhosphorIconsBold.caretDown, size: 13, color: gc.textTertiary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Semantics(
          button: true,
          label: t.moreOptions,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _groupMenu(context, name, count),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 14, 6, 14),
              child: Icon(PhosphorIconsBold.dotsThree, size: 18, color: gc.textTertiary),
            ),
          ),
        ),
      ],
    );
  }

  void _groupMenu(BuildContext context, String name, int count) {
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(
          children: [
            SheetTitle(name, subtitle: t.routineCount(count)),
            const SizedBox(height: 14),
            OptionGroup([
              if (fit.routineGroups.indexOf(name) > 0)
                OptionItem(t.groupMoveUp, icon: PhosphorIconsRegular.arrowUp, onTap: () {
                  Navigator.pop(sheet);
                  fit.moveGroup(name, -1);
                }),
              if (fit.routineGroups.indexOf(name) < fit.routineGroups.length - 1)
                OptionItem(t.groupMoveDown, icon: PhosphorIconsRegular.arrowDown, onTap: () {
                  Navigator.pop(sheet);
                  fit.moveGroup(name, 1);
                }),
              if (count > 1)
                OptionItem(t.routinesOrder, icon: PhosphorIconsRegular.arrowsDownUp, onTap: () {
                  Navigator.pop(sheet);
                  showRoutineOrderSheet(context, name);
                }),
              OptionItem(t.groupRename, icon: PhosphorIconsRegular.pencilSimple, onTap: () async {
                Navigator.pop(sheet);
                final next = await askText(context, title: t.groupRename, initial: name, hint: t.groupNameHint);
                if (next != null && next != name) fit.renameGroup(name, next);
              }),
              OptionItem(t.groupUngroup, icon: PhosphorIconsRegular.folderSimpleMinus, onTap: () {
                Navigator.pop(sheet);
                fit.renameGroup(name, '');
              }),
              OptionItem(t.groupDeleteAll, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
                Navigator.pop(sheet);
                final ok = await askConfirm(
                  context,
                  title: t.groupDeleteTitle(name),
                  body: t.groupDeleteBody(t.routineCount(count)),
                  confirmLabel: t.delete,
                  danger: true,
                );
                if (ok) fit.deleteGroup(name);
              }),
            ]),
          ],
      ),
    );
  }

  Widget _folders(BuildContext context, List<Routine> list) {
    return LayoutBuilder(builder: (context, box) {
      final n = (box.maxWidth / 250).floor().clamp(2, 4);
      return Column(children: [
        for (var i = 0; i < list.length; i += n)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (var k = 0; k < n; k++) ...[
                if (k > 0) const SizedBox(width: 12),
                Expanded(
                  child: i + k < list.length
                      ? RoutineFolder(routine: list[i + k], showGroup: false, onMenu: () => showRoutineMenu(context, list[i + k]))
                      : const SizedBox.shrink(),
                ),
              ],
            ]),
          ),
      ]);
    });
  }

  void _pickRoutine(BuildContext context, int weekday, DateTime day) {
    final gc = context.gc;
    final routines = [
      for (final group in fit.routineGroups) ...fit.routinesInGroup(group),
      ...fit.routinesInGroup(''),
    ];
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) => Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.72),
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(titleCase(t.setDay(t.weekday(weekday).toUpperCase()))),
            if (fit.multiPlan) ...[
              const SizedBox(height: 4),
              Text(t.multiPlanHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ],
            if (fit.movedOn(day)) ...[
              const SizedBox(height: 14),
              OptionGroup([
                OptionItem(
                  t.backToPlan,
                  icon: PhosphorIconsRegular.arrowCounterClockwise,
                  detail: fit.routinesOn(day).map(fit.routineTitle).join(' + '),
                  onTap: () {
                    fit.undoMoves(day);
                    Navigator.pop(sheet);
                  },
                ),
              ]),
            ],
            const SizedBox(height: 14),
            Flexible(
              child: OptionGroup(
                scroll: true,
                [
                  OptionItem(
                    t.restDayShort,
                    icon: PhosphorIconsRegular.moonStars,
                    selected: fit.planIdsOn(weekday).isEmpty,
                    onTap: () {
                      fit.assignRoutineToDay(weekday, null);
                      Navigator.pop(sheet);
                    },
                  ),
                  for (final r in routines)
                    OptionItem(
                      fit.routineTitle(r),
                      detail: r.group.isEmpty ? null : r.group,
                      selected: fit.plannedOn(weekday, r.id),
                      onTap: () {
                        if (fit.multiPlan) return fit.togglePlanDay(weekday, r.id);
                        fit.assignRoutineToDay(weekday, r.id);
                        Navigator.pop(sheet);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

void showTodayPlanMenu(BuildContext context, Routine r) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheet) => Container(
      padding: sheetPad(sheet),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(fit.routineTitle(r), subtitle: t.exerciseCount(r.exerciseIds.length)),
          const SizedBox(height: 14),
          OptionGroup([
            if (fit.rotating)
              OptionItem(t.rotationSkip, icon: PhosphorIconsRegular.skipForward, onTap: () {
                Navigator.pop(sheet);
                fit.skipRotation();
              })
            else
              OptionItem(t.moveToDay, icon: PhosphorIconsRegular.calendarDots, detail: t.moveToDayHint, onTap: () {
                Navigator.pop(sheet);
                showMoveDaySheet(context, r);
              }),
            OptionItem(t.editEntry, icon: PhosphorIconsRegular.pencilSimple, onTap: () {
              Navigator.pop(sheet);
              fit.openRoutine(r.id);
            }),
            OptionItem(fit.rotating ? t.planRotation : sentenceCase(t.weeklyPlan),
                icon: PhosphorIconsRegular.listChecks, onTap: () {
              Navigator.pop(sheet);
              fit.goRoutines();
            }),
          ]),
        ],
      ),
    ),
  );
}

void showMoveDaySheet(BuildContext context, Routine r) {
  final gc = context.gc;
  final today = todayDate();
  final days = [for (var i = 1; i <= 7; i++) shiftDays(today, i)];
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.8),
      padding: sheetPad(sheet),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(t.moveToDay, subtitle: fit.routineTitle(r)),
          const SizedBox(height: 4),
          Text(t.moveToDayHint,
              textAlign: TextAlign.center, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
          const SizedBox(height: 14),
          Flexible(
            child: OptionGroup(
              scroll: true,
              [
                for (final (i, d) in days.indexed)
                  OptionItem(
                    i == 0 ? t.tomorrow : '${titleCase(t.weekday(d.weekday))} ${d.day}',
                    icon: PhosphorIconsRegular.calendarBlank,
                    detail: () {
                      final there = fit.routinesOn(d);
                      return there.isEmpty ? t.restDayShort : there.map(fit.routineTitle).join(' + ');
                    }(),
                    onTap: () {
                      Navigator.pop(sheet);
                      final undo = fit.moveRoutineDay(r.id, today, d);
                      if (undo == null) return;
                      HapticFeedback.lightImpact();
                      showNotchToast(context, t.movedToast,
                          subtitle: '${fit.routineTitle(r)} → ${i == 0 ? t.tomorrow : titleCase(t.weekday(d.weekday))}',
                          icon: PhosphorIconsFill.calendarCheck,
                          accent: context.gc.brass,
                          action: t.undo,
                          onTap: undo);
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

void showRoutineMenu(BuildContext context, Routine r) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(
        children: [
          SheetTitle(fit.routineTitle(r), subtitle: t.exerciseCount(r.exerciseIds.length)),
          const SizedBox(height: 14),
          OptionGroup([
            OptionItem(t.editEntry, icon: PhosphorIconsRegular.pencilSimple, onTap: () {
              Navigator.pop(sheet);
              fit.openRoutine(r.id);
            }),
            if (r.exerciseIds.isNotEmpty)
              OptionItem(titleCase(t.startWorkout), icon: PhosphorIconsRegular.play, onTap: () {
                Navigator.pop(sheet);
                fit.startRoutine(r);
              }),
            OptionItem(t.shareRoutine, icon: PhosphorIconsRegular.shareNetwork, onTap: () {
              Navigator.pop(sheet);
              sharePlan([r]);
            }),
            if (r.exerciseIds.isNotEmpty)
              OptionItem(t.pdfExport, icon: PhosphorIconsRegular.filePdf, onTap: () {
                Navigator.pop(sheet);
                showPdfPreview(context, () => draftPlanPdf([r]));
              }),
            OptionItem(t.duplicateRoutine, icon: PhosphorIconsRegular.copy, onTap: () {
              Navigator.pop(sheet);
              fit.duplicateRoutine(r.id);
            }),
            if (!r.archived && fit.routinesInGroup(r.group).length > 1)
              OptionItem(t.routinesOrder, icon: PhosphorIconsRegular.arrowsDownUp, onTap: () {
                Navigator.pop(sheet);
                showRoutineOrderSheet(context, r.group);
              }),
            OptionItem(r.archived ? t.restoreExercise : t.archiveRoutine,
                icon: r.archived ? PhosphorIconsRegular.arrowUUpLeft : PhosphorIconsRegular.archive, onTap: () {
              Navigator.pop(sheet);
              final undo = fit.archiveRoutine(r.id, !r.archived);
              if (undo == null) return;
              showNotchToast(
                context,
                t.routineArchived,
                icon: PhosphorIconsFill.archive,
                accent: gc.brass,
                action: t.undo,
                onTap: undo,
                duration: const Duration(milliseconds: 3600),
              );
            }),
            OptionItem(t.delete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
              Navigator.pop(sheet);
              final ok = await askConfirm(
                context,
                title: t.deleteRoutine,
                body: fit.routineTitle(r),
                confirmLabel: t.delete,
                danger: true,
              );
              if (ok) fit.deleteRoutine(r.id);
            }),
          ]),
        ],
    ),
  );
}

void showRoutineOrderSheet(BuildContext context, String group) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AnimatedBuilder(
      animation: fit,
      builder: (sheet, _) {
        final list = fit.routinesInGroup(group);
        return AppSheet(children: [
          SheetTitle(t.routinesOrder, subtitle: t.routinesOrderHint),
          const SizedBox(height: 16),
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            proxyDecorator: (child, _, _) => Material(color: Colors.transparent, child: child),
            onReorder: (from, to) {
              HapticFeedback.selectionClick();
              fit.reorderRoutines(group, from, to > from ? to - 1 : to);
            },
            children: [
              for (final (i, r) in list.indexed)
                Container(
                  key: ValueKey(r.id),
                  margin: const EdgeInsets.only(bottom: 8),
                  constraints: const BoxConstraints(minHeight: 52),
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 4, 8),
                  decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                  child: Row(children: [
                    Expanded(
                      child: Text(fit.routineTitle(r),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                    ),
                    ReorderableDragStartListener(
                      index: i,
                      child: SizedBox(
                        width: 48,
                        height: 44,
                        child: Icon(PhosphorIconsRegular.dotsSixVertical, size: 18, color: gc.textTertiary),
                      ),
                    ),
                  ]),
                ),
            ],
          ),
        ]);
      },
    ),
  );
}
