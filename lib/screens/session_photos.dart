import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../services/media_store.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/file_thumb.dart';
import '../widgets/photo_source_sheet.dart';
import '../widgets/ui_kit.dart';
import 'moments_screen.dart';

class SessionPhotos extends StatefulWidget {
  const SessionPhotos(this.session, {super.key, this.framed = true});

  final LoggedSession session;
  final bool framed;

  @override
  State<SessionPhotos> createState() => _SessionPhotosState();
}

class _SessionPhotosState extends State<SessionPhotos> {
  bool _busy = false;

  Future<void> _add() async {
    if (_busy) return;
    final source = await pickPhotoSource(context);
    if (source == null || !mounted) return;
    setState(() => _busy = true);
    await addMomentsFrom(source, date: widget.session.date);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) {
        final photos = fit.momentsOf(widget.session);
        final body = photos.isEmpty ? _empty(gc) : _strip(gc, photos);
        if (!widget.framed) return body;
        return SoftCard(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(PhosphorIconsFill.camera, size: 14, color: gc.accent),
              const SizedBox(width: 7),
              Expanded(
                child: Text(t.sessionPhotos.toUpperCase(),
                    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
              ),
              if (photos.isNotEmpty)
                Text('${photos.length}', style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary)),
            ]),
            const SizedBox(height: 12),
            body,
          ]),
        );
      },
    );
  }

  Widget _plus(GymColors gc, {double size = 26}) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: gc.text,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: _busy
            ? Padding(padding: const EdgeInsets.all(6), child: CircularProgressIndicator(strokeWidth: 2, color: gc.bg))
            : Icon(PhosphorIconsBold.plus, size: size * 0.5, color: gc.bg),
      );

  Widget _addTile(GymColors gc) => Pressable(
        onTap: _add,
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
          child: Center(child: _plus(gc, size: 30)),
        ),
      );

  Widget _paper(GymColors gc, double turn, {Widget? child}) {
    final dark = gc.bg.computeLuminance() < 0.5;
    return Transform.rotate(
      angle: turn,
      child: Container(
        width: 44,
        height: 52,
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 11),
        decoration: BoxDecoration(
          color: Color.lerp(gc.bgRaised2, Colors.white, dark ? 0.12 : 0)!,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: dark ? 0.35 : 0.12), blurRadius: 6, offset: const Offset(0, 2))],
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(3)),
          child: child == null ? null : Center(child: child),
        ),
      ),
    );
  }

  Widget _empty(GymColors gc) => Pressable(
        onTap: _add,
        child: Row(children: [
          SizedBox(
            width: 70,
            height: 64,
            child: Stack(clipBehavior: Clip.none, children: [
              PositionedDirectional(start: 2, top: 4, child: _paper(gc, -0.14)),
              PositionedDirectional(
                start: 16,
                top: 2,
                child: _paper(gc, 0.08, child: Icon(PhosphorIconsRegular.camera, size: 16, color: gc.textTertiary)),
              ),
              PositionedDirectional(end: 0, bottom: 0, child: _plus(gc, size: 24)),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.sessionPhotosAdd, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 3),
              Text(t.sessionPhotosHint,
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
            ]),
          ),
        ]),
      );

  Widget _strip(GymColors gc, List<Moment> photos) => SizedBox(
        height: 72,
        child: ListView.separated(
          key: const PageStorageKey('h-session_photos-110'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: photos.length + 1,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            if (i == photos.length) return _addTile(gc);
            final m = photos[i];
            final path = MediaStore.pathFor(m.file) ?? '';
            return Pressable(
              onTap: () => openMoment(context, m),
              child: Hero(
                tag: m.file,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    width: 72,
                    height: 72,
                    child: path.isEmpty
                        ? ColoredBox(color: gc.bgRaised2)
                        : FileThumb(path, width: 72, height: 72),
                  ),
                ),
              ),
            );
          },
        ),
      );
}
