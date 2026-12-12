import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../state/fit_state.dart';
import '../theme/app_colors.dart';

const kDefaultBanner = AssetImage('assets/img/banner_default.jpg');

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.size = 52, this.hat = false, this.hatGone = 0});

  static const defaultPhoto = AssetImage('assets/img/profile_default.jpg');

  final double size;
  final bool hat;
  final double hatGone;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _avatar(context));

  Widget _avatar(BuildContext context) {
    final gc = context.gc;
    final bytes = fit.profilePhoto;
    final photo = Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: gc.bgRaised, shape: BoxShape.circle),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: gc.border),
      ),
      child: Image(
        image: bytes != null ? MemoryImage(bytes) : defaultPhoto,
        fit: BoxFit.cover,
        gaplessPlayback: true,
      ),
    );
    if (!hat || !fit.festive || hatGone >= 1) return photo;
    final r = size / 2;
    final s = r * 1.34;
    const theta = 0.62;
    const phi = theta + 0.22;
    final d = r * 0.9;
    final px = r + d * math.sin(theta);
    final py = r - d * math.cos(theta);
    const ox = 0.023, oy = 0.267;
    final rx = (ox * math.cos(phi) - oy * math.sin(phi)) * s;
    final ry = (ox * math.sin(phi) + oy * math.cos(phi)) * s;
    final g = Curves.easeIn.transform(hatGone.clamp(0.0, 1.0));
    return Stack(clipBehavior: Clip.none, children: [
      photo,
      Positioned(
        left: px - rx - s / 2 + g * s * 0.55,
        top: py - ry - s / 2 - g * s * 0.9,
        child: IgnorePointer(
          child: Opacity(
            opacity: 1 - Curves.easeInQuad.transform(hatGone.clamp(0.0, 1.0)),
            child: Transform.rotate(
              angle: phi + g * 0.9,
              child: Transform.scale(
                scale: 1 - g * 0.15,
                child: Image.asset('assets/seasonal/santa_hat.webp',
                    width: s, height: s, filterQuality: FilterQuality.medium, gaplessPlayback: true),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
