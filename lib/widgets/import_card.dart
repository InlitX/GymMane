import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

class ImportSource {
  const ImportSource(this.name, this.files, this.logo);

  final String name;
  final String files;
  final String logo;
}

const _sources = [
  ImportSource('Hevy', 'workout_data.csv', 'assets/apps/hevy.webp'),
  ImportSource('Strong', 'strong.csv', 'assets/apps/strong.webp'),
  ImportSource('Lyfta', 'LyftaExport.csv', 'assets/apps/lyfta.webp'),
  ImportSource('Fitbod', '.csv', 'assets/apps/fitbod.webp'),
  ImportSource('Liftosaur', '.csv', 'assets/apps/liftosaur.webp'),
  ImportSource('JEFIT', '.csv', 'assets/apps/jefit.webp'),
  ImportSource('StrongLifts', '.csv', 'assets/apps/stronglifts.webp'),
  ImportSource('FitNotes', '.fitnotes', 'assets/apps/fitnotes.webp'),
  ImportSource('Flex · Flexify', '.csv · .db · .zip', 'assets/apps/flex.webp'),
  ImportSource('GymKeeper', '.dbi · .zip', 'assets/apps/gymkeeper.webp'),
  ImportSource('openGym', '.json · .zip', 'assets/apps/opengym.webp'),
  ImportSource('Garmin', '.fit · .zip', 'assets/apps/garmin.webp'),
  ImportSource('openScale', '.csv', 'assets/apps/openscale.webp'),
];
const _gpx = ImportSource('GPX', 'OpenTracks · Strava · Komoot', 'assets/apps/gpx.webp');
const _csv = ImportSource('CSV', '', 'assets/apps/csv.webp');

List<ImportSource> get importSources => [..._sources, if (fit.routesOn) _gpx, _csv];

class ImportTile extends StatelessWidget {
  const ImportTile(this.source, {super.key, required this.size});

  final ImportSource source;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(size * 0.25)),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * 0.25),
          border: Border.all(color: context.gc.text.withValues(alpha: 0.12)),
        ),
        child: Image.asset(source.logo, fit: BoxFit.cover, filterQuality: FilterQuality.medium),
      );
}

class ImportCarousel extends StatefulWidget {
  const ImportCarousel({super.key});

  @override
  State<ImportCarousel> createState() => _ImportCarouselState();
}

class _ImportCarouselState extends State<ImportCarousel> with TickerProviderStateMixin {
  static const _size = 74.0;
  static const _step = 88.0;
  static const _glide = Interval(0.56, 1, curve: Curves.easeInOutCubic);

  final _tiles = [
    for (final s in importSources) RepaintBoundary(child: ImportTile(s, size: _size)),
  ];
  int _turn = 0;
  late final AnimationController _ctrl;
  late final AnimationController _open;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))
      ..addStatusListener((status) {
        if (status != AnimationStatus.completed || !mounted) return;
        _turn++;
        _ctrl.forward(from: 0);
      });
    _open = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) _ctrl.forward();
      });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _ctrl.stop();
      _open.value = 1;
    } else if (!_open.isCompleted) {
      _open.forward();
    } else if (!_ctrl.isAnimating) {
      _ctrl.forward();
    }
  }

  @override
  void dispose() {
    _open.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  Widget _tile(int slot, double at, double hero, double fan) {
    final away = (slot - at).abs();
    final near = math.min(away, 1.0);
    final far = math.max(0.0, away - 1);
    final opacity = ((1 - 0.32 * near - 0.3 * far) * (away < 0.5 ? hero : fan)).clamp(0.0, 1.0);
    if (opacity <= 0.01) return const SizedBox.shrink();
    final sigma = blurEffects ? 0.7 * near + 1.1 * far : 0.0;
    Widget tile = _tiles[(-slot) % _tiles.length];
    if (sigma > 0.05) {
      tile = ImageFiltered(imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma, tileMode: TileMode.decal), child: tile);
    }
    return Transform.translate(
      offset: Offset((slot - at) * _step * (0.45 + 0.55 * fan), 16 * near + 22 * far),
      child: Transform.scale(scale: (1 - 0.13 * near - 0.05 * far) * (away < 0.5 ? 0.82 + 0.18 * hero : 1), child: Opacity(opacity: opacity, child: tile)),
    );
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: RepaintBoundary(
          child: SizedBox(
            height: _size + 26,
            child: AnimatedBuilder(
              animation: Listenable.merge([_ctrl, _open]),
              builder: (context, _) {
                final hero = const Interval(0.1, 0.5, curve: Curves.easeOutCubic).transform(_open.value);
                final fan = const Interval(0.38, 0.9, curve: Curves.easeOutCubic).transform(_open.value);
                final at = -(_turn + _glide.transform(_ctrl.value));
                final mid = at.round();
                return Stack(
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    for (final off in const [-3, 3, -2, 2, -1, 1, 0]) _tile(mid + off, at, hero, fan),
                  ],
                );
              },
            ),
          ),
        ),
      );
}

