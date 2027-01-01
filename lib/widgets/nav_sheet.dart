import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/progress_screen.dart' show showBodyweightSheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

const List<String> _moreOrder = [
  'history',
  'routines',
  'weight',
  'nutrition',
  'tools',
  'passes',
  'measures',
  'notes',
  'recovery',
  'routes',
  'awards',
  'moments',
  'home',
  'progress',
  'exercises',
  'settings',
  'preferences',
];

(IconData, IconData, String) navDestinationMeta(String id) => switch (id) {
  'home' => (PhosphorIconsRegular.house, PhosphorIconsFill.house, sentenceCase(t.home)),
  'progress' => (PhosphorIconsRegular.chartLineUp, PhosphorIconsFill.chartLineUp, titleCase(t.progress)),
  'exercises' => (PhosphorIconsRegular.barbell, PhosphorIconsFill.barbell, titleCase(t.exercises)),
  'history' => (
    PhosphorIconsRegular.clockCounterClockwise,
    PhosphorIconsFill.clockCounterClockwise,
    titleCase(t.historyTitle),
  ),
  'routines' => (PhosphorIconsRegular.listChecks, PhosphorIconsFill.listChecks, titleCase(t.routines)),
  'weight' => (PhosphorIconsRegular.scales, PhosphorIconsFill.scales, sentenceCase(t.weightLabel)),
  'nutrition' => (PhosphorIconsRegular.forkKnife, PhosphorIconsFill.forkKnife, sentenceCase(t.nutrition)),
  'tools' => (PhosphorIconsRegular.calculator, PhosphorIconsFill.calculator, titleCase(t.tools)),
  'passes' => (PhosphorIconsRegular.qrCode, PhosphorIconsFill.qrCode, t.gymPass),
  'measures' => (PhosphorIconsRegular.ruler, PhosphorIconsFill.ruler, sentenceCase(t.measures)),
  'notes' => (PhosphorIconsRegular.notebook, PhosphorIconsFill.notebook, titleCase(t.journal)),
  'recovery' => (
    PhosphorIconsRegular.thermometerSimple,
    PhosphorIconsFill.thermometerSimple,
    sentenceCase(t.recoveryTitle),
  ),
  'routes' => (PhosphorIconsRegular.mapTrifold, PhosphorIconsFill.mapTrifold, sentenceCase(t.routesBeta)),
  'awards' => (PhosphorIconsRegular.medal, PhosphorIconsFill.medal, titleCase(t.awardsTitle)),
  'moments' => (PhosphorIconsRegular.images, PhosphorIconsFill.images, t.snapshots),
  'settings' => (PhosphorIconsRegular.userCircle, PhosphorIconsFill.userCircle, sentenceCase(t.profile)),
  _ => (PhosphorIconsRegular.gearSix, PhosphorIconsFill.gearSix, sentenceCase(t.settings)),
};

void _openFromMore(BuildContext context, String id) {
  switch (id) {
    case 'home':
      fit.goHome();
    case 'progress':
      fit.goProgress();
    case 'exercises':
      fit.goExercises();
    case 'settings':
      fit.goSettings();
    case 'preferences':
      fit.goPreferences();
    case 'history':
      fit.goHistory();
    case 'routines':
      fit.goRoutines();
    case 'nutrition':
      fit.goNutrition();
    case 'tools':
      fit.goTools();
    case 'passes':
      fit.goGymPasses();
    case 'measures':
      fit.goMeasures();
    case 'notes':
      fit.goNotes(all: true);
    case 'recovery':
      fit.goRecovery();
    case 'routes':
      fit.goRoutes();
    case 'awards':
      fit.goAwards();
    case 'moments':
      fit.goMoments();
    case 'weight':
      if (context.mounted) showBodyweightSheet(context);
  }
}

