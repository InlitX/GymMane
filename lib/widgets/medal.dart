import 'dart:async';
import 'dart:io' as io;
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../catalog/awards.dart';
import '../catalog/medal_look.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_theme.dart';

const double _restTilt = 0.13;

class Medal extends StatelessWidget {
  const Medal({super.key, required this.id, required this.size, this.locked = false, this.decode});

  final AwardId id;
  final double size;
  final bool locked;
  final double? decode;

  static bool _warm = false;
  static bool paused = false;

  static void warm(BuildContext context, {double size = 74}) {
    if (_warm) return;
    _warm = true;
    final w = (size * MediaQuery.devicePixelRatioOf(context)).round();
    final config = createLocalImageConfiguration(context);
    final paths = [for (final id in AwardId.values) fit.hasAward(id) ? medalAsset(id) : medalOffAsset(id)];
    Future<void> load(String path) {
      final done = Completer<void>();
      final stream = ResizeImage(AssetImage(path), width: w).resolve(config);
      late final ImageStreamListener listener;
      void finish() {
        if (!done.isCompleted) done.complete();
        stream.removeListener(listener);
      }
      listener = ImageStreamListener((_, _) => finish(), onError: (_, _) => finish());
      stream.addListener(listener);
      return done.future;
    }
    Future<void> step(int i) async {
      if (i >= paths.length) return;
      if (paused) {
        await Future<void>.delayed(const Duration(milliseconds: 600));
        return step(i);
      }
      await Future.wait([for (final p in paths.skip(i).take(3)) load(p)]);
      await Future<void>.delayed(const Duration(milliseconds: 120));
      await step(i + 3);
    }
    Future<void>.delayed(const Duration(seconds: 3), () => step(0));
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      locked ? medalOffAsset(id) : medalAsset(id),
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      cacheWidth: ((decode ?? size) * MediaQuery.devicePixelRatioOf(context)).round(),
      gaplessPlayback: true,
    );
  }
}

Future<ui.Image> _assetImage(String path) async {
  final data = await rootBundle.load(path);
  final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
  final frame = await codec.getNextFrame();
  codec.dispose();
  return frame.image;
}

Future<ui.FragmentProgram>? _programOnce;

Future<ui.Image> _backImage(String? handle, String title, String? date) {
  const px = 448.0;
  const width = px * 0.66;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(const Rect.fromLTWH(0, 0, 6, 6), Paint()..color = const Color(0xFFFFFFFF));

  TextPainter paint(String text, double size, FontWeight weight, double spacing) => TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: AppTheme.round,
            fontSize: size,
            fontWeight: weight,
            letterSpacing: spacing,
            color: const Color(0xFFFFFFFF),
            height: 1.12,
          ),
        ),
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      )..layout(maxWidth: width);

  final lines = <(TextPainter, double)>[
    if (handle != null) (paint('@$handle', px * 0.055, FontWeight.w600, 0.5), px * 0.055),
    (paint(title.toUpperCase(), px * 0.072, FontWeight.w700, 1.6), px * 0.05),
    if (date != null) (paint(date, px * 0.062, FontWeight.w600, 0.2), px * 0.075),
    (paint('GYMMANE', px * 0.046, FontWeight.w700, 3.2), 0),
  ];

  var total = 0.0;
  for (final (tp, gap) in lines) {
    total += tp.height + gap;
  }
  var y = (px - total) / 2;
  for (final (tp, gap) in lines) {
    tp.paint(canvas, Offset((px - tp.width) / 2, y));
    y += tp.height + gap;
  }
  return recorder.endRecording().toImage(px.toInt(), px.toInt());
}

typedef _SpinParts = ({ui.FragmentProgram program, List<ui.Image> maps, ui.Image text});

void _drop(_SpinParts parts) {
  for (final m in parts.maps) {
    m.dispose();
  }
  parts.text.dispose();
}

const _keep = 4;
const _thumbSpan = 2.63;
const _view = 0.30;

final Map<AwardId, _SpinParts> _ready = {};
final Map<AwardId, Future<_SpinParts?>> _loading = {};
bool _shelfWarm = false;

_SpinParts _clone(_SpinParts parts) =>
    (program: parts.program, maps: [for (final m in parts.maps) m.clone()], text: parts.text.clone());

void _remember(AwardId id, _SpinParts parts) {
  final old = _ready.remove(id);
  if (old != null && old != parts) _drop(old);
  _ready[id] = parts;
  while (_ready.length > _keep) {
    _drop(_ready.remove(_ready.keys.first)!);
  }
}

_SpinParts? _cached(AwardId id) {
  final have = _ready.remove(id);
  if (have != null) _ready[id] = have;
  return have;
}

