import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'glass.dart';
import 'ui_kit.dart';

Future<Color?> askColor(BuildContext context, Color initial) => showAppSheet<Color>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ColorPickSheet(initial),
    );

class _ColorPickSheet extends StatefulWidget {
  const _ColorPickSheet(this.initial);

  final Color initial;

  @override
  State<_ColorPickSheet> createState() => _ColorPickSheetState();
}

class _ColorPickSheetState extends State<_ColorPickSheet> {
  late HSVColor _hsv = HSVColor.fromColor(widget.initial.withValues(alpha: 1));

  void _square(Offset p, Size size) {
    setState(() => _hsv = _hsv
        .withSaturation((p.dx / size.width).clamp(0.0, 1.0))
        .withValue(1 - (p.dy / size.height).clamp(0.0, 1.0)));
  }

  void _hue(Offset p, Size size) {
    setState(() => _hsv = _hsv.withHue((p.dx / size.width).clamp(0.0, 1.0) * 359.9));
  }

  Widget _drag(void Function(Offset, Size) on, Widget child) => LayoutBuilder(
        builder: (context, box) {
          final size = Size(box.maxWidth, box.maxHeight);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanDown: (d) {
              HapticFeedback.selectionClick();
              on(d.localPosition, size);
            },
            onPanUpdate: (d) => on(d.localPosition, size),
            child: child,
          );
        },
      );

  Widget _thumb(Color color) => Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 8, offset: Offset(0, 2))],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final color = _hsv.toColor();
    final pure = HSVColor.fromAHSV(1, _hsv.hue, 1, 1).toColor();
    return AppSheet(scroll: false, children: [
      SheetTitle(t.colorPickTitle),
      const SizedBox(height: 16),
      SizedBox(
        height: 190,
        child: _drag(
          _square,
          LayoutBuilder(
            builder: (context, box) => Stack(clipBehavior: Clip.none, children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: DecoratedBox(
                    decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.white, pure])),
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00000000), Color(0xFF000000)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: _hsv.saturation * box.maxWidth - 13,
                top: (1 - _hsv.value) * box.maxHeight - 13,
                child: IgnorePointer(child: _thumb(color)),
              ),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 16),
      SizedBox(
        height: 26,
        child: _drag(
          _hue,
          LayoutBuilder(
            builder: (context, box) => Stack(clipBehavior: Clip.none, alignment: Alignment.centerLeft, children: [
              Positioned.fill(
                top: 5,
                bottom: 5,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: LinearGradient(colors: [
                      for (var h = 0; h <= 360; h += 60) HSVColor.fromAHSV(1, h.toDouble() % 360, 1, 1).toColor(),
                    ]),
                  ),
                ),
              ),
              Positioned(
                left: _hsv.hue / 360 * box.maxWidth - 13,
                child: IgnorePointer(child: _thumb(pure)),
              ),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 22),
      PrimaryButton(
        label: t.colorPickUse,
        bg: color,
        fg: color.computeLuminance() > 0.5 ? const Color(0xFF141414) : Colors.white,
        onTap: () => Navigator.of(context).pop(color),
      ),
    ]);
  }
}
