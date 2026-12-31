import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../state/fit_state.dart';
import '../theme/app_colors.dart';

class LaunchCurtain extends StatefulWidget {
  const LaunchCurtain({super.key, required this.child, this.quick = false});

  final Widget child;
  final bool quick;

  static const runnerHeight = 132.0;

  @override
  State<LaunchCurtain> createState() => _LaunchCurtainState();
}

class _LaunchCurtainState extends State<LaunchCurtain> with SingleTickerProviderStateMixin {
  static const _runner = AssetImage('assets/img/splash-runner.webp');
  static const _channel = MethodChannel('gymmane/splash');
  static const _leave = Interval(0.66, 1, curve: Curves.easeInOutCubic);

  late final AnimationController _c;
  bool _lit = false;
  bool _gone = false;
  String? _told;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1250))
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed && mounted) setState(() => _gone = true);
      });
    fit.addListener(_tellSystem);
    _tellSystem();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_lit) return;
    _lit = true;
    final calm = fit.calmMotion ||
        WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    precacheImage(_runner, context).whenComplete(() {
      if (mounted) _c.forward(from: calm || widget.quick ? 0.72 : 0);
    });
  }

  void _tellSystem() {
    if (fit.themePref == _told || kIsWeb || !Platform.isAndroid) return;
    _told = fit.themePref;
    _channel.invokeMethod<void>('theme', {'name': _told}).catchError((_) {});
  }

  @override
  void dispose() {
    fit.removeListener(_tellSystem);
    _c.dispose();
    super.dispose();
  }

  GymColors get _colors => switch (fit.themePref) {
        'amoled' => GymColors.amoled,
        _ => fit.dark ? GymColors.dark : GymColors.light,
      };

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          fit: StackFit.expand,
          children: [
            widget.child,
            if (!_gone)
              AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final out = _leave.transform(_c.value);
                  return IgnorePointer(
                    ignoring: out > 0,
                    child: ColoredBox(
                      color: _colors.bg.withValues(alpha: 1 - out),
                      child: Center(
                        child: Transform.scale(
                          scale: 1 + 0.05 * out,
                          child: Opacity(
                            opacity: (1 - out * 1.5).clamp(0.0, 1.0),
                            child: _Runner(image: _runner, light: _c.value, accent: _colors.accent, dark: fit.dark),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      );
}

class _Runner extends StatelessWidget {
  const _Runner({required this.image, required this.light, required this.accent, required this.dark});

  final ImageProvider image;
  final double light;
  final Color accent;
  final bool dark;

  static const _sweep = Interval(0.06, 0.64, curve: Curves.easeInOutSine);

  @override
  Widget build(BuildContext context) {
    final sweep = _sweep.transform(light);
    final glow = 4 * sweep * (1 - sweep);
    final at = -0.35 + 1.7 * sweep;
    return SizedBox.square(
      dimension: LaunchCurtain.runnerHeight * 2.4,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              for (final a in const [1.0, 0.72, 0.36, 0.1, 0.0]) accent.withValues(alpha: (dark ? 0.2 : 0.17) * glow * a),
            ],
            stops: const [0, 0.25, 0.52, 0.78, 1],
          ),
        ),
        child: Center(
          child: ShaderMask(
            blendMode: BlendMode.srcATop,
            shaderCallback: (r) => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0x00FFFFFF),
                Colors.white.withValues(alpha: (dark ? 0.85 : 0.6) * glow),
                const Color(0x00FFFFFF),
              ],
              stops: [(at - 0.3).clamp(0.0, 1.0), at.clamp(0.0, 1.0), (at + 0.3).clamp(0.0, 1.0)],
            ).createShader(r),
            child: Image(
              image: image,
              height: LaunchCurtain.runnerHeight,
              filterQuality: FilterQuality.medium,
              gaplessPlayback: true,
            ),
          ),
        ),
      ),
    );
  }
}
