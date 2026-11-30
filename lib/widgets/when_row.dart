import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

class WhenRow extends StatelessWidget {
  const WhenRow({
    super.key,
    required this.label,
    required this.at,
    required this.help,
    required this.onChanged,
  });

  final String label;
  final DateTime at;
  final String help;
  final ValueChanged<DateTime> onChanged;

  String _dayName(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(d.year, d.month, d.day);
    if (day == today) return t.nutritionToday;
    if (day == shiftDays(today, -1)) return t.nutritionYesterday;
    return t.shortDate(d);
  }

  Future<DateTime?> _pickDay(BuildContext context) async {
    final now = DateTime.now();
    final floor = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 90));
    final picked = await showDatePicker(
      context: context,
      initialDate: at,
      firstDate: at.isBefore(floor) ? at : floor,
      lastDate: now,
    );
    if (picked == null) return null;
    return DateTime(picked.year, picked.month, picked.day, at.hour, at.minute);
  }

  Future<DateTime?> _pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(at),
      initialEntryMode: TimePickerEntryMode.inputOnly,
      helpText: help,
    );
    if (picked == null) return null;
    return DateTime(at.year, at.month, at.day, picked.hour, picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget part(String text, IconData icon, Future<DateTime?> Function(BuildContext) pick) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () async {
        HapticFeedback.selectionClick();
        final v = await pick(context);
        if (v != null && context.mounted) onChanged(v);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: AppTheme.f(14, weight: FontWeight.w800, color: gc.accent),
            ),
            const SizedBox(width: 6),
            Icon(icon, size: 15, color: gc.accent),
          ],
        ),
      ),
    );
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text),
            ),
          ),
          const SizedBox(width: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              part(_dayName(at), PhosphorIconsBold.calendarBlank, _pickDay),
              Ltr(child: part(t.clockTime(at), PhosphorIconsBold.clock, _pickTime)),
            ],
          ),
        ],
      ),
    );
  }
}
