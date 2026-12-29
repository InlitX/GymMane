import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ruler_picker.dart';
import 'ui_kit.dart';

class WattsChip extends StatelessWidget {
  const WattsChip({super.key, required this.watts, required this.onSave, this.usual, this.locked = false});

  final int? watts;
  final int? usual;
  final bool locked;
  final ValueChanged<int?> onSave;

  Future<void> _ask(BuildContext context) async {
    HapticFeedback.selectionClick();
    final v = await askRuler(
      context,
      title: t.wattsTitle,
      hint: t.wattsHint,
      value: (watts ?? usual ?? 120).toDouble(),
      min: 0,
      max: 1000,
      step: 5,
      majorEvery: 10,
      unit: 'W',
      clearLabel: watts == null ? null : t.wattsClear,
      typeFirst: true,
    );
    if (v == null) return;
    onSave(v.isNaN || v <= 0 ? null : v.round());
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final set = watts != null;
    if (locked && !set) return const SizedBox.shrink();
    return Semantics(
      button: !locked,
      label: set ? t.wattsValue(watts!) : t.wattsTitle,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.95,
        onTap: locked ? null : () => _ask(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 36),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(set ? PhosphorIconsRegular.lightning : PhosphorIconsBold.plus,
                size: set ? 14 : 11, color: set ? gc.text : gc.textTertiary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(set ? t.wattsValue(watts!) : t.wattsTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12.5,
                      weight: set ? FontWeight.w700 : FontWeight.w600, color: set ? gc.text : gc.textSecondary)),
            ),
          ]),
        ),
      ),
    );
  }
}
