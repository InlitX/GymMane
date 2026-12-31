import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../l10n/l10n.dart';
import '../models/recovery.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/body_map.dart';
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/recovery_art.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/ui_kit.dart';
import '../widgets/when_row.dart';
import 'recovery_player.dart';

export 'recovery_player.dart' show showBreathSheet;

String recoveryKindDesc(String kind) => switch (kind) {
      'sauna' => t.recoveryDescSauna,
      'cold' => t.recoveryDescCold,
      'contrast' => t.recoveryDescContrast,
      _ => t.recoveryDescBreath,
    };

String _minutes(int sec) => sec < 60 ? clockOf(sec) : '${(sec / 60).round()} min';

String _temp(double c) => fit.isLb ? '${(c * 9 / 5 + 32).round()} °F' : '${c.round()} °C';

String recoveryDetail(RecoveryEntry e) {
  final parts = <String>[
    if (e.kind == 'contrast') ...[
      '${_minutes(e.sec)} ${t.recoveryHeat.toLowerCase()}',
      '${_minutes(e.coldSec)} ${t.recoveryCold.toLowerCase()}',
    ] else if (e.kind == 'cold')
      clockOf(e.sec)
    else
      _minutes(e.sec),
    if (e.tempC != null) _temp(e.tempC!),
    if (e.rounds > 1) t.recoveryRoundsCount(e.rounds),
    if (e.pattern case final p?) breathName(p),
    if (e.bestHold > 0) t.recoveryBestHold(clockOf(e.bestHold)),
    if (e.feel case final f?) '$f/5',
  ];
  return parts.join(' · ');
}

Future<void> _askGoal(BuildContext context, bool heat) async {
  final v = await askNumber(context,
      title: heat ? t.recoveryGoalHeat : t.recoveryGoalCold,
      initial: '${heat ? fit.heatGoalMin : fit.coldGoalMin}',
      decimal: false);
  if (v == null) return;
  heat ? fit.setRecoveryGoals(heat: v.round()) : fit.setRecoveryGoals(cold: v.round());
}

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = DesktopScope.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'recovery',
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          padding: wide ? const EdgeInsets.fromLTRB(32, 30, 32, 48) : const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: t.recoveryTitle,
                onBack: fit.popRoute,
                badge: BetaTag(t.sectionBeta, small: true),
              ),
              const SizedBox(height: 20),
              Rise(
                index: 0,
                child: Center(
                  child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 460), child: const _BodyNow()),
                ),
              ),
              const SizedBox(height: 40),
              Rise(
                index: 1,
                child: LayoutBuilder(builder: (context, box) {
                  final cols = box.maxWidth >= 640 ? 4 : 2;
                  const gap = 12.0;
                  final w = (box.maxWidth - gap * (cols - 1)) / cols;
                  return Wrap(spacing: gap, runSpacing: 30, children: [
                    for (final kind in kRecoveryKinds) SizedBox(width: w, height: 74 + 44 * scale, child: _KindCard(kind)),
                  ]);
                }),
              ),
              const SizedBox(height: 26),
              const Rise(index: 2, child: _WeekCard()),
              const SizedBox(height: 12),
              const Rise(index: 3, child: _MobilityRow()),
            ],
          ),
        ),
      ),
    );
  }
}

class _BodyNow extends StatelessWidget {
  const _BodyNow();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final recovery = fit.muscleRecovery();
    final overall = fit.overallRecovery();
    final tired = fit.stillRecovering();
    final slowest = (recovery.keys.toList()..sort((a, b) => recovery[a]!.compareTo(recovery[b]!))).take(3).toList();
    final still = MediaQuery.disableAnimationsOf(context);

