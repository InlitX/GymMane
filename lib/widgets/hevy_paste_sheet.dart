import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/workout_import.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

const _sample = 'Goblet Squat\nSet 1: 20 kg x 12';

Future<void> showHevyPasteSheet(BuildContext context, {required void Function(ImportResult) onImport}) =>
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _HevyPasteSheet(onImport: onImport),
    );

class _HevyPasteSheet extends StatefulWidget {
  const _HevyPasteSheet({required this.onImport});

  final void Function(ImportResult) onImport;

  @override
  State<_HevyPasteSheet> createState() => _HevyPasteSheetState();
}

class _HevyPasteSheetState extends State<_HevyPasteSheet> {
  final _text = TextEditingController();
  ParsedSession? _session;
  DateTime? _day;

  @override
  void initState() {
    super.initState();
    _fromClipboard(quiet: true);
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _fromClipboard({bool quiet = false}) async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final text = data?.text ?? '';
      if (!mounted || text.trim().isEmpty) return;
      if (quiet && parseHevyText(text) == null) return;
      _text.text = text;
      _parse();
    } catch (_) {}
  }

  void _parse() => setState(() {
        _session = parseHevyText(_text.text);
        _day = null;
      });

  DateTime? get _when {
    final s = _session;
    if (s == null) return null;
    final d = _day;
    return d == null ? s.date : DateTime(d.year, d.month, d.day, s.date.hour, s.date.minute);
  }

  Future<void> _pickDay() async {
    final when = _when;
    if (when == null) return;
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: when.isAfter(now) ? now : when,
      firstDate: DateTime(2010),
      lastDate: now,
    );
    if (picked != null && mounted) setState(() => _day = picked);
  }

  void _import() {
    final s = _session;
    final when = _when;
    if (s == null || when == null) return;
    s.date = when;
    HapticFeedback.mediumImpact();
    Navigator.of(context).pop();
    widget.onImport(ImportResult(ImportFormat.hevy, [s]));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final s = _session;
    final when = _when;
    final sets = s?.exercises.fold<int>(0, (n, e) => n + e.sets.length) ?? 0;
    return Container(
      padding: sheetPad(context),
      decoration: sheetDecoration(gc),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 18),
            Text(titleCase(t.hevyPasteRow), style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 6),
            Text(t.hevyPasteHint,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            const SizedBox(height: 14),
            TextField(
              controller: _text,
              minLines: 4,
              maxLines: 8,
              onChanged: (_) => _parse(),
              style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.text, height: 1.35),
              cursorColor: gc.accent,
              decoration: InputDecoration(
                hintText: _sample,
                hintStyle: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textTertiary),
                filled: true,
                fillColor: gc.bgRaised2,
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 10),
            Row(children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _fromClipboard,
                child: Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 9, 14, 9),
                  decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(PhosphorIconsRegular.clipboardText, size: 15, color: gc.text),
                    const SizedBox(width: 7),
                    Text(t.pasteAction, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.text)),
                  ]),
                ),
              ),
            ]),
            if (s != null && when != null) ...[
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(color: gc.emberSoft, borderRadius: BorderRadius.circular(11)),
                    child: Icon(PhosphorIconsRegular.barbell, size: 19, color: gc.ember),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text((s.name ?? '').isEmpty ? 'Hevy' : s.name!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                      const SizedBox(height: 2),
                      Text('${t.exerciseCount(s.exercises.length)} · ${t.setCount(sets)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
                    ]),
                  ),
                  const SizedBox(width: 10),
                  Semantics(
                    button: true,
                    label: t.fullDate(when),
                    child: Pressable(
                      scale: 0.96,
                      onTap: _pickDay,
                      child: Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(10, 7, 10, 7),
                        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(100)),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Text(t.shortDate(when), style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text)),
                          const SizedBox(width: 5),
                          Icon(PhosphorIconsRegular.pencilSimple, size: 12, color: gc.textTertiary),
                        ]),
                      ),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 10),
              Text(s.exercises.map((e) => e.name).join(' · '),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4)),
              const SizedBox(height: 16),
              PrimaryButton(label: t.hevyImport, onTap: _import),
            ] else if (_text.text.trim().isNotEmpty) ...[
              const SizedBox(height: 14),
              Text(t.hevyPasteNothing,
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary, height: 1.4)),
            ],
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
