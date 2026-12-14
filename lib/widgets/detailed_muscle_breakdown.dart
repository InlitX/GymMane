import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'detailed_targets.dart' show detailedCustomLabelNames;

class DetailedMuscleBreakdown extends StatefulWidget {
  const DetailedMuscleBreakdown({super.key, required this.week});

  final bool week;

  @override
  State<DetailedMuscleBreakdown> createState() => _DetailedMuscleBreakdownState();
}

class _DetailedMuscleBreakdownState extends State<DetailedMuscleBreakdown> {
  bool _expanded = false;
  bool _showZero = false;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(
      children: [
        Divider(height: 1, thickness: 1, color: gc.border),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          trailing: AnimatedRotation(
            duration: const Duration(milliseconds: 200),
            turns: _expanded ? 0.5 : 0,
            child: Icon(PhosphorIconsBold.caretDown, size: 13, color: gc.textTertiary),
          ),
          shape: const Border(),
          collapsedShape: const Border(),
          title: Text(
            t.detailSets,
            style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text),
          ),
          onExpansionChanged: (value) => setState(() => _expanded = value),
          children: _expanded ? _breakdown(context) : const [],
        ),
      ],
    );
  }

  List<Widget> _breakdown(BuildContext context) {
    final gc = context.gc;
    final stats = fit.detailedMuscleStats(week: widget.week);
    final labels = detailedCustomLabelNames(fit.detailedLabels);
    final empty = stats.explicitlyTagged + stats.groupClassifiedOnly + stats.unclassified == 0;
    Widget note(String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(text, style: AppTheme.s(11.5, color: gc.textSecondary)),
      ),
    );
    Widget count(String label, int value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: AppTheme.s(13, color: gc.text)),
          ),
          const SizedBox(width: 12),
          Text(
            groupedInt(value),
            semanticsLabel: value == 0 ? t.detailZero : null,
            style: AppTheme.s(12, color: value == 0 ? gc.textTertiary : gc.text),
          ),
        ],
      ),
    );
    Widget section(String title) => Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 2),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          title,
          style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary),
        ),
      ),
    );
    if (empty) return [note(t.detailNoSets), note(t.detailHistory)];

    List<(String, int)> sorted(Iterable<(String, String)> choices) =>
        [
          for (final (id, label) in choices)
            if (_showZero || (stats.exact[id] ?? 0) > 0) (label, stats.exact[id] ?? 0),
        ]..sort((a, b) {
          final byCount = b.$2.compareTo(a.$2);
          return byCount == 0 ? a.$1.toLowerCase().compareTo(b.$1.toLowerCase()) : byCount;
        });
    final sections = {
      t.detailAnatomy: sorted(
        DetailedTarget.values.where((x) => x.type != DetailedTargetType.group).map((x) => (x.id, x.label)),
      ),
      t.detailGroups: sorted(
        DetailedTarget.values.where((x) => x.type == DetailedTargetType.group).map((x) => (x.id, x.label)),
      ),
      t.detailCustom: sorted(labels.entries.map((entry) => (entry.key, entry.value))),
    };
    return [
      section(t.detailCoverage),
      count(t.detailExplicit, stats.explicitlyTagged),
      count(t.detailGroupOnly, stats.groupClassifiedOnly),
      count(t.detailUnclassified, stats.unclassified),
      if (stats.exact.isEmpty) note(t.detailNoAssigned),
      Divider(color: gc.border),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: MergeSemantics(
          child: Semantics(
            toggled: _showZero,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: _showZero ? gc.ember : gc.bgRaised2,
                foregroundColor: _showZero ? gc.onEmber : gc.textSecondary,
                textStyle: AppTheme.f(13, weight: FontWeight.w600),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                minimumSize: Size.zero,
                shape: const StadiumBorder(),
              ),
              onPressed: () => setState(() => _showZero = !_showZero),
              child: Text(t.detailShowZero),
            ),
          ),
        ),
      ),
      if (sections.values.any((rows) => rows.isNotEmpty)) note(t.detailExplain),
      for (final entry in sections.entries)
        if (entry.value.isNotEmpty) ...[
          section(entry.key),
          for (final (label, value) in entry.value) count(label, value),
        ],
      note(t.detailHistory),
    ];
  }
}