Future<void> showImportSheet(
  BuildContext context, {
  required VoidCallback onFile,
  required VoidCallback onPaste,
  required VoidCallback onAsk,
}) =>
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ImportSheet(onFile: onFile, onPaste: onPaste, onAsk: onAsk),
    );

class _ImportSheet extends StatelessWidget {
  const _ImportSheet({required this.onFile, required this.onPaste, required this.onAsk});

  final VoidCallback onFile;
  final VoidCallback onPaste;
  final VoidCallback onAsk;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final height = MediaQuery.sizeOf(context).height;
    final low = height < 620 || MediaQuery.textScalerOf(context).scale(1) > 1.3;
    void go(VoidCallback then) {
      Navigator.of(context).pop();
      then();
    }

    final head = [
      const ImportCarousel(),
      const SizedBox(height: 14),
      SheetTitle(t.importFromApp),
      const SizedBox(height: 8),
      Text(t.importAppsHint,
          textAlign: TextAlign.center,
          style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4)),
      const SizedBox(height: 16),
    ];
    final file = PrimaryButton(label: t.chooseFile, onTap: () => go(onFile));
    return Container(
      constraints: BoxConstraints(maxHeight: height * 0.88),
      padding: sheetPad(context),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 18),
          if (!low) ...head,
          Flexible(
            child: SheetScroll(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (low) ...head,
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: ColoredBox(
                      color: gc.bgRaised2,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Column(children: [for (final s in importSources) _row(gc, s)]),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GhostButton(label: t.hevyPasteRow, icon: PhosphorIconsRegular.clipboardText, onTap: () => go(onPaste)),
                  const SizedBox(height: 4),
                  Pressable(
                    scale: 0.98,
                    onTap: () => go(onAsk),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 46),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(PhosphorIconsRegular.githubLogo, size: 15, color: gc.accent),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(t.importAskApp,
                              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent)),
                        ),
                      ]),
                    ),
                  ),
                  if (low) file,
                ],
              ),
            ),
          ),
          if (!low) ...[const SizedBox(height: 12), file],
        ],
      ),
    );
  }

  Widget _row(GymColors gc, ImportSource s) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        child: LayoutBuilder(
          builder: (context, box) => Row(children: [
            ImportTile(s, size: 34),
            const SizedBox(width: 12),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: box.maxWidth * 0.5),
              child: Text(s.name, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(s.files.isEmpty ? t.importOtherCsv : s.files,
                  textAlign: TextAlign.end,
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
            ),
          ]),
        ),
      );
}

class ImportCard extends StatelessWidget {
  const ImportCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: t.importCardTitle,
      child: Pressable(
        scale: 0.97,
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(24)),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppMarquee(),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.importCardTitle,
                              style: AppTheme.f(20,
                                  weight: FontWeight.w800, color: gc.text, letterSpacing: -0.4, height: 1.15)),
                          const SizedBox(height: 4),
                          Text(t.importCardBody,
                              style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                      child: Icon(PhosphorIconsBold.arrowRight, size: 17, color: gc.text),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppMarquee extends StatefulWidget {
  const AppMarquee({super.key});

  @override
  State<AppMarquee> createState() => _AppMarqueeState();
}

class _AppMarqueeState extends State<AppMarquee> with SingleTickerProviderStateMixin {
  static const _tile = 58.0;
  static const _gap = 14.0;

  final _apps = importSources;
  double get _period => (_tile + _gap) * _apps.length;

  late final AnimationController _ctrl =
      AnimationController(vsync: this, duration: Duration(milliseconds: 1900 * _apps.length));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _ctrl.stop();
    } else if (!_ctrl.isAnimating) {
      _ctrl.repeat();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strip = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var round = 0; round < 3; round++)
          for (final s in _apps)
            Padding(
              padding: const EdgeInsets.only(right: _gap),
              child: ImportTile(s, size: _tile),
            ),
      ],
    );
    return RepaintBoundary(
      child: SizedBox(
        height: _tile,
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (r) => const LinearGradient(
            colors: [Color(0x00000000), Color(0xFF000000), Color(0xFF000000), Color(0x00000000)],
            stops: [0, 0.2, 0.8, 1],
          ).createShader(r),
          child: ClipRect(
            child: LayoutBuilder(
              builder: (context, box) => OverflowBox(
                alignment: Alignment.centerLeft,
                maxWidth: double.infinity,
                child: AnimatedBuilder(
                  animation: _ctrl,
                  child: RepaintBoundary(child: Ltr(child: strip)),
                  builder: (context, child) => Transform.translate(
                    offset: Offset((box.maxWidth - _tile) / 2 - (1 + _ctrl.value) * _period, 0),
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