    Widget muscle(String id) {
      final value = recovery[id]!;
      final hours = fit.hoursUntilRecovered(id);
      return Padding(
        padding: const EdgeInsets.only(top: 11),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(
              child: Text(t.muscle(id),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text)),
            ),
            const SizedBox(width: 8),
            Text(
                hours == null
                    ? t.recoveryStateReady
                    : hours < 48
                        ? '$hours h'
                        : '${(hours / 24).round()} ${t.unitDays}',
                style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)),
          ]),
          const SizedBox(height: 6),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: value),
            duration: still ? Duration.zero : const Duration(milliseconds: 520),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => LinearProgressIndicator(
              value: v,
              minHeight: 5,
              borderRadius: BorderRadius.circular(3),
              color: recoveryColor(gc, value),
              backgroundColor: gc.bgRaised2,
            ),
          ),
        ]),
      );
    }

    return Row(children: [
      Expanded(
        flex: 10,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 262),
            child: Semantics(
              image: true,
              label: t.recoveryOverall(overall),
              child: BodyRecoverySide(recovery: recovery, muscle: slowest.firstOrNull),
            ),
          ),
        ),
      ),
      const SizedBox(width: 22),
      Expanded(
        flex: 11,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ExcludeSemantics(child: RollIn('$overall %', style: AppTheme.f(40, weight: FontWeight.w800, color: gc.text, height: 1))),
          const SizedBox(height: 6),
          Text(tired.isEmpty ? t.recoveryReadyAll : (overall >= 70 ? t.recoveryReadyMost : t.recoveryReadyEasy),
              style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.3)),
          const SizedBox(height: 5),
          for (final id in slowest) muscle(id),
        ]),
      ),
    ]);
  }
}

class _GoalRing extends StatelessWidget {
  const _GoalRing({required this.heat, required this.value});

  final bool heat;
  final double value;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: heat ? t.recoveryGoalHeat : t.recoveryGoalCold,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _askGoal(context, heat),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: SizedBox.square(
            dimension: 26,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value),
              duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 520),
              curve: Curves.easeOutCubic,
              builder: (_, v, _) => CircularProgressIndicator(
                value: v,
                strokeWidth: 4,
                strokeCap: StrokeCap.round,
                color: gc.accent,
                backgroundColor: gc.bgRaised2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _KindCard extends StatelessWidget {
  const _KindCard(this.kind);

  final String kind;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final week = fit.recoveryWeek;
    final heat = kind == 'sauna';
    final goal = heat ? fit.heatGoalMin : (kind == 'cold' ? fit.coldGoalMin : 0);
    final done = ((heat ? week.heat : week.cold) / 60).round();
    final detail = switch (kind) {
      'sauna' || 'cold' when goal > 0 => t.recoveryGoalDone(done, goal),
      'sauna' || 'cold' => '$done min',
      'contrast' => '${t.recoveryHeat} · ${t.recoveryCold}',
      _ => week.breath > 0 ? _minutes(week.breath) : t.recoveryCalm,
    };
    return Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
      Semantics(
        button: true,
        label: '${recoveryKindName(kind)}, $detail',
        excludeSemantics: true,
        child: Pressable(
          onTap: () => kind == 'breath' ? showBreathSheet(context) : showRecoverySheet(context, kind),
          scale: 0.96,
          child: DecoratedBox(
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
            child: Stack(clipBehavior: Clip.none, children: [
              PositionedDirectional(top: -20, start: 14, child: RecoveryArt(kind, size: 74)),
              PositionedDirectional(
                start: 16,
                end: 12,
                bottom: 13,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(recoveryKindName(kind),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(detail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
              ),
            ]),
          ),
        ),
      ),
      if (goal > 0)
        PositionedDirectional(top: 0, end: 0, child: _GoalRing(heat: heat, value: (done / goal).clamp(0.0, 1.0))),
    ]);
  }
}

class _WeekCard extends StatelessWidget {
  const _WeekCard();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final kinds = fit.recoveryWeekKinds;
    final today = daysBetween(fit.weekStartDate, todayDate());
    void open() {
      HapticFeedback.selectionClick();
      _showRecoveryLog(context);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: Text(t.recoveryThisWeek, style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text))),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: open,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 0, 12),
              child: Text(t.healthSeeAll, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
            ),
          ),
        ),
      ]),
      Pressable(
        scale: 0.98,
        onTap: open,
        child: SoftCard(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
          child: Row(children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Column(children: [
                  SizedBox(
                    height: 34,
                    child: Center(
                      child: switch (kinds[i]) {
                        final kind? => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: FittedBox(child: RecoveryArt(kind, size: 32)),
                          ),
                        _ => Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                          ),
                      },
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(t.weekdayInitial((fit.weekStartDay - 1 + i) % 7 + 1),
                      style: AppTheme.f(11.5, weight: FontWeight.w700, color: i == today ? gc.text : gc.textTertiary)),
                ]),
              ),
          ]),
        ),
      ),
    ]);
  }
}

