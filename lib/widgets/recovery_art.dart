import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'home_folder.dart' show FolderFan;

String _asset(String name) => 'assets/img/recovery-$name.webp';

Widget _image(String name, double height) =>
    Image.asset(_asset(name), height: height, fit: BoxFit.contain, cacheHeight: (height * 3).round());

class RecoveryArt extends StatelessWidget {
  const RecoveryArt(this.kind, {super.key, this.size = 58});

  final String kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      child: _image(switch (kind) {
        'sauna' => 'sauna',
        'cold' => 'cold',
        'contrast' => 'contrast',
        _ => 'lungs',
      }, size),
    );
  }
}

class RecoveryPeek extends StatelessWidget {
  const RecoveryPeek({super.key, this.compact = false});

  final bool compact;

  static const _items = [
    ('towel', -124.0, 50.0, -0.06, 1.31, 8.0),
    ('sauna', -66.0, 68.0, -0.05, 0.89, 6.0),
    ('heat', 4.0, 64.0, 0.06, 0.85, 10.0),
    ('cold', 72.0, 64.0, -0.06, 0.86, 6.0),
    ('lungs', 140.0, 60.0, 0.1, 0.92, 2.0),
  ];

  @override
  Widget build(BuildContext context) {
    if (compact) {
      final gc = context.gc;
      final dark = gc.bg.computeLuminance() < 0.5;
      final paper = Color.lerp(gc.bgRaised2, Colors.white, dark ? 0.1 : 0)!;
      return FolderFan(
        width: 50,
        height: 50,
        spread: 1.45,
        children: [
          for (final name in const ['sauna', 'cold', 'heat'])
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: paper,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: dark ? 0.06 : 0)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.35 : 0.1), blurRadius: 6, offset: const Offset(0, 2)),
                ],
              ),
              child: Image.asset(_asset(name), fit: BoxFit.contain, cacheHeight: 120),
            ),
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, box) => Stack(
        clipBehavior: Clip.none,
        children: [
          for (final (name, dx, h, turn, aspect, lift) in _items)
            Positioned(
              left: box.maxWidth / 2 + dx - h * aspect / 2,
              width: h * aspect,
              top: 38 - h * 0.55 - lift,
              height: h,
              child: Transform.rotate(
                angle: turn,
                child: Image.asset(_asset(name), fit: BoxFit.contain, cacheHeight: (h * 3).round()),
              ),
            ),
        ],
      ),
    );
  }
}
