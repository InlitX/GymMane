import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'glass.dart';
import 'muscle_goals_sheet.dart';
import 'ui_kit.dart';

String _sets(double v) => fmt((v * 2).round() / 2);

String _names(Iterable<String> ids) {
  final all = [for (final id in ids) t.muscle(id).toLowerCase()];
  return all.length < 2 ? all.join() : t.planMusclesAnd(all.sublist(0, all.length - 1).join(', '), all.last);
}

Map<String, double> _heat(List<PlanMuscle> rows) =>
    {for (final m in rows) m.id: m.target <= 0 ? 1.0 : (m.sets / m.target).clamp(0.0, 1.0)};

class PlanMusclesCard extends StatelessWidget {
  const PlanMusclesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = fit.planMuscles;
    if (rows.isEmpty) return const SizedBox.shrink();
    final gc = context.gc;
    final short = rows.where((m) => m.short).toList();
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: () => showPlanMusclesSheet(context),
        child: SoftCard(
          radius: 22,
          borderColor: Colors.transparent,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.planMuscles, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
                const SizedBox(height: 4),
                Text(short.isEmpty ? t.planMusclesGood : t.planMusclesMissing(_names(short.take(2).map((m) => m.id))),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                if (short.length > 2) ...[
                  const SizedBox(height: 3),
                  Text(t.planMusclesMore(short.length - 2),
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                ],
              ]),
            ),
            const SizedBox(width: 12),
            ExcludeSemantics(child: MiniBody(sets: _heat(rows), height: 76)),
            const SizedBox(width: 8),
            Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

void showPlanMusclesSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(listenable: fit, builder: (_, _) => const _PlanMusclesSheet()),
    );

class _PlanMusclesSheet extends StatefulWidget {
  const _PlanMusclesSheet();

  @override
  State<_PlanMusclesSheet> createState() => _PlanMusclesSheetState();
}

class _PlanMusclesSheetState extends State<_PlanMusclesSheet> {
  String? _focus;

  void _pick(String id) {
    HapticFeedback.selectionClick();
    setState(() => _focus = _focus == id ? null : id);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final rows = fit.planMuscles;
    final short = rows.where((m) => m.short).toList();
    final fine = rows.where((m) => !m.short).toList().reversed.toList();
    return AppSheet(children: [
      SheetTitle(t.planMuscles, subtitle: fit.rotating ? t.planMusclesHintRotation : t.planMusclesHint),
      const SizedBox(height: 16),
      BodyHeatMap(intensity: _heat(rows), focus: _focus, onTap: _pick),
      if (short.isNotEmpty) ...[
        const SizedBox(height: 20),
        SectionLabel(t.planMusclesShort),
        const SizedBox(height: 4),
        for (final m in short) _row(gc, m),
      ],
      if (fine.isNotEmpty) ...[
        const SizedBox(height: 20),
        SectionLabel(t.planMusclesFine),
        const SizedBox(height: 4),
        for (final m in fine) _row(gc, m),
      ],
      const SizedBox(height: 16),
      Center(child: LinkButton(t.planMusclesGoals, onTap: () => showMuscleGoalsSheet(context))),
    ]);
  }

  Widget _row(GymColors gc, PlanMuscle m) {
    final on = _focus == m.id;
    final from = on ? fit.planMuscleSources(m.id) : const <({String name, double sets})>[];
    return Semantics(
      button: true,
      selected: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pick(m.id),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(children: [
                  Expanded(
                    child: Text(t.muscle(m.id),
                        style: AppTheme.f(14, weight: on ? FontWeight.w800 : FontWeight.w600, color: gc.text)),
                  ),
                  const SizedBox(width: 10),
                  Ltr(
                    child: Text.rich(TextSpan(children: [
                      TextSpan(text: _sets(m.sets), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                      if (m.target > 0)
                        TextSpan(
                            text: ' / ${_sets(m.target)}',
                            style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
                    ])),
                  ),
                ]),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: LinearProgressIndicator(
                    value: m.target <= 0 ? 1 : (m.sets / m.target).clamp(0.0, 1.0),
                    minHeight: 5,
                    color: m.short ? gc.warn : gc.sage,
                    backgroundColor: gc.bgRaised2,
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: !on
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            from.isEmpty
                                ? t.planMusclesNobody
                                : from.map((s) => '${s.name} ${_sets(s.sets)}').join(' · '),
                            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35),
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
}
