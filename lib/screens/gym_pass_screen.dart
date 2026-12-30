import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/gym_pass.dart';
import '../services/media_store.dart';
import '../services/pass_scan.dart';
import '../services/screen_awake.dart';
import '../services/quick_tiles.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/gym_pass_card.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/photo_crop.dart';
import '../widgets/routine_folder.dart';
import '../widgets/sheet_page.dart';
import '../widgets/ui_kit.dart';

class GymPassScreen extends StatelessWidget {
  const GymPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final passes = fit.gymPasses;
    return RiseScope(
      id: 'passes',
      once: false,
      child: SheetPage(
        title: t.gymPass,
        eyebrow: t.profile,
        onBack: fit.backFromGymPasses,
        actions: [
          RoundAction(
            onTap: () => addGymPass(context),
            label: t.gymPassAdd,
            child: Icon(PhosphorIconsRegular.plus, size: 17, color: gc.text),
          ),
        ],
        children: [
          if (passes.isEmpty)
            Rise(index: 0, child: GymPassEmpty(onTap: () => addGymPass(context)))
          else
            for (final (i, p) in passes.indexed) ...[
              if (i > 0) const SizedBox(height: 18),
              Rise(
                index: i,
                child: Pressable(
                  scale: 0.98,
                  onTap: () => showGymPass(context, p),
                  onLongPress: () => _menu(context, p, i),
                  child: GymPassCard(pass: p),
                ),
              ),
              const SizedBox(height: 10),
              Row(children: [
                const SizedBox(width: 4),
                Expanded(
                  child: Text(passFormatLabel(p.format).toUpperCase(),
                      style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
                ),
                Pressable(
                  scale: 0.92,
                  onTap: () => _menu(context, p, i),
                  child: Container(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(15)),
                    child: Icon(PhosphorIconsBold.dotsThree, size: 16, color: gc.text),
                  ),
                ),
              ]),
            ],
          const SizedBox(height: 26),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(PhosphorIconsRegular.lockSimple, size: 13, color: gc.textTertiary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(t.gymPassPrivate,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
            ),
          ]),
        ],
      ),
    );
  }

  void _menu(BuildContext context, GymPass p, int i) {
    final gc = context.gc;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(p.name, subtitle: passFormatLabel(p.format)),
            const SizedBox(height: 14),
            OptionGroup([
              OptionItem(t.gymPassShow, icon: PhosphorIconsRegular.qrCode, onTap: () {
                Navigator.pop(sheet);
                showGymPass(context, p);
              }),
              OptionItem(t.gymPassEdit, icon: PhosphorIconsRegular.pencilSimple, onTap: () {
                Navigator.pop(sheet);
                editGymPass(context, pass: p);
              }),
              if (i > 0)
                OptionItem(t.moveUp, icon: PhosphorIconsRegular.arrowUp, onTap: () {
                  Navigator.pop(sheet);
                  fit.moveGymPass(i, i - 1);
                }),
              if (i < fit.gymPasses.length - 1)
                OptionItem(t.moveDown, icon: PhosphorIconsRegular.arrowDown, onTap: () {
                  Navigator.pop(sheet);
                  fit.moveGymPass(i, i + 1);
                }),
              OptionItem(t.delete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
                Navigator.pop(sheet);
                final undo = fit.removeGymPass(p.id);
                if (undo == null) return;
                showNotchToast(context, t.gymPassDeleted,
                    subtitle: p.name, icon: PhosphorIconsFill.trash, accent: gc.warn, action: t.undo, onTap: undo);
              }),
            ]),
          ],
        ),
      ),
    );
  }
}