void _showRecoveryLog(BuildContext context) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _RecoveryLog(),
    );

class _RecoveryLog extends StatefulWidget {
  const _RecoveryLog();

  @override
  State<_RecoveryLog> createState() => _RecoveryLogState();
}

class _RecoveryLogState extends State<_RecoveryLog> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _sheet(context));

  Widget _sheet(BuildContext context) {
    final gc = context.gc;
    final recent = fit.recoveryRecent;
    final week = fit.recoveryWeek;
    final bestCold = fit.bestColdSec;
    final bestHold = fit.bestHoldSec;
    final facts = [
      if (week.breath > 0) '${t.recoveryKindBreath}: ${_minutes(week.breath)}',
      if (bestCold > 0) t.recoveryBestCold(clockOf(bestCold)),
      if (bestHold > 0) t.recoveryBestHold(clockOf(bestHold)),
    ];

    Widget goal(bool heat) {
      final target = heat ? fit.heatGoalMin : fit.coldGoalMin;
      return Expanded(
        child: Semantics(
          button: true,
          label: heat ? t.recoveryGoalHeat : t.recoveryGoalCold,
          child: Pressable(
            scale: 0.97,
            onTap: () => _askGoal(context, heat),
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
              decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(18)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(heat ? t.recoveryHeat : t.recoveryCold,
                    style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary)),
                const SizedBox(height: 3),
                FitText('${((heat ? week.heat : week.cold) / 60).round()} min',
                    style: AppTheme.f(20, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 1),
                FitText(t.recoveryOfGoal(target), style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
              ]),
            ),
          ),
        ),
      );
    }

    return AppSheet(scroll: false, children: [
      SheetTitle(t.historyTitle, subtitle: facts.isEmpty ? null : facts.join(' · ')),
      const SizedBox(height: 16),
      Flexible(
        child: ScrollFade(
          controller: _scroll,
          child: ListView.builder(
            controller: _scroll,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: recent.isEmpty ? 2 : recent.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(children: [goal(true), const SizedBox(width: 10), goal(false)]),
                );
              }
              if (recent.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(t.recoveryEmpty,
                      textAlign: TextAlign.center,
                      style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                );
              }
              return _RecentRow(recent[i - 1]);
            },
          ),
        ),
      ),
    ]);
  }
}