Future<_SpinParts?> _fetch(AwardId id) {
  final have = _cached(id);
  if (have != null) return Future.value(have);
  return _loading[id] ??= _partsFor(id).then<_SpinParts?>((parts) {
    _loading.remove(id);
    _remember(id, parts);
    return parts;
  }, onError: (Object _) {
    _loading.remove(id);
    return null;
  });
}

void warmMedalSpins(List<AwardId> ids) {
  if (_shelfWarm || ids.isEmpty) return;
  _shelfWarm = true;
  if (_underTest) return;
  Future<void>.delayed(const Duration(milliseconds: 1200), () async {
    for (final id in ids.take(_keep)) {
      await _fetch(id);
    }
  });
}

final bool _underTest = !kIsWeb && io.Platform.environment.containsKey('FLUTTER_TEST');

Future<ui.Image> _backFor(AwardId id) {
  final at = fit.awardWonAt(id);
  return _backImage(
    fit.hasOwnIdentity ? fit.profileHandle : null,
    awardName(id),
    at == null ? null : t.shortDateYear(at),
  );
}

Future<_SpinParts> _partsFor(AwardId id) async {
  final results = await Future.wait<Object>([
    _programOnce ??= ui.FragmentProgram.fromAsset('assets/shaders/medal3d.frag'),
    _backFor(id),
    for (final k in medal3dMaps) _assetImage(medal3dAsset(id, k)),
  ]);
  final parts = (
    program: results[0] as ui.FragmentProgram,
    maps: [for (final m in results.skip(2)) m as ui.Image],
    text: results[1] as ui.Image,
  );
  await _warmPipeline(parts);
  return parts;
}

bool _pipelineWarm = false;

Future<void> _warmPipeline(_SpinParts parts) async {
  if (_pipelineWarm) return;
  _pipelineWarm = true;
  final shader = parts.program.fragmentShader();
  final recorder = ui.PictureRecorder();
  const size = Size(4, 4);
  final pose = _Pose();
  _MedalPainter(
    shader: shader,
    parts: parts,
    ink: 0,
    span: 2.2,
    zoom: 1,
    pose: pose,
    locked: false,
  ).paint(Canvas(recorder), size);
  pose.dispose();
  final picture = recorder.endRecording();
  final image = await picture.toImage(4, 4);
  image.dispose();
  picture.dispose();
  shader.dispose();
}

Future<void> prepareMedalSpin(AwardId id) => _fetch(id);

class MedalSpin extends StatefulWidget {
  const MedalSpin({
    super.key,
    required this.id,
    required this.size,
    this.locked = false,
    this.spinIn = false,
    this.faceFront = false,
  });

  final AwardId id;
  final double size;
  final bool locked;
  final bool spinIn;
  final bool faceFront;

  @override
  State<MedalSpin> createState() => _MedalSpinState();
}

class _MedalSpinState extends State<MedalSpin> with SingleTickerProviderStateMixin {
  final _pose = _Pose();
  late final Ticker _ticker = createTicker(_tick);
  _SpinParts? _parts;
  ui.FragmentShader? _shader;
  Duration _last = Duration.zero;
  double _yaw = 0;
  double _yawVel = 0;
  double _tilt = _restTilt;
  double _tiltVel = 0;
  double _time = 0;
  bool _held = false;
  bool _landed = true;
  bool _touched = false;
  int _face = 0;

  @override
  void initState() {
    super.initState();
    if (widget.spinIn) {
      _yaw = -math.pi * 2;
      _yawVel = 13;
      _landed = false;
    }
    final ready = _cached(widget.id);
    if (ready != null) {
      _parts = _clone(ready);
      _shader = ready.program.fragmentShader();
    } else {
      _load();
    }
    _ticker.start();
  }