class GymPassEmpty extends StatelessWidget {
  const GymPassEmpty({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      scale: 0.98,
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: kPassRatio,
        child: CustomPaint(
          painter: _DashedCard(gc.text.withValues(alpha: 0.18)),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: LayoutBuilder(
              builder: (context, box) => FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: box.maxWidth,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(color: gc.text.withValues(alpha: 0.09), shape: BoxShape.circle),
                child: Icon(PhosphorIconsRegular.qrCode, size: 22, color: gc.text),
              ),
              const SizedBox(height: 14),
              Text(t.gymPassAdd, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
              const SizedBox(height: 4),
              Text(t.gymPassEmpty,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedCard extends CustomPainter {
  const _DashedCard(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width * 0.06;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(r)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (final m in path.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 12) {
        canvas.drawPath(m.extractPath(d, d + 6), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedCard old) => old.color != color;
}

Future<void> showGymPass(BuildContext context, GymPass pass) async {
  fit.useGymPass(pass.id);
  HapticFeedback.lightImpact();
  ScreenAwake.bright(true);
  ScreenAwake.keepOn(true);
  await Navigator.of(context).push(PageRouteBuilder<void>(
    opaque: false,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 360),
    reverseTransitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (_, animation, _) => _PassView(pass: pass, animation: animation),
  ));
  ScreenAwake.bright(false);
  if (!fit.screenStaysOn) ScreenAwake.keepOn(false);
}

class _PassSpot extends ChangeNotifier {
  _PassSpot(this._at);

  static const magnet = 14.0;

  double _at;
  double up = 0;
  double down = 0;

  double get at => _at;
  set at(double v) {
    if (v == _at) return;
    _at = v;
    notifyListeners();
  }

  double get pixels => _at < 0 ? _at * up : _at * down;

  void drag(double dy) {
    final to = pixels + dy;
    final room = to < 0 ? up : down;
    at = room <= 0 ? 0 : (to / room).clamp(-1.0, 1.0);
  }
}

class _PassLayout extends FlowDelegate {
  _PassLayout(this.spot) : super(repaint: spot);

  final _PassSpot spot;

  static const _gap = 22.0;
  static const _fade = 24.0;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) => constraints.loosen();

  @override
  void paintChildren(FlowPaintingContext context) {
    final box = context.size;
    final card = context.getChildSize(0)!;
    final name = context.getChildSize(1)!;
    final hint = context.getChildSize(3)!;
    final low = math.max(0.0, box.height - card.height);
    final block = name.height + _gap + card.height + _gap + hint.height;
    final rest = (math.max(0.0, (box.height - block) / 2) + name.height + _gap).clamp(0.0, low);
    spot
      ..up = rest
      ..down = low - rest;
    final top = rest + spot.pixels;
    final bottom = top + card.height;

    void put(int i, double y, double seen) {
      if (seen <= 0) return;
      final x = (box.width - context.getChildSize(i)!.width) / 2;
      context.paintChild(i, transform: Matrix4.translationValues(x, y, 0), opacity: seen);
    }

    double fits(double room) => (room / _fade + 1).clamp(0.0, 1.0);

    final above = fits(top - name.height - _gap);
    final under = bottom + _gap + (name.height + 14) * (1 - above);
    put(1, top - _gap - name.height, above);
    put(2, bottom + _gap, 1 - above);
    put(3, under, fits(box.height - under - hint.height));
    put(0, top, 1);
  }

  @override
  bool shouldRepaint(_PassLayout old) => old.spot != spot;
}

class _PassView extends StatefulWidget {
  const _PassView({required this.pass, required this.animation});

  final GymPass pass;
  final Animation<double> animation;

  @override
  State<_PassView> createState() => _PassViewState();
}

class _PassViewState extends State<_PassView> with SingleTickerProviderStateMixin {
  late final _spot = _PassSpot(widget.pass.spot);
  late final AnimationController _settle;
  late final _movable = widget.pass.spot == 0;
  double _from = 0;

  @override
  void initState() {
    super.initState();
    _settle = AnimationController(vsync: this, duration: const Duration(milliseconds: 220))
      ..addListener(() => _spot.at = _from * (1 - Curves.easeOutCubic.transform(_settle.value)));
  }

  @override
  void dispose() {
    _settle.dispose();
    _spot.dispose();
    super.dispose();
  }

  void _drop() {
    final home = _spot.pixels.abs() < _PassSpot.magnet;
    if (home && _spot.at != 0) {
      _from = _spot.at;
      HapticFeedback.selectionClick();
      _settle.forward(from: 0);
    }
    fit.placeGymPass(widget.pass.id, home ? 0 : _spot.at);
  }

  Widget _name(GymColors gc) => Column(mainAxisSize: MainAxisSize.min, children: [
        Text(widget.pass.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.4)),
        const SizedBox(height: 4),
        Text(widget.pass.member.isNotEmpty ? widget.pass.member : fit.displayName,
            style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
      ]);

  Widget _hint(GymColors gc, IconData icon, String text) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: gc.textTertiary),
        const SizedBox(width: 6),
        Flexible(
          child: Text(text,
              textAlign: TextAlign.center,
              style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
        ),
      ]);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final pass = widget.pass;
    final size = MediaQuery.sizeOf(context);
    final side = math.min(size.width - 64, size.height * 0.6).clamp(0.0, 360.0);
    return Material(
      type: MaterialType.transparency,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(context).pop(),
        onVerticalDragStart: (_) => _settle.stop(),
        onVerticalDragUpdate: (d) => _spot.drag(d.delta.dy),
        onVerticalDragEnd: (_) => _drop(),
        onVerticalDragCancel: _drop,
        child: AnimatedBuilder(
          animation: widget.animation,
          builder: (context, child) {
            final v = Curves.easeOutCubic.transform(widget.animation.value);
            return ColoredBox(
              color: Color.lerp(Colors.transparent, gc.bg, v)!,
              child: Opacity(
                opacity: v,
                child: Transform.translate(offset: Offset(0, 30 * (1 - v)), child: child),
              ),
            );
          },
          child: SafeArea(
            minimum: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Flow(
              clipBehavior: Clip.none,
              delegate: _PassLayout(_spot),
              children: [
                Container(
                  key: const ValueKey('pass-code'),
                  width: side,
                  padding: EdgeInsets.all(pass.photo ? 14 : pass.square ? 22 : 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(color: passHue(pass.hue).withValues(alpha: 0.25), blurRadius: 60, spreadRadius: 4),
                    ],
                  ),
                  child: SizedBox(
                    height: pass.photo ? side * 0.66 : pass.square ? side - 44 : side * 0.5,
                    child: PassCode(code: pass.code, format: pass.format),
                  ),
                ),
                _name(gc),
                ExcludeSemantics(child: _name(gc)),
                Column(mainAxisSize: MainAxisSize.min, children: [
                  _hint(gc, PhosphorIconsRegular.sun, t.gymPassShowHint),
                  if (_movable) ...[
                    const SizedBox(height: 8),
                    _hint(gc, PhosphorIconsRegular.arrowsVertical, t.gymPassMoveHint),
                  ],
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> addGymPass(BuildContext context) async {
  final gc = context.gc;
  final how = await showAppSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheet) {
      Widget row(IconData icon, String title, String hint, String value) => Pressable(
            scale: 0.98,
            onTap: () => Navigator.pop(sheet, value),
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(18)),
              child: Row(children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: gc.text.withValues(alpha: 0.09), shape: BoxShape.circle),
                  child: Icon(icon, size: 19, color: gc.text),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                    const SizedBox(height: 2),
                    Text(hint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                  ]),
                ),
                Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
              ]),
            ),
          );
      return Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.gymPassAdd, subtitle: t.gymPassPrivate),
            const SizedBox(height: 16),
            row(PhosphorIconsRegular.camera, t.gymPassScan, t.gymPassScanHint, 'camera'),
            row(PhosphorIconsRegular.image, t.gymPassPhoto, t.gymPassPhotoHint, 'photo'),
            row(PhosphorIconsRegular.keyboard, t.gymPassType, t.gymPassTypeHint, 'type'),
            row(PhosphorIconsRegular.frameCorners, t.gymPassPicture, t.gymPassPictureHint, 'picture'),
          ],
        ),
      );
    },
  );
  if (how == null || !context.mounted) return;
  if (how == 'type') return editGymPass(context, typing: true);
  void openWith(String name) {
    if (context.mounted) editGymPass(context, code: name, format: PassFormat.photo);
  }

  if (how == 'picture') {
    final source = await pickPhotoFor(context);
    if (source == null || !context.mounted) return;
    final name = await pickPassPicture(context, source);
    if (name != null) openWith(name);
    return;
  }
  final code = await _readCode(context, how == 'camera' ? ImageSource.camera : ImageSource.gallery,
      onPicture: openWith);
  if (code == null || !context.mounted) return;
  await editGymPass(context, code: code);
}

