import 'dart:async';

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb, listEquals;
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

typedef _NavDrag = ({int? slot, String? moreId});

bool get _touchDrag =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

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

Future<bool> showMoreNavSheet(BuildContext context, {bool startEditing = false}) async {
  final picked = await showAppSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _MoreNavSheet(parentContext: context, startEditing: startEditing),
  );
  return picked ?? false;
}

class _MoreNavSheet extends StatefulWidget {
  const _MoreNavSheet({required this.parentContext, required this.startEditing});

  final BuildContext parentContext;
  final bool startEditing;

  @override
  State<_MoreNavSheet> createState() => _MoreNavSheetState();
}

class _MoreNavSheetState extends State<_MoreNavSheet> {
  static const _hideGuard = Duration(milliseconds: 250);

  late bool _editing = widget.startEditing;
  late List<String> _shortcuts = List.of(fit.navShortcutsShown);
  late List<String> _moreOrder = List.of(fit.navMoreOrder);
  late List<String> _hidden = List.of(fit.navMoreHidden);
  int? _selectedSlot;

  late List<String> _snapShortcuts = List.of(_shortcuts);
  late List<String> _snapMoreOrder = List.of(_moreOrder);
  late List<String> _snapHidden = List.of(_hidden);

  String? _flashHint;
  bool _startPulse = false;
  bool _morePulse = false;
  Timer? _flashTimer;
  Timer? _pulseTimer;
  Timer? _armHideTimer;
  bool _hideArmed = true;

  @override
  void initState() {
    super.initState();
    if (_editing) _armHide();
  }

  @override
  void dispose() {
    _flashTimer?.cancel();
    _pulseTimer?.cancel();
    _armHideTimer?.cancel();
    super.dispose();
  }

  void _armHide() {
    _armHideTimer?.cancel();
    _hideArmed = false;
    _armHideTimer = Timer(_hideGuard, () {
      if (mounted) _hideArmed = true;
    });
  }

  void _clearFeedback() {
    _flashTimer?.cancel();
    _pulseTimer?.cancel();
    _flashHint = null;
    _startPulse = false;
    _morePulse = false;
  }

