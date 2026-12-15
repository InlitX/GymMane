import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'detailed_targets.dart' show detailedCustomLabelNames;
import 'glass.dart';
import 'ui_kit.dart';

class DetailedMuscleBreakdown extends StatelessWidget {
  const DetailedMuscleBreakdown({super.key, required this.week});

  final bool week;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stats = fit.detailedMuscleStats(week: week);
    final top = _rows(stats, detailedCustomLabelNames(fit.detailedLabels), false)
        .where((r) => r.kind == 0)
        .take(3)
        .map((r) => r.label)
        .toList();
    final total = stats.explicitlyTagged + stats.groupClassifiedOnly + stats.unclassified;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => showAppSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => _BreakdownSheet(week: week),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 50),
          child: Row(children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(t.detailSets,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text)),
                  Text(
                    total == 0 ? t.detailNoSets : (top.isEmpty ? t.detailNoAssigned : top.join(' · ')),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

typedef _Row = ({String id, String label, int sets, int kind});

List<_Row> _rows(DetailedMuscleStats stats, Map<String, String> labels, bool zero) {
  final rows = <_Row>[
    for (final x in DetailedTarget.values)
      if (zero || (stats.exact[x.id] ?? 0) > 0)
        (id: x.id, label: x.label, sets: stats.exact[x.id] ?? 0, kind: x.type == DetailedTargetType.group ? 1 : 0),
    for (final e in labels.entries)
      if (zero || (stats.exact[e.key] ?? 0) > 0) (id: e.key, label: e.value, sets: stats.exact[e.key] ?? 0, kind: 2),
  ];
  rows.sort((a, b) {
    final c = b.sets.compareTo(a.sets);
    return c != 0 ? c : a.label.toLowerCase().compareTo(b.label.toLowerCase());
  });
  return rows;
}

class _BreakdownSheet extends StatefulWidget {
  const _BreakdownSheet({required this.week});

  final bool week;

  @override
  State<_BreakdownSheet> createState() => _BreakdownSheetState();
}

class _BreakdownSheetState extends State<_BreakdownSheet> {
  bool _zero = false;

  Widget _group(GymColors gc, String title, List<_Row> rows, int top) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 22),
          SectionLabel(title),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              for (final r in rows)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Row(children: [
                    Expanded(
                      child: Text(r.label,
                          style: AppTheme.f(14,
                              weight: FontWeight.w600, color: r.sets == 0 ? gc.textTertiary : gc.text, height: 1.25)),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 56,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: LinearProgressIndicator(
                          value: top == 0 ? 0 : r.sets / top,
                          minHeight: 5,
                          color: gc.accent,
                          backgroundColor: gc.bgRaised,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 34,
                      child: Text(
                        groupedInt(r.sets),
                        textAlign: TextAlign.end,
                        semanticsLabel: r.sets == 0 ? t.detailZero : null,
                        style: AppTheme.f(14,
                            weight: FontWeight.w800,
                            color: r.sets == 0 ? gc.textTertiary : gc.text)
                            .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
                      ),
                    ),
                  ]),
                ),
            ]),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final stats = fit.detailedMuscleStats(week: widget.week);
    final total = stats.explicitlyTagged + stats.groupClassifiedOnly + stats.unclassified;
    final rows = _rows(stats, detailedCustomLabelNames(fit.detailedLabels), _zero);
    final top = rows.fold(0, (m, r) => r.sets > m ? r.sets : m);
    final sections = [
      (t.detailAnatomy, rows.where((r) => r.kind == 0).toList()),
      (t.detailGroups, rows.where((r) => r.kind == 1).toList()),
      (t.detailCustom, rows.where((r) => r.kind == 2).toList()),
    ];
    return AppSheet(children: [
      SheetTitle(t.detailSets, subtitle: widget.week ? t.thisWeekTitle : t.radarTitle),
      if (total == 0)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 22),
          child: Text(t.detailNoSets,
              textAlign: TextAlign.center, style: AppTheme.s(13.5, color: gc.textSecondary)),
        )
      else ...[
        const SizedBox(height: 10),
        Text(
          stats.unclassified == 0 ? t.detailExplain : '${t.detailExplain} ${t.detailUnclassifiedSets(stats.unclassified)}',
          textAlign: TextAlign.center,
          style: AppTheme.s(12.5, color: gc.textTertiary, height: 1.35),
        ),
        for (final (title, list) in sections)
          if (list.isNotEmpty) _group(gc, title, list, top),
        const SizedBox(height: 18),
        Center(
          child: Semantics(
            toggled: _zero,
            child: Pill(
              label: t.detailShowZero,
              icon: _zero ? PhosphorIconsBold.check : null,
              bg: _zero ? gc.ember : gc.bgRaised2,
              fg: _zero ? gc.onEmber : gc.textSecondary,
              vPad: 9,
              onTap: () => setState(() => _zero = !_zero),
            ),
          ),
        ),
      ],
    ]);
  }
}