Future<String?> pickPassPicture(BuildContext context, ImageSource source) async {
  final XFile? shot;
  try {
    shot = await ImagePicker().pickImage(source: source, requestFullMetadata: false);
  } catch (_) {
    return null;
  }
  if (shot == null || !context.mounted) return null;
  return _cropPassPicture(context, shot.path);
}

Future<String?> _cropPassPicture(BuildContext context, String path) async {
  final png = await showPhotoCrop(context, path, title: t.cropTitle, hint: t.cropHint);
  if (png == null) return null;
  return MediaStore.saveBytes('pass', 'png', png);
}

Future<String?> _readCode(BuildContext context, ImageSource source, {void Function(String name)? onPicture}) async {
  final XFile? shot;
  try {
    shot = await ImagePicker().pickImage(source: source, requestFullMetadata: false);
  } catch (_) {
    return null;
  }
  if (shot == null || !context.mounted) return null;
  final gc = context.gc;
  showNotchToast(context, t.gymPassReading, icon: PhosphorIconsRegular.qrCode, accent: gc.accent);
  final code = await readQrFromFile(shot.path);
  if (!context.mounted) return null;
  if (code == null) {
    HapticFeedback.heavyImpact();
    final path = shot.path;
    showNotchToast(context, t.gymPassNotFound,
        icon: PhosphorIconsFill.warningCircle,
        accent: gc.warn,
        duration: onPicture == null ? null : const Duration(seconds: 6),
        action: onPicture == null ? null : t.gymPassUsePicture,
        onTap: onPicture == null
            ? null
            : () async {
                final name = await _cropPassPicture(context, path);
                if (name != null) onPicture(name);
              });
    return null;
  }
  HapticFeedback.mediumImpact();
  return code;
}