  Future<void> _load() async {
    try {
      final parts = await _fetch(widget.id);
      if (parts == null || !mounted) return;
      setState(() {
        _parts = _clone(parts);
        _shader = parts.program.fragmentShader();
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _ticker.dispose();
    _pose.dispose();
    _shader?.dispose();
    final parts = _parts;
    if (parts != null) _drop(parts);
    super.dispose();
  }

  double get _restAngle {
    final turn = widget.faceFront && !_touched ? 2 * math.pi : math.pi;
    return (_yaw / turn).roundToDouble() * turn;
  }

  double _spring(double x, double target, double vel, double stiffness, double damping, double dt) {
    return vel + (-(x - target) * stiffness - vel * damping) * dt;
  }

  void _tick(Duration now) {
    final dt = ((now - _last).inMicroseconds / 1e6).clamp(0.0, 0.04);
    _last = now;
    if (dt == 0) return;
    _time += dt;

    if (!_held) {
      if (_yawVel.abs() > 5.5) {
        _yaw += _yawVel * dt;
        _yawVel *= math.exp(-dt / 1.9);
      } else {
        final rest = _restAngle;
        _yawVel = _spring(_yaw, rest, _yawVel, 78, 11.5, dt);
        _yaw += _yawVel * dt;
        if (!_landed && (_yaw - rest).abs() < 0.045 && _yawVel.abs() < 0.9) {
          _landed = true;
          HapticFeedback.lightImpact();
        }
      }
      _tiltVel = _spring(_tilt, _restTilt, _tiltVel, 96, 13, dt);
      _tilt += _tiltVel * dt;
      _clickAtFace();
    }
    if (_atRest) {
      _yaw = _restAngle;
      _yawVel = 0;
      _tilt = _restTilt;
      _tiltVel = 0;
      _ticker.stop();
    }
    _pose.set(_yaw, _tilt, _time);
  }

  bool get _atRest {
    final rest = _restAngle;
    return !_held &&
        _yawVel.abs() < 0.02 &&
        (_yaw - rest).abs() < 0.002 &&
        _tiltVel.abs() < 0.02 &&
        (_tilt - _restTilt).abs() < 0.002;
  }

  void _wake() {
    if (!_ticker.isTicking) _ticker.start();
  }

  void _clickAtFace() {
    final face = (_yaw / math.pi).round();
    if (face == _face) return;
    _face = face;
    if (_yawVel.abs() > 1.6 && _yawVel.abs() < 13) HapticFeedback.selectionClick();
  }

  void _flip() {
    _wake();
    _touched = true;
    _landed = false;
    _yawVel = _yawVel.abs() < 1.5 ? 8.2 : _yawVel + 4.5;
  }

  @override
  Widget build(BuildContext context) {
    final parts = _parts;
    final shader = _shader;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _flip,
      onPanStart: (_) {
        _wake();
        _touched = true;
        _held = true;
        _yawVel = 0;
        _tiltVel = 0;
        _landed = false;
      },
      onPanUpdate: (d) {
        _yaw += d.delta.dx * 0.017;
        _tilt = (_tilt - d.delta.dy * 0.011).clamp(-0.55, 0.62);
        _pose.set(_yaw, _tilt, _time);
      },
      onPanEnd: (d) {
        _held = false;
        _yawVel = (d.velocity.pixelsPerSecond.dx * 0.016).clamp(-22.0, 22.0);
        _tiltVel = (-d.velocity.pixelsPerSecond.dy * 0.010).clamp(-9.0, 9.0);
      },
      child: SizedBox(
        width: widget.size * medal3dWidth(widget.id),
        height: widget.size,
        child: parts == null || shader == null
            ? OverflowBox(
                maxWidth: double.infinity,
                maxHeight: double.infinity,
                child: Medal(
                  id: widget.id,
                  size: widget.size * _thumbSpan / (2 * 3.6 * _view * medal3dZoom(widget.id)),
                  locked: widget.locked,
                  decode: 74,
                ),
              )
            : RepaintBoundary(
                child: CustomPaint(
                  painter: _MedalPainter(
                    shader: shader,
                    parts: parts,
                    ink: medalLook(widget.id).metal.ink,
                    span: medal3dSpan(widget.id),
                    zoom: medal3dZoom(widget.id),
                    pose: _pose,
                    locked: widget.locked,
                  ),
                ),
              ),
      ),
    );
  }
}

class _Pose extends ChangeNotifier {
  double yaw = 0;
  double tilt = _restTilt;
  double time = 0;

  void set(double y, double t, double tm) {
    yaw = y;
    tilt = t;
    time = tm;
    notifyListeners();
  }
}

class _MedalPainter extends CustomPainter {
  _MedalPainter({
    required this.shader,
    required this.parts,
    required this.ink,
    required this.span,
    required this.zoom,
    required this.pose,
    required this.locked,
  }) : super(repaint: pose);

  final ui.FragmentShader shader;
  final _SpinParts parts;
  final int ink;
  final double span;
  final double zoom;
  final _Pose pose;
  final bool locked;

  @override
  void paint(Canvas canvas, Size size) {
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, pose.yaw)
      ..setFloat(3, pose.tilt)
      ..setFloat(4, pose.time)
      ..setFloat(5, locked ? 1 : 0)
      ..setFloat(6, 1);
    var i = 7;
    for (final channel in [ink >> 16 & 255, ink >> 8 & 255, ink & 255]) {
      shader.setFloat(i++, math.pow(channel / 255, 2.2).toDouble());
    }
    shader
      ..setFloat(i, span)
      ..setFloat(i + 1, zoom);
    for (var k = 0; k < parts.maps.length; k++) {
      shader.setImageSampler(k, parts.maps[k], filterQuality: FilterQuality.low);
    }
    shader.setImageSampler(parts.maps.length, parts.text, filterQuality: FilterQuality.low);
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(_MedalPainter old) =>
      old.shader != shader || old.parts != parts || old.locked != locked;
}