class _MobilityRow extends StatelessWidget {
  const _MobilityRow();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: t.recoveryMobility,
      child: Pressable(
        onTap: () {
          fit.clearExFilters();
          fit.setKindFilter('stretch');
          fit.goExercises();
        },
        scale: 0.97,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 14, 14),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
          child: Row(children: [
            Icon(PhosphorIconsRegular.personSimpleTaiChi, size: 24, color: gc.text),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.recoveryMobility,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 2),
                Text(t.recoveryMobilityHint,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
            Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

class _RecentRow extends StatelessWidget {
  const _RecentRow(this.e);

  final RecoveryEntry e;

  Future<void> _delete(BuildContext context) async {
    final ok = await askConfirm(context,
        title: t.recoveryDeleteTitle,
        body: '${recoveryKindName(e.kind)} · ${recoveryDetail(e)}',
        confirmLabel: t.delete,
        danger: true);
    if (ok) fit.removeRecovery(e.id);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: '${recoveryKindName(e.kind)}, ${recoveryDetail(e)}',
      child: Pressable(
        scale: 0.98,
        onTap: () {
          HapticFeedback.selectionClick();
          showRecoverySheet(context, e.kind, entry: e);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(children: [
            SizedBox(width: 46, height: 38, child: FittedBox(child: RecoveryArt(e.kind, size: 36))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(recoveryKindName(e.kind),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 2),
                Text(recoveryDetail(e),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 10),
            Text(t.shortDate(e.date), style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
            const SizedBox(width: 8),
            RoundAction(
              label: t.delete,
              onTap: () => _delete(context),
              child: Icon(PhosphorIconsRegular.trash, size: 15, color: gc.textTertiary),
            ),
          ]),
        ),
      ),
    );
  }
}

Future<void> showRecoverySheet(BuildContext context, String kind, {RecoveryEntry? entry}) {
  final live = entry == null ? fit.recoveryLive : null;
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _RecoverySheet(kind: live?.kind ?? kind, entry: entry),
  );
}

class _Field {
  _Field(this.id, this.label, this.value, this.lo, this.hi, this.step, this.major, {this.on = true});

  final String id;
  final String label;
  double value;
  final double lo;
  final double hi;
  final double step;
  final int major;
  bool on;
}

enum _Mode { setup, running, done }

class _RecoverySheet extends StatefulWidget {
  const _RecoverySheet({required this.kind, this.entry});

  final String kind;
  final RecoveryEntry? entry;

  @override
  State<_RecoverySheet> createState() => _RecoverySheetState();
}

class _RecoverySheetState extends State<_RecoverySheet> {
  late final _note = TextEditingController(text: widget.entry?.note);
  late final List<_Field> _fields = _build();
  var _active = 0;
  late var _mode = widget.entry == null && fit.recoveryLive != null ? _Mode.running : _Mode.setup;
  late DateTime _at = widget.entry?.date ?? DateTime.now();
  var _logging = false;
  late int? _feel = widget.entry?.feel;
  String? _savedId;
  ({int heat, int cold, int rest, int rounds})? _done;

  String get _kind => widget.kind;

  double _toShown(double c) => fit.isLb ? c * 9 / 5 + 32 : c;

  double _fromShown(double v) => fit.isLb ? (v - 32) * 5 / 9 : v;

  bool get _editing => widget.entry != null;

  bool get _form => _editing || _logging;

  List<_Field> _build() {
    if (_kind == 'breath') return [];
    final last = widget.entry ?? fit.lastRecovery(_kind);
    final lb = fit.isLb;
    final cold = _kind == 'cold';
    final rounds = math.max(1, last?.rounds ?? 1);
    final maxRounds = _editing ? math.max(10.0, rounds.toDouble()) : 10.0;
    double keep(double v, double step, [double lo = 0, double hi = double.infinity]) =>
        _editing ? v : ((v / step).roundToDouble() * step).clamp(lo, hi).toDouble();
    return [
      if (cold)
        _Field('min', t.recoveryGoal, keep((last?.sec ?? 120) / 60, 0.5), 0.5, 15, 0.5, 2)
      else
        _Field('min', _kind == 'contrast' ? t.recoveryHeat : t.recoveryMinutes,
            keep((last?.sec ?? 900) / 60 / rounds, 1, 1, 60), 0, 60, 1, 5),
      if (_kind == 'contrast')
        _Field('cold', t.recoveryCold, keep((last?.coldSec ?? 180) / 60 / rounds, 0.5), 0.5, 15, 0.5, 2),
      if (_kind == 'sauna')
        _Field('rest', t.recoveryRest,
            last == null || last.restSec == 0 && !_editing
                ? 5.0
                : keep(last.restSec / 60 / math.max(1, rounds - 1), 1, 0, 30),
            0, 30, 1, 5),
      if (_kind != 'contrast')
        _Field(
          'temp',
          t.recoveryTemp,
          keep(_toShown(last?.tempC ?? (cold ? 10 : 80)), 1),
          cold ? (lb ? 32 : 0) : (lb ? 104 : 40),
          cold ? (lb ? 68 : 20) : (lb ? 230 : 110),
          1,
          lb ? 10 : 5,
          on: last?.tempC != null,
        ),
      if (_kind != 'cold')
        _Field('rounds', t.recoveryRounds,
            (last?.rounds ?? (_kind == 'contrast' ? 3 : 2)).toDouble().clamp(1.0, maxRounds),
            1, maxRounds, 1, 1),
    ];
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  _Field? _byId(String id) {
    for (final f in _fields) {
      if (f.id == id) return f;
    }
    return null;
  }

  int _sec(String id) => _total(id, 1);

  int get _rounds => (_byId('rounds')?.value ?? 1).round();

  int _total(String id, int times) => ((_byId(id)?.value ?? 0) * 60 * times).round();

  List<(String, int)> get _plan => recoveryPlan(_kind,
      heat: math.max(30, _sec('min')), cold: math.max(30, _sec('cold')), rest: _sec('rest'), rounds: _rounds);

  double? get _tempC {
    final temp = _byId('temp');
    if (temp == null || !temp.on) return null;
    return (_fromShown(temp.value) * 10).round() / 10;
  }

  String _label(_Field f) => f.id == 'min' && _kind == 'cold' && _form ? t.recoveryMinutes : f.label;

  bool _inClock(_Field f) =>
      f.step < 1 || (f.id == 'min' || f.id == 'rest') && (f.value * 60).round() % 60 != 0;

  String _show(_Field f) => _inClock(f) ? clockOf((f.value * 60).round()) : '${f.value.round()}';

  String _unit(_Field f) => switch (f.id) {
        'temp' => fit.isLb ? '°F' : '°C',
        'rounds' => '',
        _ => _inClock(f) ? '' : 'min',
      };

  void _logNow() {
    if (fit.recoveryInFuture(_at)) {
      HapticFeedback.heavyImpact();
      return;
    }
    final old = widget.entry;
    final breath = _kind == 'breath';
    final rounds = _kind == 'cold' ? 1 : _rounds;
    final rests = rounds > 1 ? rounds - 1 : (old?.rounds == 1 ? 1 : 0);
    _savedId = fit
        .addRecovery(
          kind: _kind,
          sec: breath ? old!.sec : math.max(1, _total('min', rounds)),
          coldSec: _total('cold', rounds),
          restSec: _kind == 'sauna' ? _total('rest', rests) : 0,
          tempC: breath ? null : _tempC,
          coldTempC: old?.coldTempC,
          rounds: breath ? old!.rounds : rounds,
          pattern: old?.pattern,
          holds: old?.holds ?? const [],
          feel: _feel,
          note: _note.text,
          date: _at,
          replacing: old,
        )
        .id;
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
  }

  void _startTimer() {
    fit.seeRecoveryTip();
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    fit.startRecoveryLive(_kind, _plan, tempC: _tempC);
    setState(() => _mode = _Mode.running);
  }

  void _finished() {
    final result = fit.finishRecoveryLive();
    if (result == null) {
      Navigator.of(context).pop();
      return;
    }
    _savedId = result.entry?.id;
    setState(() {
      _done = result.done;
      _mode = _Mode.done;
    });
  }

  Widget _tile(GymColors gc, int i) {
    final f = _fields[i];
    final on = i == _active;
    final unit = _unit(f);
    final value = unit.isEmpty ? _show(f) : '${_show(f)} $unit';
    return Semantics(
      button: true,
      selected: on,
      label: _label(f),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() {
            _active = i;
            f.on = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: on ? gc.bgRaised2 : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: on ? gc.accent.withValues(alpha: 0.5) : gc.border.withValues(alpha: 0.6)),
          ),
          child: Column(children: [
            FitText(_label(f).toUpperCase(),
                style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1)),
            const SizedBox(height: 4),
            SizedBox(
              height: 28,
              child: Center(
                child: f.on
                    ? Ltr(child: FitText(value, style: AppTheme.f(20, weight: FontWeight.w800, color: on ? gc.text : gc.textSecondary)))
                    : Text(t.recoveryAdd, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.accent)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _noteField(GymColors gc, {ValueChanged<String>? onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: TextField(
        controller: _note,
        maxLength: 200,
        textCapitalization: TextCapitalization.sentences,
        cursorColor: gc.accent,
        onChanged: onChanged,
        style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: t.recoveryNoteHint,
          hintStyle: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textTertiary),
          counterText: '',
        ),
      ),
    );
  }

  Widget _setup(GymColors gc) {
    final f = _fields.isEmpty ? null : _fields[_active];
    final best = fit.bestColdSec;
    final future = _form && fit.recoveryInFuture(_at);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_form) ...[
        WhenRow(
          label: t.recoveryWhen,
          at: _at,
          help: t.recoveryWhenHelp,
          onChanged: (v) => setState(() => _at = v),
        ),
        if (future) ...[
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(PhosphorIconsRegular.warningCircle, size: 14, color: gc.danger),
            const SizedBox(width: 6),
            Flexible(
              child: Text(t.recoveryErrFuture,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.danger)),
            ),
          ]),
        ],
        const SizedBox(height: 14),
      ],
      if (!fit.recoveryTipSeen && !_form) ...[
        const RecoveryTip(),
        const SizedBox(height: 14),
      ],
      if (f != null) ...[
        Row(children: [
          for (var i = 0; i < _fields.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(child: _tile(gc, i)),
          ],
        ]),
        const SizedBox(height: 14),
        RulerPicker(
          key: ValueKey('$_active'),
          value: f.value.clamp(f.lo, f.hi),
          min: f.lo,
          max: f.hi,
          step: f.step,
          majorEvery: f.major,
          label: (v) => f.step < 1 ? '${v.round()}' : '${v.round()}',
          onChanged: (v) => setState(() {
            f.value = v;
            f.on = true;
          }),
        ),
      ],
      if (_kind == 'cold' && best > 0 && !_form) ...[
        const SizedBox(height: 6),
        Center(
          child: Text(t.recoveryBestCold(clockOf(best)),
              style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
        ),
      ],
      if (_form) ...[
        const SizedBox(height: 14),
        _noteField(gc),
        const SizedBox(height: 18),
        FeelPicker(value: _feel, onChanged: (v) => setState(() => _feel = v)),
      ],
      const SizedBox(height: 16),
      if (!_form) ...[
        PrimaryButton(label: t.recoveryStart, onTap: _startTimer),
        const SizedBox(height: 4),
        Center(
          child: LinkButton(t.recoveryJustLog, onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                _logging = true;
                _at = DateTime.now();
              });
            }, color: gc.textSecondary, size: 13.5),
        ),
      ] else ...[
        PrimaryButton(label: t.save, onTap: _logNow),
        const SizedBox(height: 6),
      ],
    ]);
  }

  Widget _summary(GymColors gc) {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 10),
      Center(child: SizedBox(height: 86, child: RecoveryArt(_kind, size: 86))),
      const SizedBox(height: 16),
      Center(child: Text(t.breathDone, style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text))),
      const SizedBox(height: 6),
      Center(
        child: Text(recoverySummary(_done!),
            textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary)),
      ),
      const SizedBox(height: 22),
      if (_savedId case final id?) ...[
        FeelPicker(
          value: _feel,
          onChanged: (v) {
            setState(() => _feel = v);
            fit.setRecoveryFeel(id, v);
          },
        ),
        const SizedBox(height: 14),
        _noteField(gc, onChanged: (v) => fit.setRecoveryNote(id, v)),
      ] else
        Center(
          child: Text(t.recoveryTooShort,
              textAlign: TextAlign.center,
              style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textTertiary)),
        ),
      const SizedBox(height: 18),
      PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop()),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final body = switch (_mode) {
      _Mode.setup => _setup(gc),
      _Mode.running => GuidedTimer(onFinish: _finished),
      _Mode.done => _summary(gc),
    };
    return PopScope(
      canPop: _mode != _Mode.running,
      child: Container(
        decoration: sheetDecoration(gc),
        clipBehavior: Clip.antiAlias,
        child: SafeArea(
          top: false,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            SheetHandle(margin: const EdgeInsets.symmetric(vertical: 12)),
            Flexible(
              child: SheetScroll(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Row(children: [
                    SizedBox(width: 60, height: 44, child: FittedBox(child: RecoveryArt(_kind, size: 42))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(recoveryKindName(_kind),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
                        Text(recoveryKindDesc(_kind),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                      ]),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: KeyedSubtree(key: ValueKey(_mode), child: body),
                  ),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
