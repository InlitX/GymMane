import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

class StopwatchCard extends StatefulWidget {
  const StopwatchCard({super.key, this.compact = false});

  final bool compact;

  @override
  State<StopwatchCard> createState() => _StopwatchCardState();
}

class _StopwatchCardState extends State<StopwatchCard> {
  final Stopwatch _sw = Stopwatch();
  Timer? _ticker;

  void _toggle() {
    setState(() {
      if (_sw.isRunning) {
        _sw.stop();
        _ticker?.cancel();
      } else {
        _sw.start();
        _ticker = Timer.periodic(const Duration(milliseconds: 200), (_) => setState(() {}));
      }
    });
  }

  void _reset() {
    setState(() {
      _sw
        ..stop()
        ..reset();
      _ticker?.cancel();
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final s = _sw.elapsed.inSeconds;
    final label = '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
    final running = _sw.isRunning;
    final compact = widget.compact;
    return Container(
      padding: compact
          ? const EdgeInsetsDirectional.fromSTEB(14, 6, 6, 6)
          : const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: compact ? gc.bgRaised2 : gc.bgRaised,
        borderRadius: BorderRadius.circular(compact ? 16 : 20),
      ),
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.timer, size: 20, color: running ? gc.text : gc.textSecondary),
          const SizedBox(width: 14),
          Text(label,
              style: AppTheme.f(compact ? 20 : 28, weight: FontWeight.w800, color: gc.text, height: 1)
                  .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
          const Spacer(),
          if (s > 0)
            GestureDetector(
              onTap: _reset,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 14),
                child: Text(titleCase(t.reset),
                    style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ),
            ),
          GestureDetector(
            onTap: _toggle,
            child: Container(
              width: compact ? 38 : 44,
              height: compact ? 38 : 44,
              decoration: BoxDecoration(color: running ? gc.bgRaised2 : gc.ember, shape: BoxShape.circle),
              child: Icon(running ? PhosphorIconsFill.pause : PhosphorIconsFill.play,
                  size: 20, color: running ? gc.text : gc.onEmber),
            ),
          ),
        ],
      ),
    );
  }
}