Future<bool> showMoreNavSheet(BuildContext context) async {
  final gc = context.gc;
  final pinned = fit.navShortcutsShown;
  final items = [
    for (final id in _moreOrder)
      if (id == 'weight' || id == 'preferences' || (!pinned.contains(id) && fit.navDestinationEnabled(id)))
        id,
  ];
  final picked = await showAppSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 36),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Padding(padding: const EdgeInsets.symmetric(horizontal: 44), child: SheetTitle(t.navMore)),
              PositionedDirectional(
                end: 0,
                child: RoundAction(
                  size: 36,
                  label: t.navEditTitle,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    Navigator.of(sheet).pop(true);
                    if (context.mounted) showNavCustomizeSheet(context);
                  },
                  child: Icon(PhosphorIconsRegular.pencilSimple, size: 16, color: gc.text),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < items.length; i += 3) ...[
          if (i > 0) const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var j = 0; j < 3; j++) ...[
                  if (j > 0) const SizedBox(width: 8),
                  Expanded(
                    child: i + j < items.length
                        ? _MoreTile(
                            id: items[i + j],
                            selected: items[i + j] == 'preferences'
                                ? fit.route.startsWith('preferences')
                                : fit.route == items[i + j],
                            onTap: () {
                              final id = items[i + j];
                              HapticFeedback.selectionClick();
                              Navigator.of(sheet).pop(true);
                              _openFromMore(context, id);
                            },
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    ),
  );
  return picked ?? false;
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({required this.id, required this.selected, required this.onTap});

  final String id;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final (icon, iconFill, label) = navDestinationMeta(id);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.96,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? gc.text.withValues(alpha: 0.12) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(16),
            border: selected ? Border.all(color: gc.border) : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(selected ? iconFill : icon, size: 22, color: selected ? gc.text : gc.textSecondary),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(
                    12,
                    weight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? gc.text : gc.textSecondary,
                    height: 1.15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showNavCustomizeSheet(BuildContext context) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) {
        final order = fit.navShortcutsShown;
        return AppSheet(
          children: [
            SheetTitle(t.navEditTitle, subtitle: t.navEditHint),
            const SizedBox(height: 16),
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              proxyDecorator: (child, _, _) => Material(color: Colors.transparent, child: child),
              onReorder: (from, to) {
                HapticFeedback.selectionClick();
                final next = [...order];
                next.insert(to > from ? to - 1 : to, next.removeAt(from));
                fit.setNavShortcuts(next);
                setSheet(() {});
              },
              children: [
                for (final (i, id) in order.indexed)
                  _NavSlotRow(
                    key: ValueKey(id),
                    index: i,
                    id: id,
                    onTap: () async {
                      final picked = await _pickNavSlot(sheet, id);
                      if (picked == null) return;
                      fit.setNavShortcutAt(i, picked);
                      setSheet(() {});
                    },
                  ),
              ],
            ),
            if (fit.navShortcutsCustom) ...[
              const SizedBox(height: 6),
              Pressable(
                scale: 0.97,
                onTap: () {
                  HapticFeedback.selectionClick();
                  fit.resetNavShortcuts();
                  setSheet(() {});
                },
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(PhosphorIconsRegular.arrowCounterClockwise, size: 16, color: gc.textSecondary),
                      const SizedBox(width: 8),
                      Text(
                        t.alarmReset,
                        style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      },
    ),
  );
}

class _NavSlotRow extends StatelessWidget {
  const _NavSlotRow({super.key, required this.index, required this.id, required this.onTap});

  final int index;
  final String id;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final (icon, _, label) = navDestinationMeta(id);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      constraints: const BoxConstraints(minHeight: 54),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 4, 6),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Expanded(
            child: Pressable(
              scale: 0.98,
              onTap: onTap,
              child: Row(
                children: [
                  Icon(icon, size: 19, color: gc.text),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text),
                    ),
                  ),
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          ReorderableDragStartListener(
            index: index,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(PhosphorIconsRegular.dotsSixVertical, size: 19, color: gc.textTertiary),
            ),
          ),
        ],
      ),
    );
  }
}

Future<String?> _pickNavSlot(BuildContext context, String current) {
  final gc = context.gc;
  final options = fit.availableNavDestinations;
  return showAppSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(
      children: [
        SheetTitle(t.navPickSlot),
        const SizedBox(height: 16),
        for (final (i, id) in options.indexed) ...[
          if (i > 0) const SizedBox(height: 6),
          Builder(
            builder: (_) {
              final (icon, iconFill, label) = navDestinationMeta(id);
              final selected = id == current;
              final pinned = fit.navShortcutsShown.contains(id);
              return Pressable(
                scale: 0.98,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.of(sheet).pop(id);
                },
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? gc.text.withValues(alpha: 0.12) : gc.bgRaised2,
                    borderRadius: BorderRadius.circular(14),
                    border: selected ? Border.all(color: gc.border) : null,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selected ? iconFill : icon,
                        size: 19,
                        color: selected ? gc.text : gc.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(
                            14,
                            weight: selected ? FontWeight.w800 : FontWeight.w600,
                            color: selected ? gc.text : gc.textSecondary,
                          ),
                        ),
                      ),
                      if (selected)
                        Icon(PhosphorIconsBold.check, size: 16, color: gc.text)
                      else if (pinned)
                        Icon(PhosphorIconsRegular.arrowsLeftRight, size: 15, color: gc.textTertiary),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ],
    ),
  );
}