  void _flash(String message, {bool start = false, bool more = false}) {
    _flashTimer?.cancel();
    _pulseTimer?.cancel();
    HapticFeedback.lightImpact();
    setState(() {
      _flashHint = message;
      _startPulse = start;
      _morePulse = more;
    });
    if (start || more) {
      _pulseTimer = Timer(const Duration(milliseconds: 160), () {
        if (!mounted) return;
        setState(() {
          _startPulse = false;
          _morePulse = false;
        });
      });
    }
    _flashTimer = Timer(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      setState(() => _flashHint = null);
    });
  }

  bool get _draftCustom =>
      !listEquals(_shortcuts, kDefaultNavShortcuts) ||
      !listEquals(_moreOrder, kDefaultNavMoreOrder) ||
      _hidden.isNotEmpty;

  List<String> get _visibleMore {
    final out = <String>[];
    for (final id in [..._moreOrder, ...kDefaultNavMoreOrder]) {
      if (out.contains(id) || !fit.navMoreItemEnabled(id)) continue;
      if (_shortcuts.contains(id) && !kNavActionIds.contains(id)) continue;
      if (_hidden.contains(id) && !kNavLockedIds.contains(id)) continue;
      out.add(id);
    }
    return out;
  }

  List<String> get _visibleHidden {
    final out = <String>[];
    for (final id in _hidden) {
      if (out.contains(id) || kNavLockedIds.contains(id)) continue;
      if (!fit.navMoreItemEnabled(id) || _shortcuts.contains(id)) continue;
      out.add(id);
    }
    return out;
  }

  void _beginEdit() {
    HapticFeedback.selectionClick();
    _armHide();
    setState(() {
      _clearFeedback();
      _shortcuts = List.of(fit.navShortcutsShown);
      _moreOrder = List.of(fit.navMoreOrder);
      _hidden = List.of(fit.navMoreHidden);
      _snapShortcuts = List.of(_shortcuts);
      _snapMoreOrder = List.of(_moreOrder);
      _snapHidden = List.of(_hidden);
      _selectedSlot = null;
      _editing = true;
    });
  }

  void _cancelEdit() {
    HapticFeedback.selectionClick();
    _armHideTimer?.cancel();
    if (widget.startEditing) {
      Navigator.of(context).pop(false);
      return;
    }
    setState(() {
      _clearFeedback();
      _shortcuts = List.of(_snapShortcuts);
      _moreOrder = List.of(_snapMoreOrder);
      _hidden = List.of(_snapHidden);
      _selectedSlot = null;
      _editing = false;
    });
  }

  void _commitEdit() {
    HapticFeedback.selectionClick();
    _armHideTimer?.cancel();
    fit.setNavLayout(shortcuts: _shortcuts, moreOrder: _moreOrder, moreHidden: _hidden);
    if (widget.startEditing) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _clearFeedback();
      _selectedSlot = null;
      _editing = false;
    });
  }

  void _resetDraft() {
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      _shortcuts = List.of(kDefaultNavShortcuts);
      _moreOrder = List.of(kDefaultNavMoreOrder);
      _hidden = [];
      _selectedSlot = null;
    });
  }

  void _reorderSlots(int from, int to) {
    if (from == to) return;
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      final a = _shortcuts[from];
      _shortcuts[from] = _shortcuts[to];
      _shortcuts[to] = a;
      _selectedSlot = null;
    });
  }

  void _swapSlotWithMore(int slot, String id) {
    if (kNavActionIds.contains(id) || !fit.navDestinationEnabled(id)) {
      _flash(t.navMoreOnlyHint);
      return;
    }
    if (_shortcuts[slot] == id) {
      setState(() => _selectedSlot = null);
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      final displaced = _shortcuts[slot];
      final orderIdx = _moreOrder.indexOf(id);
      if (orderIdx >= 0) {
        _moreOrder.remove(displaced);
        final insertAt = _moreOrder.indexOf(id);
        _moreOrder[insertAt >= 0 ? insertAt : orderIdx] = displaced;
      }
      _shortcuts[slot] = id;
      _hidden.remove(id);
      _hidden.remove(displaced);
      _selectedSlot = null;
    });
  }

  void _reorderMore(String fromId, String toId) {
    if (fromId == toId) return;
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      final fromIdx = _moreOrder.indexOf(fromId);
      final toIdx = _moreOrder.indexOf(toId);
      if (fromIdx < 0 || toIdx < 0) return;
      final moved = _moreOrder.removeAt(fromIdx);
      _moreOrder.insert(toIdx, moved);
      _selectedSlot = null;
    });
  }

  void _hideItem(String id) {
    if (!_hideArmed || kNavLockedIds.contains(id) || _hidden.contains(id)) return;
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      _hidden.add(id);
      _selectedSlot = null;
    });
  }

  void _unhideItem(String id) {
    HapticFeedback.selectionClick();
    setState(() {
      _clearFeedback();
      _hidden.remove(id);
    });
  }

  bool _canAcceptSlotDrop(int index, _NavDrag? drag) {
    if (drag == null) return false;
    if (drag.slot != null) return drag.slot != index;
    final id = drag.moreId;
    return id != null && !kNavActionIds.contains(id) && fit.navDestinationEnabled(id);
  }

  bool _canAcceptMoreDrop(String id, _NavDrag? drag) {
    if (drag == null) return false;
    if (drag.moreId != null) return drag.moreId != id;
    if (drag.slot != null) return !kNavActionIds.contains(id) && fit.navDestinationEnabled(id);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final items = _editing ? _visibleMore : fit.navMoreShown;
    final hidden = _editing ? _visibleHidden : const <String>[];
    final hint = _flashHint ?? (_selectedSlot != null ? t.navTapToSwap : t.navEditHint);
    final flashing = _flashHint != null;

    return AppSheet(
      scroll: false,
      bottom: 20,
      children: [
        _editing ? _editHeader(gc) : _viewHeader(gc),
        if (_editing) ...[
          const SizedBox(height: 6),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 160),
            style: AppTheme.f(
              12,
              weight: flashing ? FontWeight.w700 : FontWeight.w500,
              color: flashing ? gc.text : gc.textTertiary,
              height: 1.25,
            ),
            child: Text(
              hint,
              key: const ValueKey('nav-edit-hint'),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 10),
          _barTray(gc),
          const SizedBox(height: 10),
        ] else
          const SizedBox(height: 12),
        Flexible(
          child: SheetScroll(
            fade: 24,
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_editing)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                    child: Text(
                      t.navMoreSection.toUpperCase(),
                      style: AppTheme.f(
                        10.5,
                        weight: FontWeight.w700,
                        color: gc.textTertiary,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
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
                                ? (_editing
                                      ? _editTile(gc, items[i + j])
                                      : _MoreTile(
                                          id: items[i + j],
                                          selected: items[i + j] == 'preferences'
                                              ? fit.route.startsWith('preferences')
                                              : fit.route == items[i + j],
                                          onTap: () {
                                            final id = items[i + j];
                                            HapticFeedback.selectionClick();
                                            Navigator.of(context).pop(true);
                                            _openFromMore(widget.parentContext, id);
                                          },
                                        ))
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (_editing && hidden.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                    child: Text(
                      t.navHiddenSection.toUpperCase(),
                      style: AppTheme.f(
                        10.5,
                        weight: FontWeight.w700,
                        color: gc.textTertiary,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
                  Wrap(spacing: 8, runSpacing: 8, children: [for (final id in hidden) _hiddenChip(gc, id)]),
                ],
                if (_editing && _draftCustom) ...[
                  const SizedBox(height: 12),
                  Pressable(
                    scale: 0.97,
                    onTap: _resetDraft,
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 44),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(PhosphorIconsRegular.arrowCounterClockwise, size: 16, color: gc.textSecondary),
                          const SizedBox(width: 8),
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                t.alarmReset,
                                maxLines: 1,
                                style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.textSecondary),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _viewHeader(GymColors gc) {
    return ConstrainedBox(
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
              onTap: _beginEdit,
              child: Icon(PhosphorIconsRegular.pencilSimple, size: 16, color: gc.text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _editHeader(GymColors gc) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 36),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 68),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                t.navEditTitle,
                maxLines: 1,
                style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text, height: 1.2),
              ),
            ),
          ),
          PositionedDirectional(
            start: 0,
            child: RoundAction(
              size: 36,
              label: t.cancel,
              onTap: _cancelEdit,
              child: Icon(PhosphorIconsRegular.arrowLeft, size: 17, color: gc.text),
            ),
          ),
          PositionedDirectional(
            end: 0,
            child: Semantics(
              button: true,
              label: t.navDone,
              excludeSemantics: true,
              child: Pressable(
                scale: 0.94,
                onTap: _commitEdit,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 36),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(color: gc.ember, borderRadius: BorderRadius.circular(100)),
                  child: Text(
                    t.navDone,
                    style: AppTheme.f(13, weight: FontWeight.w800, color: gc.onEmber),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _barTray(GymColors gc) {
    return Container(
      key: const ValueKey('nav-bar-tray'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: gc.bg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: gc.border),
      ),
      child: Row(
        children: [
          Expanded(child: _editableSlot(gc, 0)),
          const SizedBox(width: 4),
          Expanded(child: _editableSlot(gc, 1)),
          const SizedBox(width: 4),
          _fixedStartSlot(gc),
          const SizedBox(width: 4),
          Expanded(child: _editableSlot(gc, 2)),
          const SizedBox(width: 4),
          Expanded(child: _fixedMoreSlot(gc)),
        ],
      ),
    );
  }

  Widget _editableSlot(GymColors gc, int index) {
    final id = _shortcuts[index];
    final (icon, iconFill, label) = navDestinationMeta(id);
    final selected = _selectedSlot == index;
    Widget buildSlot({bool over = false, bool ghost = false}) {
      return Opacity(
        opacity: ghost ? 0.35 : 1,
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
          decoration: BoxDecoration(
            color: selected || over ? gc.ember.withValues(alpha: 0.16) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected || over ? gc.ember : Colors.transparent,
              width: selected || over ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(selected ? iconFill : icon, size: 18, color: selected ? gc.text : gc.textSecondary),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: AppTheme.f(
                    10.5,
                    weight: selected ? FontWeight.w800 : FontWeight.w600,
                    color: selected ? gc.text : gc.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return DragTarget<_NavDrag>(
      onWillAcceptWithDetails: (d) => _canAcceptSlotDrop(index, d.data),
      onAcceptWithDetails: (d) {
        final data = d.data;
        if (data.slot != null) {
          _reorderSlots(data.slot!, index);
        } else if (data.moreId != null) {
          _swapSlotWithMore(index, data.moreId!);
        }
      },
      builder: (context, candidates, _) {
        final over = candidates.isNotEmpty;
        return Draggable<_NavDrag>(
          data: (slot: index, moreId: null),
          dragAnchorStrategy: pointerDragAnchorStrategy,
          onDragStarted: () => setState(() {
            _clearFeedback();
            _selectedSlot = null;
          }),
          feedback: Material(
            color: Colors.transparent,
            child: SizedBox(width: 72, child: buildSlot()),
          ),
          childWhenDragging: buildSlot(ghost: true),
          child: Semantics(
            key: ValueKey('nav-slot-$index'),
            button: true,
            selected: selected,
            label: label,
            child: Pressable(
              scale: 0.94,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _clearFeedback();
                  _selectedSlot = selected ? null : index;
                });
              },
              child: buildSlot(over: over),
            ),
          ),
        );
      },
    );
  }

  Widget _fixedStartSlot(GymColors gc) {
    return Semantics(
      key: const ValueKey('nav-fixed-start'),
      button: true,
      label: sentenceCase(t.startWorkout),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _flash(t.navFixedHint, start: true),
        child: AnimatedScale(
          scale: _startPulse ? 0.88 : 1,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: gc.accent.withValues(alpha: _startPulse ? 0.42 : 0.25),
              shape: BoxShape.circle,
              border: Border.all(
                color: gc.accent.withValues(alpha: _startPulse ? 0.9 : 0.45),
                width: _startPulse ? 1.5 : 1,
              ),
            ),
            child: Icon(PhosphorIconsFill.play, size: 14, color: gc.accent),
          ),
        ),
      ),
    );
  }

  Widget _fixedMoreSlot(GymColors gc) {
    return Semantics(
      key: const ValueKey('nav-fixed-more'),
      button: true,
      label: t.navMore,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _flash(t.navFixedHint, more: true),
        child: AnimatedScale(
          scale: _morePulse ? 0.9 : 1,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
            decoration: BoxDecoration(
              color: _morePulse ? gc.bgRaised2 : Colors.transparent,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: _morePulse ? gc.border : Colors.transparent, width: 1),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIconsRegular.squaresFour,
                  size: 18,
                  color: _morePulse ? gc.text : gc.textTertiary,
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    t.navMore,
                    maxLines: 1,
                    style: AppTheme.f(
                      10,
                      weight: FontWeight.w600,
                      color: _morePulse ? gc.text : gc.textTertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tileDraggable({
    required _NavDrag data,
    required Widget feedback,
    required Widget childWhenDragging,
    required Widget child,
  }) {
    void onStarted() => setState(() {
      _clearFeedback();
      _selectedSlot = null;
    });
    if (_touchDrag) {
      return LongPressDraggable<_NavDrag>(
        data: data,
        delay: const Duration(milliseconds: 200),
        dragAnchorStrategy: pointerDragAnchorStrategy,
        onDragStarted: onStarted,
        feedback: feedback,
        childWhenDragging: childWhenDragging,
        child: child,
      );
    }
    return Draggable<_NavDrag>(
      data: data,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      onDragStarted: onStarted,
      feedback: feedback,
      childWhenDragging: childWhenDragging,
      child: child,
    );
  }

  Widget _editTile(GymColors gc, String id) {
    final (icon, _, label) = navDestinationMeta(id);
    final locked = kNavLockedIds.contains(id);
    final pinnable = !kNavActionIds.contains(id) && fit.navDestinationEnabled(id);
    final swapMode = _selectedSlot != null;
    final dimmed = swapMode && !pinnable;

    Widget buildBody({bool over = false, bool ghost = false}) {
      return Opacity(
        opacity: ghost ? 0.3 : (dimmed ? 0.35 : 1),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 64),
              padding: const EdgeInsets.fromLTRB(6, 12, 6, 8),
              decoration: BoxDecoration(
                color: over ? gc.text.withValues(alpha: 0.14) : gc.bgRaised2,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: over ? gc.ember : (swapMode && pinnable ? gc.border : Colors.transparent),
                  width: over ? 1.5 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 21, color: gc.textSecondary),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary, height: 1.15),
                    ),
                  ),
                ],
              ),
            ),
            if (locked)
              PositionedDirectional(
                top: 6,
                end: 6,
                child: Semantics(
                  label: t.navLockHint,
                  child: Icon(PhosphorIconsRegular.lockSimple, size: 11, color: gc.textTertiary),
                ),
              )
            else if (!swapMode)
              PositionedDirectional(
                top: 4,
                end: 4,
                child: Semantics(
                  key: ValueKey('nav-hide-$id'),
                  button: true,
                  label: label,
                  excludeSemantics: true,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _hideItem(id),
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: gc.bgRaised,
                        shape: BoxShape.circle,
                        border: Border.all(color: gc.border),
                      ),
                      child: Icon(PhosphorIconsBold.minus, size: 11, color: gc.textSecondary),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return DragTarget<_NavDrag>(
      onWillAcceptWithDetails: (d) => _canAcceptMoreDrop(id, d.data),
      onAcceptWithDetails: (d) {
        final data = d.data;
        if (data.moreId != null) {
          _reorderMore(data.moreId!, id);
        } else if (data.slot != null) {
          _swapSlotWithMore(data.slot!, id);
        }
      },
      builder: (context, candidates, _) {
        final over = candidates.isNotEmpty;
        return _tileDraggable(
          data: (slot: null, moreId: id),
          feedback: Material(
            color: Colors.transparent,
            child: SizedBox(width: 96, child: buildBody()),
          ),
          childWhenDragging: buildBody(ghost: true),
          child: Semantics(
            key: ValueKey('nav-tile-$id'),
            button: swapMode,
            label: label,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: swapMode
                  ? () {
                      if (pinnable) {
                        _swapSlotWithMore(_selectedSlot!, id);
                      } else {
                        _flash(t.navMoreOnlyHint);
                      }
                    }
                  : null,
              child: buildBody(over: over),
            ),
          ),
        );
      },
    );
  }

  Widget _hiddenChip(GymColors gc, String id) {
    final (icon, _, label) = navDestinationMeta(id);
    return Semantics(
      key: ValueKey('nav-unhide-$id'),
      button: true,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.94,
        onTap: () => _unhideItem(id),
        child: Container(
          constraints: const BoxConstraints(minHeight: 34),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: gc.textSecondary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary),
                ),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIconsBold.plus, size: 12, color: gc.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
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
      key: ValueKey('nav-view-$id'),
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.96,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? gc.text.withValues(alpha: 0.12) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(16),
            border: selected ? Border.all(color: gc.border) : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(selected ? iconFill : icon, size: 22, color: selected ? gc.text : gc.textSecondary),
              const SizedBox(height: 6),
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
