import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/live_session.dart';
import '../models/progression.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

String progressKindName(ProgressKind k) => switch (k) {
      ProgressKind.manual => t.progManual,
      ProgressKind.linear => t.progLinear,
      ProgressKind.double => t.progDouble,
      ProgressKind.volume => t.progVolume,
      ProgressKind.amrap => t.progAmrap,
      ProgressKind.wave => t.progWave,
    };

String progressKindHint(ProgressKind k) => switch (k) {
      ProgressKind.manual => t.progManualHint,
      ProgressKind.linear => t.progLinearHint,
      ProgressKind.double => t.progDoubleHint,
      ProgressKind.volume => t.progVolumeHint,
      ProgressKind.amrap => t.progAmrapHint,
      ProgressKind.wave => t.progWaveHint,
    };

String progressRuleName(ProgressRule r) => r.activeScheme == SetScheme.straight
    ? progressKindName(r.kind)
    : '${progressKindName(r.kind)} · ${setSchemeName(r.activeScheme)}';

String setSchemeName(SetScheme s) => switch (s) {
      SetScheme.straight => t.progSchemeStraight,
      SetScheme.topSet => t.progSchemeTop,
      SetScheme.pyramid => t.progSchemePyramid,
    };

Widget _schemeBlock(GymColors gc, String id, ProgressRule rule, void Function(ProgressRule) set) {
  final preview = fit.schemePreview(id);
  final hint = switch (rule.scheme) {
    SetScheme.straight => null,
    SetScheme.topSet => t.progSchemeTopHint,
    SetScheme.pyramid => t.progSchemePyramidHint,
  };
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      FitText(t.progScheme, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.text)),
      const SizedBox(height: 10),
      SegToggle([
        for (final k in SetScheme.values)
          SegOption(setSchemeName(k), rule.scheme == k, () => set(rule.copyWith(scheme: k))),
      ], hPad: 8),
      AnimatedSize(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: hint == null
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(hint, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                  if (preview != null) ...[
                    const SizedBox(height: 10),
                    Text(t.progSchemeNext.toUpperCase(),
                        style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
                    const SizedBox(height: 6),
                    _setChips(gc, id, preview, 0),
                  ],
                ]),
              ),
      ),
    ]),
  );
}

Widget _setChips(GymColors gc, String id, List<SessionSet> sets, int lead) => Wrap(spacing: 6, runSpacing: 6, children: [
      for (final (i, st) in sets.indexed)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
          child: Text(ltr('${fit.weightLabelFor(id, st.weight)} × ${st.goal ?? st.reps}'),
              style: AppTheme.f(12.5,
                  weight: i == lead ? FontWeight.w800 : FontWeight.w600, color: i == lead ? gc.text : gc.textSecondary)),
        ),
    ]);

Widget _waveBlock(GymColors gc, String id) {
  final st = fit.waveState(id);
  final preview = fit.wavePreview(id);
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
    child: st == null || preview == null
        ? Text(t.progWaveNoTm, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3))
        : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              for (var w = 0; w < 4; w++) ...[
                if (w > 0) const SizedBox(width: 4),
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    height: 4,
                    decoration: BoxDecoration(
                      color: w == st.week ? gc.text : (w < st.week ? gc.textTertiary : gc.bgRaised2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ],
            ]),
            const SizedBox(height: 10),
            FitText(t.progWaveWeek(st.week + 1).toUpperCase(),
                style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
            const SizedBox(height: 6),
            _setChips(gc, id, preview, 2),
          ]),
  );
}

double _bumpCap(double cap, int dir) {
  if (cap <= 0) return 8.5;
  final next = cap + (fit.usesRir ? -dir : dir) * 0.5;
  return next < kMinRpeCap ? 0 : math.min(next, kMaxRpeCap);
}

