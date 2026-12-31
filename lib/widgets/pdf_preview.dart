import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/file_share.dart';
import '../services/plan_pdf.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

Future<void> showPdfPreview(BuildContext context, Future<PdfDraft> Function() make) =>
    Navigator.of(context, rootNavigator: true).push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 320),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, _, _) => PdfPreview(make: make),
      transitionsBuilder: (context, animation, _, child) {
        final curve = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
        final still = MediaQuery.disableAnimationsOf(context);
        return FadeTransition(
          opacity: curve,
          child: still
              ? child
              : SlideTransition(
                  position: Tween(begin: const Offset(0, 0.06), end: Offset.zero).animate(curve),
                  child: child,
                ),
        );
      },
    ));

class PdfPreview extends StatefulWidget {
  const PdfPreview({super.key, required this.make});

  final Future<PdfDraft> Function() make;

  @override
  State<PdfPreview> createState() => _PdfPreviewState();
}

class _PdfPreviewState extends State<PdfPreview> {
  final _view = TransformationController();
  final _page = ValueNotifier(0);
  PdfDraft? _draft;
  bool _failed = false;
  bool _busy = false;
  double _step = 1;
  double _head = 0;
  double _middle = 0;

  static const _gap = 14.0;

  @override
  void initState() {
    super.initState();
    _view.addListener(_track);
    _load();
  }

  Future<void> _load() async {
    try {
      final draft = await widget.make();
      if (!mounted) return draft.dispose();
      setState(() => _draft = draft);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  void _track() {
    final draft = _draft;
    if (draft == null) return;
    final y = _view.toScene(Offset(0, _middle)).dy - _head;
    _page.value = (y / _step).floor().clamp(0, draft.pages - 1);
  }

  @override
  void dispose() {
    _view.dispose();
    _page.dispose();
    _draft?.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function(PdfDraft draft, Uint8List bytes) act) async {
    final draft = _draft;
    if (draft == null || _busy) return;
    HapticFeedback.mediumImpact();
    setState(() => _busy = true);
    try {
      final bytes = await draft.bytes();
      if (mounted) await act(draft, bytes);
    } catch (_) {
      if (mounted) showNotchToast(context, t.pdfFailed, icon: PhosphorIconsRegular.warning, accent: context.gc.danger);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _share() => _run((draft, bytes) =>
      shareFile(draft.name, bytes, mime: 'application/pdf', subject: draft.title));

  void _save() => _run((draft, bytes) async {
        final saved = await saveFileAs(draft.name, bytes, mime: 'application/pdf');
        if (!saved || !mounted) return;
        showNotchToast(context, t.pdfSaved, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
      });

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final draft = _draft;
    final pad = MediaQuery.paddingOf(context);
    return Material(
      color: gc.bg,
      child: Column(children: [
        Padding(
          padding: EdgeInsets.fromLTRB(20, pad.top + 12, 20, 10),
          child: Row(children: [
            RoundAction(
              size: 40,
              label: MaterialLocalizations.of(context).closeButtonTooltip,
              onTap: () => Navigator.of(context).pop(),
              child: Icon(PhosphorIconsRegular.x, size: 17, color: gc.text),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(draft?.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text, height: 1.25)),
            ),
            if (draft != null) ...[
              const SizedBox(width: 12),
              ValueListenableBuilder<int>(
                valueListenable: _page,
                builder: (_, page, _) => Text('${page + 1} / ${draft.pages}',
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
              ),
            ],
          ]),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: _failed
                ? Center(child: Text(t.pdfFailed, style: AppTheme.s(13.5, color: gc.textSecondary)))
                : draft == null
                    ? Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.textTertiary),
                        ),
                      )
                    : _pages(gc, draft),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 14 + pad.bottom),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 160),
            opacity: draft == null || _busy ? 0.5 : 1,
            child: Row(children: [
              Expanded(
                child: PrimaryButton(
                    label: titleCase(t.save), height: 52, bg: gc.bgRaised2, fg: gc.text, onTap: _save),
              ),
              const SizedBox(width: 10),
              Expanded(child: PrimaryButton(label: titleCase(t.share), height: 52, onTap: _share)),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _pages(GymColors gc, PdfDraft draft) => LayoutBuilder(builder: (context, box) {
        final wide = (box.maxWidth - 32).clamp(120.0, 720.0);
        final tall = wide * PdfDraft.pageSize.height / PdfDraft.pageSize.width;
        final total = draft.pages * (tall + _gap) - _gap;
        _step = tall + _gap;
        _middle = box.maxHeight / 2;
        _head = total < box.maxHeight ? (box.maxHeight - total) / 2 : 8;
        final height = total < box.maxHeight ? box.maxHeight : total + 16;
        return _EdgeFade(
          child: InteractiveViewer.builder(
            transformationController: _view,
            minScale: 1,
            maxScale: 5,
            builder: (context, quad) {
              final top = quad.point0.y, bottom = quad.point2.y;
              return SizedBox(
                width: box.maxWidth,
                height: height,
                child: Stack(children: [
                  for (var i = 0; i < draft.pages; i++)
                    if (_head + (i + 1) * _step >= top - tall && _head + i * _step <= bottom + tall)
                      Positioned(
                        key: ValueKey(i),
                        left: (box.maxWidth - wide) / 2,
                        top: _head + i * _step,
                        width: wide,
                        height: tall,
                        child: Semantics(
                          image: true,
                          label: '${draft.title} · ${i + 1} / ${draft.pages}',
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: CustomPaint(painter: _PagePainter(draft, i)),
                          ),
                        ),
                      ),
                ]),
              );
            },
          ),
        );
      });
}

class _EdgeFade extends StatelessWidget {
  const _EdgeFade({required this.child});

  final Widget child;
  static const fade = 18.0;

  @override
  Widget build(BuildContext context) => ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) {
          final edge = (fade / rect.height).clamp(0.0, 0.5);
          return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: const [Color(0x00FFFFFF), Colors.white, Colors.white, Color(0x00FFFFFF)],
            stops: [0, edge, 1 - edge, 1],
          ).createShader(rect);
        },
        child: child,
      );
}

class _PagePainter extends CustomPainter {
  const _PagePainter(this.draft, this.page);

  final PdfDraft draft;
  final int page;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / PdfDraft.pageSize.width);
    draft.paint(canvas, page);
  }

  @override
  bool shouldRepaint(_PagePainter old) => old.draft != draft || old.page != page;
}