Future<void> editGymPass(BuildContext context,
        {GymPass? pass, String? code, PassFormat? format, bool typing = false}) =>
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _PassEditor(pass: pass, code: code, format: format, typing: typing),
    );

class _PassEditor extends StatefulWidget {
  const _PassEditor({this.pass, this.code, this.format, this.typing = false});

  final GymPass? pass;
  final String? code;
  final PassFormat? format;
  final bool typing;

  @override
  State<_PassEditor> createState() => _PassEditorState();
}

class _PassEditorState extends State<_PassEditor> {
  late final _name = TextEditingController(text: widget.pass?.name ?? t.gymPassDefaultName);
  late final _code = TextEditingController(text: widget.pass?.code ?? widget.code ?? '');
  late PassFormat _format =
      widget.pass?.format ?? widget.format ?? (widget.typing ? PassFormat.code128 : PassFormat.qr);
  late final String? _firstPicture = _format == PassFormat.photo ? _code.text : null;
  final Set<String> _newPictures = {};
  bool _saved = false;
  late int _hue = widget.pass?.hue ?? fit.gymPasses.length % kFolderHues.length;

  static const _formats = [
    PassFormat.qr,
    PassFormat.code128,
    PassFormat.ean13,
    PassFormat.code39,
  ];

  @override
  void initState() {
    super.initState();
    final first = _firstPicture;
    if (widget.pass == null && first != null) _newPictures.add(first);
  }

  @override
  void dispose() {
    final keep = _saved ? _code.text.trim() : (widget.pass?.code ?? '');
    for (final name in _newPictures) {
      if (name != keep) MediaStore.delete(name);
    }
    final first = _firstPicture;
    if (_saved && first != null && widget.pass != null && first != keep) MediaStore.delete(first);
    _name.dispose();
    _code.dispose();
    super.dispose();
  }