void showProgressionSheet(BuildContext context, String id) {
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => AnimatedBuilder(
      animation: fit,
      builder: (sheet, _) {
        final gc = sheet.gc;
        final rule = fit.progressRule(id);
        final on = fit.hasProgress(id);
        final wave = rule.kind == ProgressKind.wave;
        void set(ProgressRule r) => fit.setProgressRule(id, r);
        Widget stepper(String value, VoidCallback dec, VoidCallback inc, {bool tight = false}) => StepperControl(
              value: value,
              minWidth: tight ? 28 : 44,
              btnSize: tight ? 28 : 30,
              gap: tight ? 2 : 4,
              fontSize: 14,
              btnRadius: 10,
              onDec: dec,
              onInc: inc,
            );
        Widget line(String label, List<Widget> controls) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(children: [
                Expanded(child: FitText(label, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.text))),
                const SizedBox(width: 10),
                for (var i = 0; i < controls.length; i++) ...[
                  if (i > 0)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text('–', style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textTertiary)),
                    ),
                  controls[i],
                ],
              ]),
            );
        final params = <Widget>[
          Semantics(
            button: true,
            toggled: on,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.toggleProgress(id),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t.progApply, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.text)),
                      if (!on) ...[
                        const SizedBox(height: 3),
                        Text(t.progApplyHint,
                            style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                      ],
                    ]),
                  ),
                  const SizedBox(width: 12),
                  TinySwitch(on: on),
                ]),
              ),
            ),
          ),
          if (on && wave) ...[
            line(t.progWaveTm, [
              stepper(fit.waveState(id) == null ? '—' : fit.weightLabelFor(id, fit.waveState(id)!.tm), () => fit.bumpWaveTm(id, -1),
                  () => fit.bumpWaveTm(id, 1)),
            ]),
            _waveBlock(gc, id),
            line(t.progWaveExtra, [
              stepper('${rule.extra}', () => set(rule.copyWith(extra: rule.extra - 1)),
                  () => set(rule.copyWith(extra: rule.extra + 1)), tight: true),
            ]),
          ],
          if (on)
            line(wave ? t.progWaveStep : t.progStep, [
              stepper(fit.weightLabel(fit.progressFor(id) ?? 0), () => fit.bumpProgressStep(id, -1),
                  () => fit.bumpProgressStep(id, 1)),
            ]),
          if (rule.usesRange)
            line(t.progRange, [
              stepper('${rule.low}', () => set(rule.copyWith(low: rule.low - 1)),
                  () => set(rule.copyWith(low: rule.low + 1, high: math.max(rule.high, rule.low + 2))), tight: true),
              stepper('${rule.high}', () => set(rule.copyWith(high: rule.high - 1)),
                  () => set(rule.copyWith(high: rule.high + 1)), tight: true),
            ]),
          if (rule.allowsScheme) _schemeBlock(gc, id, rule, set),
          if (rule.allowsScheme && rule.scheme != SetScheme.straight)
            line(t.progSchemeDrop, [
              stepper('−${rule.dropPct} %', () => set(rule.copyWith(dropPct: rule.dropPct - 5)),
                  () => set(rule.copyWith(dropPct: rule.dropPct + 5))),
            ]),
          if (rule.kind == ProgressKind.volume)
            line(t.progSets, [
              stepper('${rule.sets}', () => set(rule.copyWith(sets: rule.sets - 1)),
                  () => set(rule.copyWith(sets: rule.sets + 1, maxSets: math.max(rule.maxSets, rule.sets + 2))), tight: true),
              stepper('${rule.maxSets}', () => set(rule.copyWith(maxSets: rule.maxSets - 1)),
                  () => set(rule.copyWith(maxSets: rule.maxSets + 1)), tight: true),
            ]),
          if (on && wave)
            line(t.progWaveFail, [
              stepper('${rule.deloadPct} %', () => set(rule.copyWith(deloadPct: rule.deloadPct - 5)),
                  () => set(rule.copyWith(deloadPct: rule.deloadPct + 5))),
            ]),
          if (on && !wave) ...[
            line(t.progDeload, [
              stepper(t.progFails(rule.fails), () => set(rule.copyWith(fails: rule.fails - 1)),
                  () => set(rule.copyWith(fails: rule.fails + 1))),
            ]),
            line(t.progDeloadPct, [
              stepper('${rule.deloadPct} %', () => set(rule.copyWith(deloadPct: rule.deloadPct - 5)),
                  () => set(rule.copyWith(deloadPct: rule.deloadPct + 5))),
            ]),
            if (fit.logRpe || rule.maxRpe > 0)
              line(t.progEffortCap, [
                stepper(rule.maxRpe > 0 ? fit.effortLabel(rule.maxRpe) : t.restOff,
                    () => set(rule.copyWith(maxRpe: _bumpCap(rule.maxRpe, -1))),
                    () => set(rule.copyWith(maxRpe: _bumpCap(rule.maxRpe, 1)))),
              ]),
          ],
        ];
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.9),
          child: Container(
            decoration: sheetDecoration(gc),
            child: SheetScroll(
              padding: sheetPad(sheet),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SheetHandle(),
                  const SizedBox(height: 16),
                  SheetTitle(t.progression),
                  const SizedBox(height: 14),
                  OptionGroup([
                    for (final k in ProgressKind.values)
                      if (k != ProgressKind.wave || wave || fit.waveable(id))
                        OptionItem(
                          progressKindName(k),
                          detail: k == rule.kind ? progressKindHint(k) : null,
                          selected: k == rule.kind,
                          onTap: () => k == ProgressKind.wave && !wave ? fit.startWave(id) : set(rule.copyWith(kind: k)),
                        ),
                  ]),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: rule.kind == ProgressKind.manual
                        ? const SizedBox(width: double.infinity)
                        : Container(
                            margin: const EdgeInsets.only(top: 12),
                            decoration: BoxDecoration(
                              border: Border.all(color: gc.border),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(children: [
                              for (var i = 0; i < params.length; i++) ...[
                                if (i > 0) Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: gc.border.withValues(alpha: 0.6)),
                                params[i],
                              ],
                            ]),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
