import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

void showWidgetGlassSheet(BuildContext context) {
  final gc = context.gc;
  final steps = [
    (PhosphorIconsRegular.handTap, t.widgetGlassIosStep1),
    (PhosphorIconsRegular.drop, t.widgetGlassIosStep2),
    (PhosphorIconsRegular.info, t.widgetGlassIosNote),
  ];
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(
      children: [
        SheetTitle(t.widgetGlassIos, subtitle: t.widgetGlassIosBody),
        const SizedBox(height: 20),
        for (final (icon, text) in steps)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 18, color: gc.textSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(text,
                      style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
      ],
    ),
  );
}