  bool get _photo => _format == PassFormat.photo;

  bool get _valid => passCodeValid(_format, _code.text.trim());

  GymPass get _draft => GymPass(
        id: widget.pass?.id ?? 'draft',
        name: _name.text.trim().isEmpty ? t.gymPassDefaultName : _name.text.trim(),
        code: _code.text.trim(),
        format: _format,
        hue: _hue,
        member: widget.pass?.member ?? '',
        spot: widget.pass?.spot ?? 0,
      );

  void _save() {
    if (!_valid) return;
    final d = _draft;
    if (widget.pass == null) {
      fit.addGymPass(name: d.name, code: d.code, format: d.format, hue: d.hue);
    } else {
      fit.updateGymPass(d);
    }
    _saved = true;
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
  }

  void _usePicture(String name) {
    if (!mounted) {
      MediaStore.delete(name);
      return;
    }
    _newPictures.add(name);
    setState(() {
      _code.text = name;
      _format = PassFormat.photo;
    });
  }

  Future<void> _rescan() async {
    final source = await pickPhotoFor(context);
    if (source == null || !mounted) return;
    if (_photo) {
      final name = await pickPassPicture(context, source);
      if (name != null) _usePicture(name);
      return;
    }
    final code = await _readCode(context, source, onPicture: _usePicture);
    if (code == null || !mounted) return;
    setState(() {
      _code.text = code;
      _format = PassFormat.qr;
    });
  }

  Widget _field(GymColors gc, TextEditingController c, String hint, {bool numeric = false}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
        child: TextField(
          controller: c,
          onChanged: (_) => setState(() {}),
          keyboardType: numeric ? TextInputType.visiblePassword : TextInputType.text,
          textCapitalization: numeric ? TextCapitalization.characters : TextCapitalization.words,
          cursorColor: gc.accent,
          style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, letterSpacing: numeric ? 1.2 : 0),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: AppTheme.f(15, weight: FontWeight.w600, color: gc.textTertiary),
          ),
        ),
      );

  Widget _label(GymColors gc, String text) => Padding(
        padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8, top: 18),
        child: Text(text.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final code = _code.text.trim();
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.92),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      decoration: sheetDecoration(gc),
      child: SheetScroll(
        padding: sheetPad(context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(widget.pass == null ? t.gymPassAdd : t.gymPassEdit),
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              child: KeyedSubtree(
                key: ValueKey(_valid),
                child: _valid
                    ? GymPassCard(pass: _draft, hero: false)
                    : AspectRatio(
                        aspectRatio: kPassRatio,
                        child: Container(
                          decoration: BoxDecoration(
                            color: gc.bgRaised2,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(24),
                          child: Text(code.isEmpty ? t.gymPassTypeHint : t.gymPassInvalid,
                              textAlign: TextAlign.center,
                              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
                        ),
                      ),
              ),
            ),
            _label(gc, t.gymPassName),
            _field(gc, _name, t.gymPassDefaultName),
            if (!_photo) ...[
            _label(gc, t.gymPassFormat),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final f in _formats)
                Pressable(
                  scale: 0.94,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _format = f);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: f == _format ? gc.ember : gc.bgRaised2,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(passFormatLabel(f),
                        style: AppTheme.f(12.5,
                            weight: FontWeight.w700, color: f == _format ? gc.onEmber : gc.textSecondary)),
                  ),
                ),
            ]),
            _label(gc, t.gymPassCode),
            _field(gc, _code, '0123456789', numeric: true),
            ],
            _label(gc, t.gymPassColor),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              for (var i = 0; i < kFolderHues.length; i++)
                Pressable(
                  scale: 0.88,
                  onTap: () => setState(() => _hue = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 38,
                    height: 38,
                    padding: EdgeInsets.all(i == _hue ? 4 : 0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: i == _hue ? gc.text : Colors.transparent, width: 2),
                    ),
                    child: DecoratedBox(decoration: BoxDecoration(color: kFolderHues[i], shape: BoxShape.circle)),
                  ),
                ),
            ]),
            const SizedBox(height: 14),
            Center(
              child: TextButton.icon(
                onPressed: _rescan,
                icon: Icon(_photo ? PhosphorIconsRegular.image : PhosphorIconsRegular.arrowsClockwise,
                    size: 15, color: gc.textSecondary),
                label: Text(_photo ? t.gymPassChangePicture : t.gymPassRescan,
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
              ),
            ),
            if (widget.pass != null && fit.gymPasses.length > 1 && QuickTiles.available) ...[
              const SizedBox(height: 8),
              AnimatedBuilder(
                animation: fit,
                builder: (context, _) {
                  final on = fit.quickPass?.id == widget.pass!.id;
                  return Semantics(
                    toggled: on,
                    child: Pressable(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        if (!on) fit.setQuickPass(widget.pass!.id);
                      },
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 58),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(20)),
                        child: Row(children: [
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(t.qsPassUse, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                              const SizedBox(height: 3),
                              Text(t.qsPassUseHint,
                                  style: AppTheme.f(11.5,
                                      weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                            ]),
                          ),
                          const SizedBox(width: 12),
                          TinySwitch(on: on),
                        ]),
                      ),
                    ),
                  );
                },
              ),
            ],
            const SizedBox(height: 18),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: _valid ? 1 : 0.4,
              child: PrimaryButton(label: t.save, onTap: _save),
            ),
          ],
        ),
      ),
    );
  }
}

