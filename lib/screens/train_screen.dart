import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/body_map.dart';
import '../widgets/exercise_media.dart';
import '../widgets/exercise_preview.dart';
import '../widgets/svg_icon.dart';
import '../widgets/glass.dart';
import '../widgets/ui_kit.dart';
import 'exercises_screen.dart' show showCreateExerciseSheet;

class TrainScreen extends StatefulWidget {
  const TrainScreen({super.key});

  @override
  State<TrainScreen> createState() => _TrainScreenState();
}

class _TrainScreenState extends State<TrainScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();
  final _bodyScroll = ScrollController(keepScrollOffset: false);
  final _pickScroll = ScrollController(keepScrollOffset: false);

  static const _btn = 40.0;
  static const _field = 48.0;
  static const _headTop = 12 + _btn + 14;
  static const _searchTop = _headTop + 46 + 14;
  static const _pinTop = 12.0;
  String _q = '';
  String? _gear;
  String? _muscle;

  void _clearSearch() {
    _searchCtrl.clear();
    setState(() => _q = '');
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
    _bodyScroll.dispose();
    _pickScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final review = fit.trainStep == 'review';
    final pad = MediaQuery.paddingOf(context);
    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            key: ValueKey(review),
            controller: review ? _pickScroll : _bodyScroll,
            padding: review
                ? EdgeInsets.fromLTRB(20, pad.top + _searchTop + _field + 12, 20, 112 + pad.bottom)
                : EdgeInsets.fromLTRB(20, pad.top + 12 + _btn + 18, 20, 12),
            child: review ? _review(context, gc) : _select(context, gc),
          ),
        ),
        Positioned.fill(child: review ? _pickHeader(context, gc, pad.top) : _bodyHeader(gc, pad.top)),
        if (review) ...[
          const Positioned(left: 0, right: 0, bottom: 0, child: EdgeBlur(top: false, height: 112, sigma: 11, shade: 0.35)),
          Positioned(left: 0, right: 0, bottom: 0, child: _startBar(context, gc)),
          PositionedDirectional(end: 20, bottom: 86 + pad.bottom, child: BackToTop(controller: _pickScroll)),
        ],
      ],
    );
  }

  double _offsetOf(ScrollController c) => c.hasClients ? c.offset.clamp(0.0, double.infinity) : 0;

  Widget _close(GymColors gc) => RoundAction(
        size: _btn,
        label: MaterialLocalizations.of(context).closeButtonTooltip,
        onTap: fit.closeTrain,
        child: SvgPathIcon(Ic.closeThin, size: 16, color: gc.text),
      );

  Widget _trainTitle(GymColors gc) =>
      Text(titleCase(t.train), style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text));

  Widget _bodyHeader(GymColors gc, double top) => Stack(children: [
        AnimatedBuilder(
          animation: _bodyScroll,
          child: EdgeBlur(height: top + 70, sigma: 14),
          builder: (context, blur) =>
              IgnorePointer(child: Opacity(opacity: (_offsetOf(_bodyScroll) / 40).clamp(0.0, 1.0), child: blur)),
        ),
        PositionedDirectional(start: 20, top: top + _pinTop, child: _close(gc)),
        Positioned(
          left: 70,
          right: 70,
          top: top + _pinTop,
          height: _btn,
          child: IgnorePointer(child: Center(child: _trainTitle(gc))),
        ),
      ]);

  Future<void> _openSearch() async {
    HapticFeedback.selectionClick();
    if (_offsetOf(_pickScroll) > 0) {
      await _pickScroll.animateTo(0, duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);
    }
    if (mounted) _searchFocus.requestFocus();
  }

  Widget _pickHeader(BuildContext context, GymColors gc, double top) {
    final picked = fit.sessionPicks.isNotEmpty;
    final blur = EdgeBlur(height: top + 70, sigma: 14);
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      return AnimatedBuilder(
        animation: _pickScroll,
        builder: (context, _) {
          final y = _offsetOf(_pickScroll);
          final p = Curves.easeInOut.transform((y / (_searchTop - _pinTop)).clamp(0.0, 1.0));
          final early = (y / 28).clamp(0.0, 1.0);
          final rowY = top + math.max(_pinTop, _searchTop - y);
          final size = _field + (_btn - _field) * p;
          final gap = 10 - 2 * p;
          final wide = w - 40 - 2 * (_field + 10);
          final field = wide + (_btn - wide) * p;
          final head = math.max(_pinTop, _headTop - y);
          return Stack(clipBehavior: Clip.none, children: [
            if (y > 0) IgnorePointer(child: Opacity(opacity: (y / 40).clamp(0.0, 1.0), child: blur)),
            if (early < 1)
              Positioned(
                left: 70,
                right: 70,
                top: top + _pinTop,
                height: _btn,
                child: IgnorePointer(child: Opacity(opacity: 1 - early, child: Center(child: _trainTitle(gc)))),
              ),
            if (early < 1)
              PositionedDirectional(
                start: 20,
                top: top + head,
                child: Opacity(
                  opacity: 1 - early,
                  child: Semantics(
                    button: true,
                    label: t.back,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: fit.trainBack,
                      child: SizedBox(
                        width: 34,
                        height: 44,
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: SvgPathIcon(Ic.chevronLeft, size: 20, color: gc.textSecondary),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (early < 1)
              PositionedDirectional(
                start: 54,
                top: top + head,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 1 - early,
                    child: Text(t.step2.toUpperCase(),
                        style: AppTheme.f(10.5,
                            weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
                  ),
                ),
              ),
            PositionedDirectional(
              start: 54 + 18 * early,
              end: 20 + (3 * _btn + 16 + 12) * p,
              top: top + head + 14 * (1 - p),
              height: 32 + 8 * p,
              child: IgnorePointer(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(titleCase(t.buildSession),
                      style: AppTheme.f(22 - 4 * p, weight: FontWeight.w800, color: gc.text)),
                ),
              ),
            ),
            PositionedDirectional(start: 20, top: top + _pinTop, child: _close(gc)),
            PositionedDirectional(
              end: 20 + 2 * (size + gap),
              top: rowY,
              width: field,
              height: size,
              child: _searchField(gc, p, wide),
            ),
            PositionedDirectional(
              end: 20 + size + gap,
              top: rowY,
              child: _roundTool(
                gc,
                size,
                label: t.resetPicks,
                icon: PhosphorIconsRegular.arrowCounterClockwise,
                bg: picked ? Color.alphaBlend(gc.emberSoft, gc.bgRaised) : gc.bgRaised,
                fg: picked ? gc.ember : gc.textTertiary,
                border: picked ? gc.ember.withValues(alpha: 0.3) : gc.border,
                onTap: () => setState(fit.toggleResetPicks),
              ),
            ),
            PositionedDirectional(
              end: 20,
              top: rowY,
              child: _roundTool(
                gc,
                size,
                label: t.newExercise,
                icon: PhosphorIconsRegular.plus,
                bg: Color.alphaBlend(gc.emberSoft, gc.bgRaised),
                fg: gc.ember,
                border: gc.border.withValues(alpha: gc.border.a * p),
                onTap: () => _create(context),
              ),
            ),
          ]);
        },
      );
    });
  }

  void _create(BuildContext context) => showCreateExerciseSheet(context, initialName: _q, onCreated: (id) {
        fit.togglePick(id);
        _clearSearch();
      });

  Widget _roundTool(GymColors gc, double size,
          {required String label,
          required IconData icon,
          required Color bg,
          required Color fg,
          required Color border,
          required VoidCallback onTap}) =>
      Semantics(
        button: true,
        label: label,
        child: Pressable(
          scale: 0.92,
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle, border: Border.all(color: border)),
            child: Icon(icon, size: 20 - 3 * (_field - size) / (_field - _btn), color: fg),
          ),
        ),
      );

  Widget _searchField(GymColors gc, double p, double wide) {
    final radius = BorderRadius.circular(_field / 2);
    return ClipRRect(
      borderRadius: radius,
      child: Container(
        color: gc.bgRaised,
        foregroundDecoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: gc.border.withValues(alpha: gc.border.a * p)),
        ),
        child: Stack(children: [
          IgnorePointer(
            ignoring: p > 0.5,
            child: Opacity(
              opacity: (1 - p / 0.6).clamp(0.0, 1.0),
              child: OverflowBox(
                alignment: AlignmentDirectional.centerStart,
                minWidth: wide,
                maxWidth: wide,
                child: SearchField(
                  controller: _searchCtrl,
                  focusNode: _searchFocus,
                  hint: t.searchAllExercises,
                  onChanged: (v) => setState(() => _q = v),
                ),
              ),
            ),
          ),
          if (p > 0.45)
            Positioned.fill(
              child: Semantics(
                button: true,
                label: t.searchAllExercises,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _openSearch,
                  child: Opacity(
                    opacity: ((p - 0.45) / 0.55).clamp(0.0, 1.0),
                    child: Center(child: SvgPathIcon(Ic.search, size: 16, color: gc.text)),
                  ),
                ),
              ),
            ),
        ]),
      ),
    );
  }

  Widget _startBar(BuildContext context, GymColors gc) {
    final n = fit.sessionPicks.length;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 14 + MediaQuery.of(context).padding.bottom),
      child: PrimaryButton(
        label: n == 0 ? t.pickAnExercise : t.startCount(n),
        bg: n == 0 ? gc.bgRaised2 : gc.ember,
        fg: n == 0 ? gc.textTertiary : gc.onEmber,
        onTap: fit.startSession,
      ),
    );
  }

  Widget _select(BuildContext context, GymColors gc) {
    final hasSel = fit.selectedMuscles.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.step1.toUpperCase(),
            style: AppTheme.f(10.5,
                weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
        const SizedBox(height: 4),
        Text(titleCase(t.chooseFocus), style: AppTheme.f(28, weight: FontWeight.w800, color: gc.text)),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(22),
          ),
          child: BodyMap(
            selected: fit.selectedMuscles.toSet(),
            onToggle: fit.toggleMuscle,
          ),
        ),
        const SizedBox(height: 6),
        Text(t.tapMuscles,
            textAlign: TextAlign.center, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
        const SizedBox(height: 14),
        Container(
          constraints: const BoxConstraints(minHeight: 38),
          alignment: AlignmentDirectional.centerStart,
          child: hasSel
              ? Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final id in fit.selectedMuscles) _chip(gc, id)],
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          label: t.continueBtn,
          bg: hasSel ? gc.ember : gc.bgRaised2,
          fg: hasSel ? gc.onEmber : gc.textTertiary,
          onTap: fit.trainContinue,
        ),
        const SizedBox(height: 26),
        Text(t.orStartWith.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
              child: _kindCard(gc, 'warmup', PhosphorIconsRegular.fire, t.warmupFocus, t.warmupFocusHint),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _kindCard(gc, 'cardio', PhosphorIconsRegular.heartbeat, t.cardioFocus, t.cardioFocusHint),
            ),
          ]),
        ),
      ],
    );
  }

  Widget _kindCard(GymColors gc, String kind, IconData icon, String title, String hint) => Pressable(
        onTap: () => fit.startKindWorkout(kind),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
              child: Icon(icon, size: 18, color: gc.text),
            ),
            const SizedBox(height: 14),
            Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            const SizedBox(height: 3),
            Text(hint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      );

  Widget _chip(GymColors gc, String id) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: gc.emberSoft, borderRadius: BorderRadius.circular(100)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(t.muscle(id), style: AppTheme.f(13, weight: FontWeight.w600, color: gc.ember)),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: () => fit.toggleMuscle(id),
          child: SvgPathIcon(Ic.closeThin, size: 12, color: gc.ember),
        ),
      ]),
    );
  }

  Widget _review(BuildContext context, GymColors gc) {
    final searching = _q.trim().isNotEmpty;

    final all = searching ? fit.trainSearchResults(_q) : fit.reviewExercises();
    final focus = searching || fit.trainKind != null ? const <String>[] : fit.selectedMuscles;
    bool hits(Exercise e, String m) => e.primary == m || e.secondary.contains(m);
    final musclesHere = focus.length > 1 ? [for (final m in focus) if (all.any((e) => hits(e, m))) m] : const <String>[];
    final muscle = musclesHere.contains(_muscle) ? _muscle : null;
    final targets = muscle == null ? focus : [muscle];
    final mine = muscle == null ? all : all.where((e) => hits(e, muscle)).toList();
    final gearHere = <String>[
      for (final e in kFilterEquipment)
        if (mine.any((x) => x.equipment == e)) e,
    ];
    final gear = gearHere.contains(_gear) ? _gear : null;
    final exercises = gear == null ? mine : mine.where((e) => e.equipment == gear).toList();
    bool side(Exercise e) => !targets.contains(e.primary) && e.secondary.any(targets.contains);
    final seeded = searching ? const <Exercise>[] : exercises.where((e) => fit.pickSeed.contains(e.id)).toList();
    final rest = searching ? exercises : exercises.where((e) => !fit.pickSeed.contains(e.id)).toList();
    final others = rest.where((e) => !side(e)).toList();
    final secondary = rest.where(side).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (musclesHere.length > 1) ...[
          SingleChildScrollView(
            key: const PageStorageKey('h-train_screen-muscles'),
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(children: [
              for (final m in musclesHere)
                _gearChip(gc, t.muscle(m), muscle == m, () => _muscle = muscle == m ? null : m),
            ]),
          ),
          const SizedBox(height: 8),
        ],
        if (gearHere.length > 1) ...[
          SingleChildScrollView(
            key: const PageStorageKey('h-train_screen-232'),
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(children: [
              _gearChip(gc, t.allExercisesShort, gear == null, () => _gear = null),
              for (final e in gearHere) _gearChip(gc, t.equipment(e), gear == e, () => _gear = e),
            ]),
          ),
          const SizedBox(height: 14),
        ] else if (musclesHere.length > 1)
          const SizedBox(height: 6),
        if (!searching && all.isNotEmpty && (fit.trainKind != null || fit.selectedMuscles.isNotEmpty)) ...[
          Text(t.pickedHint(all.length),
              style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
          const SizedBox(height: 12),
        ],
        if (exercises.isEmpty)
          _emptyReview(context, gc, searching)
        else ...[
          if (seeded.isNotEmpty) ...[
            _sectionLabel(gc, t.suggestedPicks),
            for (final ex in seeded) ...[
              _pickRow(context, gc, ex),
              const SizedBox(height: 10),
            ],
            if (others.isNotEmpty) ...[
              const SizedBox(height: 10),
              _sectionLabel(gc, t.moreOptions),
            ],
          ],
          for (final ex in others) ...[
            _pickRow(context, gc, ex),
            const SizedBox(height: 10),
          ],
          if (secondary.isNotEmpty) ...[
            if (seeded.isNotEmpty || others.isNotEmpty) const SizedBox(height: 10),
            _sectionLabel(gc, t.alsoWorksMuscles(targets.map(t.muscle).join(', '))),
            for (final ex in secondary) ...[
              _pickRow(context, gc, ex),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ],
    );
  }

  Widget _sectionLabel(GymColors gc, String label) => Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 10, start: 2),
        child: Text(label.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  Widget _gearChip(GymColors gc, String label, bool on, VoidCallback pick) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: Pill(
          label: label,
          bg: on ? gc.ember : gc.bgRaised2,
          fg: on ? gc.onEmber : gc.textSecondary,
          onTap: () => setState(pick),
          hPad: 12,
          vPad: 6,
          fontSize: 12,
        ),
      );

  Widget _emptyReview(BuildContext context, GymColors gc, bool searching) {
    if (searching) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 8),
        child: Column(
          children: [
            Text(t.noExercisesMatch,
                style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text)),
            const SizedBox(height: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _create(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(t.createItInstead,
                    style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent)),
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 8),
      child: Column(
        children: [
          Text(t.nothingForFocus,
              style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text)),
          const SizedBox(height: 4),
          Text(t.goBackPick,
              textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
        ],
      ),
    );
  }

  Widget _pickRow(BuildContext context, GymColors gc, Exercise ex) {
    final picked = fit.isPicked(ex.id);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => fit.togglePick(ex.id),
      onLongPress: () => showExercisePreview(context, ex, suggestions: true),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: gc.bgRaised,
          border: Border.all(color: picked ? gc.ember : gc.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(children: [
          GestureDetector(
            onTap: () => showExercisePreview(context, ex, suggestions: true),
            child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 12)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exerciseName(ex), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 2),
                Text(fit.lastSummaryFor(ex.id) ?? muscleLabel(ex.primary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: picked ? gc.ember : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: picked ? gc.ember : gc.textTertiary, width: 2),
            ),
            child: picked ? Center(child: SvgPathIcon(Ic.checkBold, size: 13, color: gc.onEmber)) : null,
          ),
        ]),
      ),
    );
  }
}
