import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../services/gallery.dart';
import '../services/instagram_story.dart';
import '../services/video_export.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icon_sheet.dart' show FadedStrip;
import '../widgets/color_pick_sheet.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/route_view.dart';
import '../widgets/body_map.dart';
import '../widgets/share_looks.dart';
import '../widgets/ui_kit.dart';

Future<void> showStickerEditor(BuildContext context, LoggedSession session, {int prs = 0}) =>
    Navigator.of(context).push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 340),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (_, _, _) => StickerEditor(session: session, prs: prs),
      transitionsBuilder: (_, animation, _, child) {
        final a = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, 0.04), end: Offset.zero).animate(a),
            child: child,
          ),
        );
      },
    ));

class StickerEditor extends StatefulWidget {
  const StickerEditor({super.key, required this.session, this.prs = 0});

  final LoggedSession session;
  final int prs;

  @override
  State<StickerEditor> createState() => _StickerEditorState();
}

class _StickerEditorState extends State<StickerEditor> with SingleTickerProviderStateMixin {
  static const _base = 360.0;
  static const _fps = 30;

  late final _motion = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (kShareMotionSeconds * 1000).round()),
    value: 1,
  );
  bool _animated = false;
  RouteMotion _routeMotion = RouteMotion.draw;
  double? _progress;

  final _canvas = GlobalKey();
  final _close = GlobalKey();
  File? _photo;
  bool _instagram = false;
  bool _streak = false;
  bool _date = true;
  static const _maxLayers = 3;
  static const _snap = 0.022;
  final _layers = [_Layer(0, const Offset(0.5, 0.68))];
  int _on = 0;
  int _swatch = 0;
  Color? _custom;
  double _startScale = 1;
  double _startTurn = 0;
  Offset _drag = Offset.zero;
  bool _snapX = false;
  bool _snapY = false;
  bool _ring = false;
  Timer? _ringOff;
  bool _busy = false;
  (String, String)? _lastVideo;
  bool _glide = false;
  Timer? _glideOff;

  _Layer get _layer => _layers[_on];
  int get _layout => _layer.look;

  void _showRing() {
    _ringOff?.cancel();
    _ring = true;
    _ringOff = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _ring = false);
    });
  }

  int? _hit(Offset global) {
    for (var i = _layers.length - 1; i >= 0; i--) {
      final box = _layers[i].key.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      if ((Offset.zero & box.size).inflate(14).contains(box.globalToLocal(global))) return i;
    }
    return null;
  }

  void _select(int i) {
    if (i == _on) return;
    HapticFeedback.selectionClick();
    _on = i;
  }

  void _glideNow() {
    _glideOff?.cancel();
    _glide = true;
    _glideOff = Timer(const Duration(milliseconds: 520), () {
      if (mounted) setState(() => _glide = false);
    });
  }

  void _arrange() {
    final order = [..._layers]..sort((a, b) => a.pos.dy.compareTo(b.pos.dy));
    final slots = switch (order.length) {
      1 => const [0.68],
      2 => const [0.3, 0.72],
      _ => const [0.2, 0.5, 0.8],
    };
    final size = switch (order.length) {
      1 => 1.0,
      2 => 0.72,
      _ => 0.52,
    };
    for (final (k, l) in order.indexed) {
      l.pos = Offset(0.5, slots[k]);
      l.scale = size;
    }
  }

  void _addLayer() {
    if (_layers.length >= _maxLayers) return;
    HapticFeedback.selectionClick();
    final look = _layout;
    final top = _layers.any((l) => l.pos.dy > 0.5);
    final fresh = _Layer(look, Offset(0.5, top ? 0 : 1));
    setState(() {
      _glideNow();
      _layers.add(fresh);
      _arrange();
      _on = _layers.length - 1;
    });
    final size = fresh.scale;
    fresh.scale = 0.12;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        fresh.scale = size;
        _showRing();
      });
    });
    _play();
  }

  void _removeLayer() {
    if (_layers.length < 2) return;
    HapticFeedback.selectionClick();
    setState(() {
      _glideNow();
      _layers.removeAt(_on);
      _arrange();
      _on = _layers.length - 1;
      _showRing();
    });
  }

  Color _colorOf(GymColors gc) {
    final all = _swatches(gc);
    return _swatch < all.length ? all[_swatch] : (_custom ?? all.first);
  }

  Future<void> _pickCustom(GymColors gc) async {
    final picked = await askColor(context, _custom ?? _colorOf(gc));
    if (picked == null || !mounted) return;
    setState(() {
      _custom = picked;
      _swatch = _swatches(gc).length;
    });
  }

  List<Color> _swatches(GymColors gc) => [
        Colors.white,
        const Color(0xFF111111),
        gc.accent,
        gc.brass,
        gc.sage,
        const Color(0xFFE8E1D7),
      ];

  @override
  void initState() {
    super.initState();
    instagramInstalled().then((on) {
      if (on && mounted) setState(() => _instagram = true);
    });
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final shot = await ImagePicker()
          .pickImage(source: source, maxWidth: 2160, maxHeight: 3840, imageQuality: 92);
      if (shot == null || !mounted) return;
      setState(() => _photo = File(shot.path));
    } catch (_) {}
  }

  @override
  void dispose() {
    _ringOff?.cancel();
    _glideOff?.cancel();
    _motion.dispose();
    super.dispose();
  }

  bool get _canAnimate =>
      !_streak && _layers.any((l) => shareLookMoves(widget.session, l.look)) && videoExportAvailable;

  bool get _video => _animated && _canAnimate;

  void _play() {
    if (!_video || (MediaQuery.maybeDisableAnimationsOf(context) ?? false)) {
      _motion.value = 1;
      return;
    }
    _motion.forward(from: 0);
  }

  void _pickLook(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      _layer.look = i;
      if (_layers.length > 1) _showRing();
      if (!_streak && shareLookMoves(widget.session, i)) _animated = true;
    });
    _play();
  }

  Future<String> _renderVideo() async {
    await WidgetsBinding.instance.endOfFrame;
    final boundary = _canvas.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) throw StateError('render');
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/gymmane-${DateTime.now().millisecondsSinceEpoch}.mp4';
    final ratio = 1080 / boundary.size.width;
    final frames = (kShareVideoSeconds * _fps).round();
    _motion.stop();
    VideoWriter? writer;
    try {
      for (var i = 0; i < frames; i++) {
        _motion.value = math.min(1.0, i / _fps / kShareMotionSeconds);
        await WidgetsBinding.instance.endOfFrame;
        final image = await boundary.toImage(pixelRatio: ratio);
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        final stride = image.width;
        final w = image.width & ~1, h = image.height & ~1;
        image.dispose();
        if (data == null) throw StateError('frame');
        writer ??= await VideoWriter.start(path, width: w, height: h, fps: _fps);
        await writer.frame(data.buffer.asUint8List(), stride);
        if (mounted) setState(() => _progress = (i + 1) / frames);
      }
      return await writer!.finish();
    } catch (_) {
      await writer?.cancel();
      rethrow;
    } finally {
      _motion.value = 1;
    }
  }

  String get _videoKey => [
        _photo?.path,
        _streak,
        _date,
        _routeMotion,
        _swatch,
        _custom?.toARGB32(),
        Theme.of(context).brightness,
        for (final l in _layers) '${l.look}:${l.pos}:${l.scale}:${l.turn}',
      ].join('|');

  Future<String> _videoFile() async {
    final key = _videoKey;
    final last = _lastVideo;
    if (last != null && last.$1 == key && File(last.$2).existsSync()) return last.$2;
    final path = await _renderVideo();
    _lastVideo = (key, path);
    return path;
  }

  Future<void> _runVideo(Future<void> Function(String path) job) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _progress = 0;
    });
    try {
      await job(await _videoFile());
    } catch (_) {
      if (mounted) {
        showNotchToast(context, t.shareFailed, icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _progress = null;
        });
      }
    }
  }

  Future<Uint8List?> _render() async {
    await WidgetsBinding.instance.endOfFrame;
    final boundary = _canvas.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 1080 / boundary.size.width);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data?.buffer.asUint8List();
  }

  Future<void> _run(Future<void> Function(Uint8List png) job) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final png = await _render();
      if (png == null) throw StateError('render');
      await job(png);
    } catch (_) {
      if (mounted) {
        showNotchToast(context, t.shareFailed,
            icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<Uint8List?> _renderStickers() async {
    await WidgetsBinding.instance.endOfFrame;
    final boundary = _canvas.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    Rect? box;
    for (final l in _layers) {
      final part = l.key.currentContext?.findRenderObject() as RenderBox?;
      if (part == null || !part.hasSize) continue;
      for (final corner in [Offset.zero, part.size.topRight(Offset.zero), part.size.bottomLeft(Offset.zero), part.size.bottomRight(Offset.zero)]) {
        final at = boundary.globalToLocal(part.localToGlobal(corner));
        box = box == null ? Rect.fromPoints(at, at) : box.expandToInclude(Rect.fromPoints(at, at));
      }
    }
    if (box == null) return null;
    box = box.inflate(12).intersect(Offset.zero & boundary.size);
    final ratio = 1080 / boundary.size.width;
    final whole = await boundary.toImage(pixelRatio: ratio);
    final src = Rect.fromLTRB(box.left * ratio, box.top * ratio, box.right * ratio, box.bottom * ratio);
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(whole, src, Offset.zero & src.size, Paint());
    final cut = await recorder.endRecording().toImage(src.width.round(), src.height.round());
    whole.dispose();
    final data = await cut.toByteData(format: ui.ImageByteFormat.png);
    cut.dispose();
    return data?.buffer.asUint8List();
  }

  Future<void> _story() async {
    if (_video) {
      return _runVideo((path) async {
        if (!await shareInstagramStory(null, background: File(path))) throw StateError('story');
      });
    }
    if (_busy) return;
    setState(() => _busy = true);
    var ok = false;
    try {
      if (_photo != null) {
        final png = await _render();
        if (png != null) {
          final dir = await getTemporaryDirectory();
          final file = File('${dir.path}/gymmane-story.png');
          await file.writeAsBytes(png, flush: true);
          ok = await shareInstagramStory(null, background: file);
        }
      } else {
        final png = await _renderStickers();
        if (png != null) {
          ok = await shareInstagramStory(png, top: const Color(0xFF1C1A19), bottom: const Color(0xFF0E0E0E));
        }
      }
    } catch (_) {
      ok = false;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok) showNotchToast(context, t.shareFailed, icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
  }

  Future<void> _share() => _video
      ? _runVideo((path) => SharePlus.instance.share(
          ShareParams(files: [XFile(path, mimeType: 'video/mp4')], subject: 'GymMane')))
      : _run((png) async {
        final dir = await getTemporaryDirectory();
        final file = File('${dir.path}/gymmane-sticker.png');
        await file.writeAsBytes(png, flush: true);
        await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], subject: 'GymMane'));
      });

  Future<void> _save() => _video
      ? _runVideo((path) async {
          final ok = await saveVideoToGallery(path, 'gymmane-${DateTime.now().millisecondsSinceEpoch}.mp4');
          if (!ok) throw StateError('save');
          HapticFeedback.lightImpact();
          if (mounted) {
            showNotchToast(context, t.stickerVideoSaved, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
          }
        })
      : _run((png) async {
          final ok = await saveImageToGallery(png, 'gymmane-${DateTime.now().millisecondsSinceEpoch}.png');
          if (!ok) throw StateError('save');
          HapticFeedback.lightImpact();
          if (mounted) {
            showNotchToast(context, t.stickerSaved,
                icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
          }
        });

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final color = _colorOf(gc);
    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(children: [
                RoundAction(
                  label: MaterialLocalizations.of(context).closeButtonLabel,
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(PhosphorIconsRegular.x, size: 18, color: gc.text),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(t.stickerHint,
                      maxLines: 2,
                      style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.3)),
                ),
              ]),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 10, 24, 12),
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 9 / 16,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Stack(fit: StackFit.expand, children: [
                        LayoutBuilder(builder: (context, c) => _stage(gc, c.biggest, color)),
                        if (_progress != null) _making(gc),
                      ]),
                    ),
                  ),
                ),
              ),
            ),
            _controls(gc),
          ],
        ),
      ),
    );
  }

  Widget _stage(GymColors gc, Size size, Color color) {
    final unit = size.width / _base;
    final guide = Colors.white.withValues(alpha: 0.55);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) {
        final close = _close.currentContext?.findRenderObject() as RenderBox?;
        if (close != null && close.hasSize) {
          final area = MatrixUtils.transformRect(close.getTransformTo(null), Offset.zero & close.size).inflate(10);
          if (area.contains(d.globalPosition)) {
            _removeLayer();
            return;
          }
        }
        final hit = _hit(d.globalPosition);
        if (hit == null || _layers.length < 2) return;
        setState(() {
          _select(hit);
          _showRing();
        });
      },
      onScaleStart: (d) {
        final hit = _hit(d.focalPoint);
        if (hit != null) _select(hit);
        _startScale = _layer.scale;
        _startTurn = _layer.turn;
        _drag = _layer.pos;
        if (_layers.length > 1) setState(_showRing);
      },
      onScaleUpdate: (d) => setState(() {
        _drag = Offset(
          (_drag.dx + d.focalPointDelta.dx / size.width).clamp(0.0, 1.0),
          (_drag.dy + d.focalPointDelta.dy / size.height).clamp(0.0, 1.0),
        );
        final x = (_drag.dx - 0.5).abs() < _snap;
        final y = (_drag.dy - 0.5).abs() < _snap;
        if ((x && !_snapX) || (y && !_snapY)) HapticFeedback.selectionClick();
        _snapX = x;
        _snapY = y;
        _layer.pos = Offset(x ? 0.5 : _drag.dx, y ? 0.5 : _drag.dy);
        if (d.pointerCount > 1) {
          _layer.scale = (_startScale * d.scale).clamp(0.45, 2.6);
          final turn = _startTurn + d.rotation;
          _layer.turn = turn.abs() < 0.05 ? 0 : turn;
        }
        if (_layers.length > 1) _showRing();
      }),
      onScaleEnd: (_) => setState(() {
        _snapX = false;
        _snapY = false;
      }),
      onDoubleTap: () => setState(() => _layer.turn = 0),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (_photo == null) CustomPaint(painter: _Checker(gc.bgRaised, gc.bgRaised2)),
          RepaintBoundary(
            key: _canvas,
            child: MediaQuery.withNoTextScaling(
              child: Stack(
              fit: StackFit.expand,
              children: [
                if (_photo != null)
                  Image.file(_photo!, fit: BoxFit.cover)
                else if (_video)
                  const ColoredBox(color: Color(0xFF0E0E0E)),
                for (final (i, l) in _layers.indexed)
                  AnimatedPositioned(
                    key: ObjectKey(l),
                    duration: _glide ? const Duration(milliseconds: 460) : Duration.zero,
                    curve: Curves.easeOutCubic,
                    left: l.pos.dx * size.width,
                    top: l.pos.dy * size.height,
                    child: FractionalTranslation(
                      translation: const Offset(-0.5, -0.5),
                      child: Transform.rotate(
                        angle: l.turn,
                        child: AnimatedScale(
                          duration: _glide ? const Duration(milliseconds: 460) : Duration.zero,
                          curve: Curves.easeOutBack,
                          scale: l.scale * unit,
                          child: Stack(clipBehavior: Clip.none, children: [
                            KeyedSubtree(
                              key: l.key,
                              child: AnimatedBuilder(
                                animation: _motion,
                                builder: (_, _) => _Sticker(
                                  session: widget.session,
                                  prs: widget.prs,
                                  streak: _streak,
                                  layout: l.look,
                                  showDate: _date && i == 0,
                                  mark: i == 0,
                                  color: color,
                                  progress: _video && shareLookMoves(widget.session, l.look) ? _motion.value : 1,
                                  motion: _routeMotion,
                                ),
                              ),
                            ),
                            if (!_busy)
                            Positioned(
                              left: -12,
                              top: -12,
                              right: -12,
                              bottom: -12,
                              child: IgnorePointer(
                                child: AnimatedOpacity(
                                  opacity: i == _on && _ring ? 1 : 0,
                                  duration: const Duration(milliseconds: 220),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                          color: Colors.black.withValues(alpha: 0.28), width: 3 / (l.scale * unit)),
                                    ),
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(color: Colors.white, width: 1.3 / (l.scale * unit)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (!_busy && i == _on && _layers.length > 1)
                              Positioned(
                                top: -12 - 13 / (l.scale * unit),
                                right: -12 - 13 / (l.scale * unit),
                                child: Semantics(
                                  button: true,
                                  label: t.delete,
                                  onTap: _removeLayer,
                                  child: IgnorePointer(
                                    child: Container(
                                      key: _close,
                                      width: 26 / (l.scale * unit),
                                      height: 26 / (l.scale * unit),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 6 / (l.scale * unit)),
                                        ],
                                      ),
                                      child: Icon(PhosphorIconsBold.x, size: 13 / (l.scale * unit), color: const Color(0xFF111111)),
                                    ),
                                  ),
                                ),
                              ),
                          ]),
                        ),
                      ),
                    ),
                  ),
              ],
            )),
          ),
          if (_snapX)
            Align(child: IgnorePointer(child: SizedBox(width: 1, height: double.infinity, child: ColoredBox(color: guide)))),
          if (_snapY)
            Align(child: IgnorePointer(child: SizedBox(height: 1, width: double.infinity, child: ColoredBox(color: guide)))),
          if (!_busy && _layers.length < _maxLayers)
            Positioned(
              top: 10,
              right: 10,
              child: Pressable(
                onTap: _addLayer,
                child: Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(PhosphorIconsBold.plus, size: 14, color: Colors.white),
                    const SizedBox(width: 6),
                    Text(t.stickerAdd, style: AppTheme.f(12, weight: FontWeight.w700, color: Colors.white)),
                  ]),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _controls(GymColors gc) {
    final swatches = _swatches(gc);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: sheetDecoration(gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            _chip(gc, PhosphorIconsRegular.image, t.stickerGallery, false, () => _pick(ImageSource.gallery)),
            const SizedBox(width: 8),
            _chip(gc, PhosphorIconsRegular.camera, t.stickerCamera, false, () => _pick(ImageSource.camera)),
            const SizedBox(width: 8),
            _chip(gc, PhosphorIconsRegular.checkerboard, t.stickerNoPhoto, _photo == null,
                () => setState(() => _photo = null)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            SegToggle([
              SegOption(t.stickerWorkout, !_streak, () => setState(() => _streak = false)),
              SegOption(t.stickerStreak, _streak, () => setState(() {
                    _streak = true;
                    for (final l in _layers) {
                      if (l.look >= kShareClassic) l.look = 0;
                    }
                  })),
            ]),
            const Spacer(),
            if (_canAnimate) ...[
              Pill(
                label: t.stickerAnimated,
                bg: _animated ? gc.emberSoft : gc.bgRaised2,
                fg: _animated ? gc.text : gc.textTertiary,
                fontSize: 12,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _animated = !_animated);
                  _play();
                },
              ),
              const SizedBox(width: 6),
            ],
            Pill(
              label: t.stickerDate,
              bg: _date ? gc.emberSoft : gc.bgRaised2,
              fg: _date ? gc.text : gc.textTertiary,
              fontSize: 12,
              onTap: () => setState(() => _date = !_date),
            ),
          ]),
          if (_video && shareLookTakesMotion(widget.session, _layer.look)) ...[
            const SizedBox(height: 10),
            Row(children: [
              SegToggle([
                for (final (m, label) in [
                  (RouteMotion.draw, t.stickerMotionDraw),
                  (RouteMotion.comet, t.stickerMotionComet),
                  (RouteMotion.rise, t.routeLook3d),
                ])
                  SegOption(label, _routeMotion == m, () {
                    HapticFeedback.selectionClick();
                    setState(() => _routeMotion = m);
                    _play();
                  }),
              ]),
            ]),
          ],
          const SizedBox(height: 10),
          _looks(gc),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final (i, c) in swatches.indexed)
                Pressable(
                  onTap: () => setState(() => _swatch = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 34,
                    height: 34,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: i == _swatch ? gc.text : Colors.transparent, width: 2),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(color: gc.border),
                      ),
                    ),
                  ),
                ),
              Pressable(
                onTap: () => _pickCustom(gc),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 34,
                  height: 34,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _swatch == swatches.length ? gc.text : Colors.transparent, width: 2),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const SweepGradient(colors: [
                        Color(0xFFFF5A5A), Color(0xFFFFC94A), Color(0xFF6BE38A), Color(0xFF4AC8FF), Color(0xFF8A6BFF), Color(0xFFFF5AC8), Color(0xFFFF5A5A),
                      ]),
                      border: Border.all(color: gc.border),
                    ),
                    child: Center(
                      child: _custom == null
                          ? Icon(PhosphorIconsBold.plus, size: 12, color: Colors.white)
                          : Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: _custom,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 1.5),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: _instagram
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(end: 10),
                      child: RoundAction(
                        label: t.shareInstagramStory,
                        size: 52,
                        onTap: _story,
                        child: Icon(PhosphorIconsRegular.instagramLogo, size: 24, color: context.gc.text),
                      ),
                    )
                  : const SizedBox(height: 52),
            ),
            Expanded(
              child: PrimaryButton(
                label: t.save,
                height: 52,
                bg: gc.bgRaised2,
                fg: gc.text,
                onTap: _save,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: PrimaryButton(label: t.share, height: 52, onTap: _share)),
          ]),
        ],
      ),
    );
  }

  Widget _chip(GymColors gc, IconData icon, String label, bool on, VoidCallback onTap) => Expanded(
        child: Pressable(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: on ? gc.emberSoft : gc.bgRaised2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 16, color: on ? gc.text : gc.textSecondary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w700, color: on ? gc.text : gc.textSecondary)),
              ),
            ]),
          ),
        ),
      );

  Widget _making(GymColors gc) => ColoredBox(
        color: Colors.black.withValues(alpha: 0.55),
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(
              width: 46,
              height: 46,
              child: CircularProgressIndicator(
                value: _progress,
                strokeWidth: 3,
                color: Colors.white,
                backgroundColor: Colors.white.withValues(alpha: 0.2),
              ),
            ),
            const SizedBox(height: 12),
            Text(t.stickerMakingVideo, style: AppTheme.f(13, weight: FontWeight.w700, color: Colors.white)),
            const SizedBox(height: 2),
            Text('${((_progress ?? 0) * 100).round()} %',
                style: AppTheme.f(12, weight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.7))
                    .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
          ]),
        ),
      );

  Widget _looks(GymColors gc) {
    final count = _streak ? kShareClassic : shareLookCount(widget.session);
    final color = _colorOf(gc);
    final shown = color.computeLuminance() < 0.08 ? Colors.white : color;
    return SizedBox(
      height: 76,
      child: FadedStrip(
        gap: 8,
        itemCount: count,
        itemBuilder: (context, at) {
          final i = at;
          final on = i == _layout;
          return Semantics(
            button: true,
            selected: on,
            child: Pressable(
              onTap: () => _pickLook(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 58,
                height: 76,
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: gc.bgRaised2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: on ? gc.text : Colors.transparent, width: 1.6),
                ),
                child: ExcludeSemantics(
                  child: Stack(clipBehavior: Clip.none, children: [
                    Positioned.fill(
                      child: FittedBox(
                        child: _Sticker(
                          session: widget.session,
                          prs: widget.prs,
                          streak: _streak,
                          layout: i,
                          showDate: _date,
                          color: shown,
                        ),
                      ),
                    ),
                    if (!_streak && shareLookMoves(widget.session, i))
                      Positioned(
                        right: -3,
                        top: -3,
                        child: Container(
                          width: 15,
                          height: 15,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: gc.text, shape: BoxShape.circle),
                          child: Icon(PhosphorIconsFill.play, size: 8, color: gc.bg),
                        ),
                      ),
                  ]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Sticker extends StatelessWidget {
  const _Sticker({
    required this.session,
    required this.prs,
    required this.streak,
    required this.layout,
    required this.showDate,
    required this.color,
    this.mark = true,
    this.progress = 1,
    this.motion = RouteMotion.draw,
  });

  final LoggedSession session;
  final int prs;
  final bool streak;
  final int layout;
  final bool showDate;
  final Color color;
  final bool mark;
  final double progress;
  final RouteMotion motion;

  bool get _light => color.computeLuminance() > 0.5;

  List<Shadow> get _shadow =>
      _light ? const [Shadow(color: Color(0x59000000), blurRadius: 12, offset: Offset(0, 1))] : const [];

  TextStyle _s(double size, FontWeight w, {double alpha = 1, double spacing = 0, double height = 1.05}) =>
      AppTheme.f(size, weight: w, color: color.withValues(alpha: alpha), letterSpacing: spacing, height: height)
          .copyWith(shadows: _shadow, fontFeatures: const [ui.FontFeature.tabularFigures()]);

  String get _dateLine {
    final d = session.date;
    return '${t.longDate(d)} · ${DateFormat.Hm(intlLocale).format(d)}';
  }

  String get _duration => durationClock(session.durationSec);
  String get _volume => fit.volumeLabel(session.volume);
  String get _sets => '${session.setCount}';

  String get _heading {
    final h = ShareFacts.of(session, prs).title.trim();
    return h.isEmpty ? t.stickerWorkout : h;
  }

  Map<String, double> get _muscles => ShareFacts.of(session, prs).muscles;

  bool get _hasBody => _muscles.isNotEmpty;

  static const _widths = [230.0, 300.0, 260.0, 280.0, 280.0, 320.0];

  @override
  Widget build(BuildContext context) {
    if (!streak && layout >= kShareClassic) {
      final gc = context.gc;
      final warm = color.toARGB32() == gc.accent.toARGB32() || color.toARGB32() == gc.brass.toARGB32();
      final line = fit.routeColor != null ? Color(fit.routeColor!) : (warm ? Colors.white : const Color(0xFFFF4A2B));
      return Column(mainAxisSize: MainAxisSize.min, children: [
        ShareLook(
          facts: ShareFacts.of(session, prs),
          look: layout,
          color: color,
          line: line,
          showDate: showDate,
          at: progress,
          motion: motion,
        ),
        if (mark) ...[
          const SizedBox(height: 14),
          Opacity(opacity: shareStep(progress, 0.7, 0.95), child: _mark(size: 10)),
        ],
      ]);
    }
    return SizedBox(
      width: fit.routesOn && session.route != null && !streak
          ? _routeWidths[layout.clamp(0, 5)]
          : !streak && layout == 0 && _hasBody
              ? 330
              : _widths[layout.clamp(0, 5)],
      child: streak ? _streakBody() : _workoutBody(),
    );
  }

  Color _brand(GymColors gc) {
    if (!_light) return Color.lerp(gc.accent, Colors.black, 0.45)!;
    final warm = color.toARGB32() == gc.accent.toARGB32() || color.toARGB32() == gc.brass.toARGB32();
    return warm ? Colors.white : gc.accent;
  }

  Widget _mark({double size = 12}) => !mark
      ? const SizedBox.shrink()
      : Builder(builder: (context) {
        final brand = _brand(context.gc);
        return Row(mainAxisSize: MainAxisSize.min, children: [
          Image.asset(
            'assets/img/runner.png',
            height: size + 5,
            color: brand,
            colorBlendMode: BlendMode.srcIn,
          ),
          const SizedBox(width: 5),
          Text('GymMane', style: _s(size, FontWeight.w900, spacing: 0.2).copyWith(color: brand)),
        ]);
      });

  Widget _kicker(String text) =>
      Text(text.toUpperCase(), style: _s(10.5, FontWeight.w800, alpha: 0.75, spacing: 2.2));

  Widget _title({TextAlign align = TextAlign.left, double size = 19}) => Text(_heading.toUpperCase(),
      textAlign: align,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: _s(size, FontWeight.w900, spacing: 0.3, height: 1.08));

  Widget _body(double height) => SizedBox(
        width: height / kBodyAspect,
        height: height,
        child: CustomPaint(painter: ShareBodyPainter(muscles: _muscles, color: color, progress: progress)),
      );

  Widget _date({TextAlign align = TextAlign.left}) =>
      Text(_dateLine, textAlign: align, style: _s(12, FontWeight.w600, alpha: 0.75, height: 1.2));

  Widget _stat(String label, String value, {double size = 30}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(), style: _s(9.5, FontWeight.w700, alpha: 0.7, spacing: 1.5)),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value, maxLines: 1, style: _s(size, FontWeight.w900)),
          ),
        ],
      );

  Widget _panel(Widget child) => Container(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: (_light ? Colors.black : Colors.white).withValues(alpha: 0.34),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withValues(alpha: 0.18)),
        ),
        child: child,
      );

  Widget _prs({TextAlign align = TextAlign.left}) =>
      Text(t.prCount(prs), textAlign: align, style: _s(12, FontWeight.w800, alpha: 0.9));

  static const _routeWidths = [330.0, 280.0, 260.0, 220.0, 250.0, 330.0];

  Widget _route(double width, {double? maxHeight, double stroke = 2.4}) {
    final shape = RouteShape.of(session.route!);
    final style = width < 80 && fit.routeStyle == 1 ? 0 : fit.routeStyle;
    return SizedBox(
      width: width,
      height: routeStickerHeight(shape, style, width, maxHeight ?? width * 1.1),
      child: CustomPaint(painter: routeStickerPainter(shape, style, color, stroke: stroke, light: _light)),
    );
  }

  Widget _cell(String label, String value, {double size = 18, CrossAxisAlignment align = CrossAxisAlignment.start}) =>
      Column(crossAxisAlignment: align, mainAxisSize: MainAxisSize.min, children: [
        Text(label, maxLines: 1, style: _s(10.5, FontWeight.w600, alpha: 0.82, height: 1.15)),
        const SizedBox(height: 2),
        Ltr(child: Text(value, maxLines: 1, style: _s(size, FontWeight.w700, height: 1.1))),
      ]);

  Widget _grid(List<(String, String)> items, {double size = 18, double gap = 12}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var row = 0; row < items.length; row += 2) ...[
            if (row > 0) SizedBox(height: gap),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (var i = row; i < row + 2; i++)
                Expanded(child: i < items.length ? _cell(items[i].$1, items[i].$2, size: size) : const SizedBox.shrink()),
            ]),
          ],
        ],
      );

  Widget _routeBody() {
    final stats = RouteStats.of(session);
    final distance = '${stats.distance} ${stats.unit}';
    final all = [for (final c in stats.grid()) c.$1 == t.routeMoving ? (sentenceCase(t.timeCaps), c.$2) : c];
    final width = _routeWidths[layout.clamp(0, 5)];
    final dateLine = showDate ? [const SizedBox(height: 10), _date()] : const <Widget>[];
    switch (layout) {
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _route(width, maxHeight: 180),
          const SizedBox(height: 16),
          _grid(all.take(4).toList()),
          ...dateLine,
          const SizedBox(height: 12),
          _mark(size: 11),
        ]);
      case 2:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          _route(width * 0.72, maxHeight: 170),
          const SizedBox(height: 14),
          Ltr(child: FittedBox(child: Text(distance, style: _s(54, FontWeight.w800, height: 1, spacing: -1)))),
          const SizedBox(height: 6),
          Ltr(child: Text('${stats.time}   ${stats.pace}', style: _s(14, FontWeight.w600, alpha: 0.85))),
          if (showDate) ...[const SizedBox(height: 8), _date(align: TextAlign.center)],
          const SizedBox(height: 12),
          _mark(size: 11),
        ]);
      case 3:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          for (final (i, (label, value)) in [all.first, (stats.paceLabel, stats.pace), (sentenceCase(t.timeCaps), stats.time)].indexed) ...[
            if (i > 0) const SizedBox(height: 14),
            _cell(label, value, size: 30, align: CrossAxisAlignment.center),
          ],
          if (showDate) ...[const SizedBox(height: 14), _date(align: TextAlign.center)],
          const SizedBox(height: 14),
          _mark(size: 11),
        ]);
      case 4:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          _route(width, maxHeight: 290, stroke: 2.8),
          const SizedBox(height: 12),
          _mark(size: 11),
        ]);
      case 5:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            _route(58, maxHeight: 58, stroke: 1.8),
            const SizedBox(width: 14),
            Expanded(child: _cell(all.first.$1, all.first.$2, size: 17)),
            Expanded(child: _cell(stats.paceLabel, stats.pace.split(' ').first, size: 17)),
            Expanded(child: _cell(sentenceCase(t.timeCaps), stats.time, size: 17)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _mark(size: 10),
            if (showDate) ...[
              const SizedBox(width: 10),
              Flexible(child: Text(_dateLine, maxLines: 1, overflow: TextOverflow.ellipsis, style: _s(10.5, FontWeight.w600, alpha: 0.7))),
            ],
          ]),
        ]);
      default:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            Expanded(child: _grid(all.take(6).toList(), size: 17, gap: 14)),
            const SizedBox(width: 14),
            _route(width * 0.5, maxHeight: 200),
          ]),
          ...dateLine,
          const SizedBox(height: 12),
          _mark(size: 11),
        ]);
    }
  }

  Widget _workoutBody() {
    if (fit.routesOn && session.route != null) return _routeBody();
    switch (layout) {
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _title(size: 17),
          if (showDate) ...[const SizedBox(height: 3), _date()],
          const SizedBox(height: 14),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: _stat(t.duration, _duration, size: 24)),
            Expanded(child: _stat(t.volume, _volume, size: 24)),
            Expanded(child: _stat(t.setsCaps, _sets, size: 24)),
          ]),
          if (prs > 0) ...[const SizedBox(height: 10), _prs()],
          const SizedBox(height: 14),
          _mark(),
        ]);
      case 2:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          _title(align: TextAlign.center, size: 16),
          if (showDate) ...[const SizedBox(height: 3), _date(align: TextAlign.center)],
          const SizedBox(height: 6),
          FittedBox(child: Text(_volume, style: _s(64, FontWeight.w900, height: 1))),
          const SizedBox(height: 6),
          Text('$_duration  ·  $_sets ${t.setsCaps.toLowerCase()}', style: _s(15, FontWeight.w700, alpha: 0.85)),
          if (prs > 0) ...[const SizedBox(height: 6), _prs(align: TextAlign.center)],
          const SizedBox(height: 14),
          _mark(),
        ]);
      case 3:
        return _panel(Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: _title(size: 16)),
            const SizedBox(width: 10),
            Padding(padding: const EdgeInsets.only(top: 2), child: _mark(size: 11)),
          ]),
          if (showDate) ...[const SizedBox(height: 4), _date()],
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _stat(t.duration, _duration, size: 26)),
            Expanded(child: _stat(t.volume, _volume, size: 26)),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _stat(t.setsCaps, _sets, size: 26)),
            Expanded(child: _stat(t.exercises, '${session.exercises.length}', size: 26)),
          ]),
          if (prs > 0) ...[const SizedBox(height: 12), _prs()],
        ]));
      case 4:
        final shown = session.exercises.take(5).toList();
        final more = session.exercises.length - shown.length;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _title(size: 17),
          if (showDate) ...[const SizedBox(height: 3), _date()],
          const SizedBox(height: 12),
          for (final e in shown) ...[
            Ltr(child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Expanded(
                child: Text(t.catalogName(e.id, e.name),
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: _s(14, FontWeight.w800, height: 1.2)),
              ),
              const SizedBox(width: 10),
              Text(_best(e), style: _s(12.5, FontWeight.w700, alpha: 0.8)),
            ])),
            const SizedBox(height: 7),
          ],
          if (more > 0) ...[
            Text('+$more', style: _s(12, FontWeight.w700, alpha: 0.7)),
            const SizedBox(height: 7),
          ],
          Container(height: 1, color: color.withValues(alpha: 0.3)),
          const SizedBox(height: 9),
          Text('$_duration  ·  $_volume  ·  $_sets ${t.setsCaps.toLowerCase()}',
              style: _s(12.5, FontWeight.w800, alpha: 0.9)),
          const SizedBox(height: 12),
          _mark(),
        ]);
      case 5:
        final sep = Container(width: 1, height: 30, color: color.withValues(alpha: 0.35));
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            _mark(size: 11),
            if (showDate) ...[
              const SizedBox(width: 10),
              Flexible(child: Text(_dateLine, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: _s(11, FontWeight.w600, alpha: 0.7))),
            ],
          ]),
          const SizedBox(height: 8),
          Text(_heading.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: _s(15, FontWeight.w900, spacing: 0.3)),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: _stat(t.duration, _duration, size: 21)),
            sep,
            const SizedBox(width: 12),
            Expanded(child: _stat(t.volume, _volume, size: 21)),
            sep,
            const SizedBox(width: 12),
            Expanded(child: _stat(t.setsCaps, _sets, size: 21)),
          ]),
        ]);
      default:
        final stats = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _stat(t.duration, _duration, size: 34),
          const SizedBox(height: 12),
          _stat(t.volume, _volume, size: 34),
          const SizedBox(height: 12),
          _stat(t.setsCaps, _sets, size: 34),
        ]);
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _title(size: 21),
          if (showDate) ...[const SizedBox(height: 4), _date()],
          const SizedBox(height: 16),
          if (_hasBody)
            Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(
                child: FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: stats),
              ),
              const SizedBox(width: 12),
              _body(160),
            ])
          else
            stats,
          if (prs > 0) ...[const SizedBox(height: 12), _prs()],
          const SizedBox(height: 16),
          _mark(),
        ]);
    }
  }

  String _best(LoggedExercise e) {
    final sets = e.workingSets.isEmpty ? e.sets : e.workingSets;
    if (sets.isEmpty) return '';
    final top = sets.reduce((a, b) => a.weight * (a.reps + 1) >= b.weight * (b.reps + 1) ? a : b);
    if (top.weight > 0 && top.reps > 0 && (top.km ?? 0) <= 0) return ltr('${fit.weightLabel(top.weight)} × ${top.reps}');
    return fit.loggedSetLabel(top);
  }

  Widget _streakBody() {
    final start = fit.weekStartDate;
    final trained = <int>{};
    for (final s in fit.sessions) {
      final d = daysBetween(start, s.dayKey);
      if (d >= 0 && d < 7) trained.add(d);
    }
    final todayIdx = daysBetween(start, todayDate());
    final days = fit.currentStreak;

    Widget week({double dot = 20, double gap = 4}) => Row(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < 7; i++)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: gap),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: dot,
                  height: dot,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: trained.contains(i) ? color : Colors.transparent,
                    border: Border.all(color: color.withValues(alpha: i == todayIdx ? 0.95 : 0.4), width: 1.6),
                  ),
                ),
                const SizedBox(height: 5),
                Text(t.weekdayInitial(shiftDays(start, i).weekday).toUpperCase(),
                    style: _s(9.5, FontWeight.w700, alpha: 0.7)),
              ]),
            ),
        ]);

    Widget big(double size) => Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(PhosphorIconsFill.fire, size: size * 0.7, color: color, shadows: _shadow),
            const SizedBox(width: 6),
            Text('$days', style: _s(size, FontWeight.w900, height: 1)),
          ],
        );

    final label = Text(t.shareStreakLabel, style: _s(10.5, FontWeight.w800, alpha: 0.75, spacing: 1.4));
    final weekCount = _stat(t.stickerWeek, '${trained.length}/7', size: 22);

    switch (layout) {
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _kicker(t.stickerStreak),
          if (showDate) ...[const SizedBox(height: 3), _date()],
          const SizedBox(height: 10),
          Row(children: [
            big(46),
            const SizedBox(width: 12),
            Expanded(child: label),
          ]),
          const SizedBox(height: 14),
          week(),
          const SizedBox(height: 14),
          _mark(),
        ]);
      case 2:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          _kicker(t.stickerStreak),
          if (showDate) ...[const SizedBox(height: 3), _date(align: TextAlign.center)],
          const SizedBox(height: 8),
          Icon(PhosphorIconsFill.fire, size: 46, color: color, shadows: _shadow),
          Text('$days', style: _s(96, FontWeight.w900, height: 1)),
          label,
          const SizedBox(height: 16),
          _mark(),
        ]);
      case 3:
        return _panel(Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Expanded(child: _kicker(t.stickerStreak)),
            _mark(size: 11),
          ]),
          if (showDate) ...[const SizedBox(height: 4), _date()],
          const SizedBox(height: 12),
          big(50),
          const SizedBox(height: 2),
          label,
          const SizedBox(height: 14),
          week(dot: 18, gap: 3.5),
        ]));
      case 4:
        return Column(mainAxisSize: MainAxisSize.min, children: [
          _kicker(t.stickerWeek),
          if (showDate) ...[const SizedBox(height: 3), _date(align: TextAlign.center)],
          const SizedBox(height: 14),
          week(dot: 26, gap: 5),
          const SizedBox(height: 14),
          Text(firstUp(t.streakDays(days)), style: _s(13, FontWeight.w800, alpha: 0.9)),
          const SizedBox(height: 14),
          _mark(),
        ]);
      case 5:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            _mark(size: 11),
            if (showDate) ...[
              const SizedBox(width: 10),
              Flexible(child: Text(t.longDate(session.dayKey), maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: _s(11, FontWeight.w600, alpha: 0.7))),
            ],
          ]),
          const SizedBox(height: 10),
          Row(children: [
            big(30),
            const SizedBox(width: 10),
            Flexible(child: label),
            const SizedBox(width: 12),
            Container(width: 1, height: 26, color: color.withValues(alpha: 0.35)),
            const SizedBox(width: 12),
            weekCount,
          ]),
        ]);
      default:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          _kicker(t.stickerStreak),
          if (showDate) ...[const SizedBox(height: 3), _date()],
          const SizedBox(height: 12),
          big(64),
          const SizedBox(height: 2),
          label,
          const SizedBox(height: 16),
          week(dot: 18, gap: 3),
          const SizedBox(height: 16),
          _mark(),
        ]);
    }
  }
}

String durationClock(int sec) {
  final h = sec ~/ 3600, m = (sec % 3600) ~/ 60, s = sec % 60;
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}

class _Checker extends CustomPainter {
  _Checker(this.a, this.b);

  final Color a, b;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = a);
    final p = Paint()..color = b;
    const cell = 14.0;
    for (var y = 0; y * cell < size.height; y++) {
      for (var x = (y % 2); x * cell < size.width; x += 2) {
        canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), p);
      }
    }
  }

  @override
  bool shouldRepaint(_Checker old) => old.a != a || old.b != b;
}

class _Layer {
  _Layer(this.look, this.pos);

  int look;
  Offset pos;
  double scale = 1;
  double turn = 0;
  final key = GlobalKey();
}