Future<ImageSource?> pickPhotoFor(BuildContext context) => showAppSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        return Container(
          padding: sheetPad(sheet),
          decoration: sheetDecoration(gc),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 18),
              OptionGroup([
                OptionItem(t.gymPassScan,
                    icon: PhosphorIconsRegular.camera, onTap: () => Navigator.pop(sheet, ImageSource.camera)),
                OptionItem(t.gymPassPhoto,
                    icon: PhosphorIconsRegular.image, onTap: () => Navigator.pop(sheet, ImageSource.gallery)),
              ]),
            ],
          ),
        );
      },
    );

class GymPassCarousel extends StatefulWidget {
  const GymPassCarousel({super.key});

  @override
  State<GymPassCarousel> createState() => _GymPassCarouselState();
}

class _GymPassCarouselState extends State<GymPassCarousel> {
  late int _index = math.max(0, fit.gymPasses.indexWhere((p) => p.id == fit.lastPass?.id));
  late final PageController _pages = PageController(initialPage: _index, viewportFraction: 0.92);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final passes = fit.gymPasses;
    if (passes.length == 1) {
      return Pressable(
        scale: 0.98,
        onTap: () => showGymPass(context, passes.first),
        child: GymPassCard(pass: passes.first),
      );
    }
    final index = _index.clamp(0, passes.length - 1);
    return LayoutBuilder(builder: (context, box) {
      final height = (box.maxWidth * 0.92 - 10) / kPassRatio;
      return Column(children: [
        SizedBox(
          height: height,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: PageView.builder(
              controller: _pages,
              itemCount: passes.length,
              onPageChanged: (i) {
                HapticFeedback.selectionClick();
                setState(() => _index = i);
                fit.useGymPass(passes[i].id);
              },
              itemBuilder: (context, i) => AnimatedBuilder(
                animation: _pages,
                builder: (context, child) {
                  final page = _pages.hasClients && _pages.position.haveDimensions ? _pages.page! : index.toDouble();
                  final d = (page - i).abs().clamp(0.0, 1.0);
                  return Transform.scale(
                    scale: 1 - 0.07 * d,
                    child: Opacity(opacity: 1 - 0.45 * d, child: child),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Pressable(
                    scale: 0.98,
                    onTap: () => showGymPass(context, passes[i]),
                    child: GymPassCard(pass: passes[i], hero: false),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < passes.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == index ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == index ? gc.text : gc.text.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ]),
      ]);
    });
  }
}
