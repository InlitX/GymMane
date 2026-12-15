import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:sync/detailed_muscles.dart';

import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../services/food_library.dart' show foldText;
import 'dialogs.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

Map<String, String> detailedCustomLabelNames(Map<String, String> labels) {
  if (labels.isEmpty) return labels;
  String key(String label) => normalizeDetailedLabel(label).toLowerCase();

  final counts = <String, int>{};
  final stock = {for (final target in DetailedTarget.values) key(target.label)};
  for (final label in labels.values) {
    counts.update(key(label), (count) => count + 1, ifAbsent: () => 1);
  }
  if (counts.length == labels.length && !counts.keys.any(stock.contains)) return labels;

  final used = {...stock, ...counts.keys};
  final next = <String, int>{};
  final names = Map<String, String>.of(labels);
  for (final id in labels.keys.toList()..sort()) {
    final label = labels[id]!;
    final normalized = key(label);
    final collidesWithStock = stock.contains(normalized);
    if (counts[normalized] == 1 && !collidesWithStock) continue;
    final base = collidesWithStock ? t.detailCustomName(label) : label;
    if (counts[normalized] == 1 && used.add(key(base))) {
      names[id] = base;
      continue;
    }
    var index = next[normalized] ?? 1;
    String name;
    do {
      name = t.detailDuplicateName(base, groupedInt(index++));
    } while (!used.add(key(name)));
    next[normalized] = index;
    names[id] = name;
  }
  return names;
}

String detailedTargetLabel(String id, Map<String, String> labels) =>
    DetailedTarget.byId[id]?.label ?? labels[id] ?? t.detailUnavailable;

class DetailedTargetField extends StatelessWidget {
  const DetailedTargetField({
    super.key,
    required this.targets,
    required this.labels,
    required this.onTap,
    this.boxed = false,
  });

  final List<String> targets;
  final Map<String, String> labels;
  final VoidCallback onTap;
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final names = detailedCustomLabelNames(labels);
    final visible = targets.where((id) => !fit.isDetailedLabelDeleted(id)).toList();
    final value = Text(
      visible.isEmpty ? t.detailEmptySelection : visible.map((id) => detailedTargetLabel(id, names)).join(', '),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: AppTheme.f(14.5, weight: FontWeight.w600, color: visible.isEmpty ? gc.textTertiary : gc.text, height: 1.3),
    );
    final kicker = Text(
      t.detailTargets.toUpperCase(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: kickerStyle(gc),
    );
    if (boxed) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          kicker,
          const SizedBox(height: 8),
          Semantics(
            button: true,
            child: Pressable(
              onTap: onTap,
              scale: 0.98,
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Expanded(child: value),
                  const SizedBox(width: 8),
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ]),
              ),
            ),
          ),
        ],
      );
    }
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(child: kicker),
              const SizedBox(width: 4),
              Icon(PhosphorIconsRegular.pencilSimple, size: 11, color: gc.textTertiary),
            ]),
            const SizedBox(height: 5),
            value,
          ],
        ),
      ),
    );
  }
}

Future<DetailedMuscleSelection?> showDetailedTargets(
  BuildContext context, {
  required List<String> targets,
  Map<String, String> stagedLabels = const {},
  List<String>? defaults,
  String? title,
}) {
  return showAppSheet<DetailedMuscleSelection>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _DetailedTargetPicker(
      targets: targets,
      stagedLabels: stagedLabels,
      defaults: defaults,
      title: title,
    ),
  );
}

class _DetailedTargetPicker extends StatefulWidget {
  const _DetailedTargetPicker({
    required this.targets,
    required this.stagedLabels,
    required this.defaults,
    required this.title,
  });

  final List<String> targets;
  final Map<String, String> stagedLabels;
  final List<String>? defaults;
  final String? title;

  @override
  State<_DetailedTargetPicker> createState() => _DetailedTargetPickerState();
}

enum _LabelAction { rename, delete }

class _DetailedTargetPickerState extends State<_DetailedTargetPicker> {
  late final _selected = widget.targets.where((id) => !fit.isDetailedLabelDeleted(id)).toList();
  late final _shown = List.of(_selected);
  late final _staged = Map<String, String>.of(widget.stagedLabels);
  final _search = TextEditingController();
  final _open = <DetailedRegion>{};
  bool _inherit = false;
  bool _changed = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _toggle(String id) => setState(() {
        _changed = true;
        _inherit = false;
        if (!_selected.remove(id)) _selected.add(id);
      });

  String? _taken(String name, {String? except}) {
    final key = normalizeDetailedLabel(name).toLowerCase();
    for (final target in DetailedTarget.values) {
      if (normalizeDetailedLabel(target.label).toLowerCase() == key) return target.id;
    }
    final labels = {...fit.detailedLabels, ..._staged};
    for (final entry in labels.entries) {
      if (entry.key != except && normalizeDetailedLabel(entry.value).toLowerCase() == key) return entry.key;
    }
    return null;
  }

  Future<void> _createLabel([String initial = '']) async {
    final raw = await askText(context, title: t.detailLabelName, initial: initial, hint: t.detailLabelHint);
    if (!mounted || raw == null) return;
    final name = normalizeDetailedLabel(raw);
    if (name.isEmpty) return;
    final existing = _taken(name);
    setState(() {
      _changed = true;
      _inherit = false;
      final id = existing ?? fit.newDetailedLabelId();
      if (existing == null) _staged[id] = name;
      if (!_selected.contains(id)) _selected.add(id);
      if (!_shown.contains(id)) _shown.add(id);
      _search.clear();
    });
  }

  Future<void> _renameLabel(String id, String name) async {
    final raw = await askText(context, title: t.renameLabel, initial: name);
    if (!mounted || raw == null) return;
    final next = normalizeDetailedLabel(raw);
    if (next.isEmpty || next == name) return;
    if (_taken(next, except: id) != null) {
      showNotchToast(context, t.detailDuplicateLabel, icon: PhosphorIconsRegular.warningCircle, accent: context.gc.danger, sound: false);
      return;
    }
    fit.renameDetailedLabel(id, next);
    setState(() {});
  }

  Future<void> _manageLabel(String id, String label) async {
    final name = fit.detailedLabels[id];
    if (name == null) return;
    final action = await showAppSheet<_LabelAction>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(
        children: [
          SheetTitle(label),
          const SizedBox(height: 16),
          OptionGroup([
            OptionItem(
              t.renameLabel,
              icon: PhosphorIconsRegular.pencilSimple,
              onTap: () => Navigator.pop(sheet, _LabelAction.rename),
            ),
            OptionItem(
              t.delete,
              icon: PhosphorIconsRegular.trash,
              danger: true,
              onTap: () => Navigator.pop(sheet, _LabelAction.delete),
            ),
          ], keyboard: true),
        ],
      ),
    );
    if (!mounted) return;
    switch (action) {
      case _LabelAction.rename:
        await _renameLabel(id, name);
      case _LabelAction.delete:
        final ok = await askConfirm(
          context,
          title: t.detailDeleteLabel,
          body: t.detailDeleteLabelBody(label),
          confirmLabel: t.delete,
          danger: true,
        );
        if (!mounted || !ok) return;
        fit.deleteDetailedLabel(id);
        setState(() {
          _selected.remove(id);
          _shown.remove(id);
        });
      case null:
        break;
    }
  }

  void _finish() {
    if (!_changed) {
      Navigator.pop(context);
      return;
    }
    Navigator.pop<DetailedMuscleSelection>(context, (
      targets: List.of(_selected),
      labels: Map.of(_staged),
      inherit: _inherit,
    ));
  }

  void _reset() => setState(() {
        _selected
          ..clear()
          ..addAll(widget.defaults!);
        for (final id in widget.defaults!) {
          if (!_shown.contains(id)) _shown.add(id);
        }
        _changed = true;
        _inherit = true;
      });

  bool get _atDefaults {
    final d = widget.defaults;
    return d != null && _selected.length == d.length && _selected.toSet().containsAll(d);
  }

  static const _aliases = <DetailedTarget, List<String>>{
    DetailedTarget.pectoralisMajor: ['pec', 'pecs', 'chest muscle', 'lower chest', 'pecho', 'pectorales'],
    DetailedTarget.pectoralisMajorClavicular: ['upper chest', 'clavicular head', 'upper pecs'],
    DetailedTarget.pectoralisMajorSternocostal: ['lower chest', 'sternocostal head', 'sternal pecs'],
    DetailedTarget.deltoidAnterior: ['front delt', 'front delts', 'clavicular deltoid'],
    DetailedTarget.deltoidLateral: [
      'side delt',
      'side delts',
      'middle delt',
      'middle delts',
      'acromial deltoid',
    ],
    DetailedTarget.deltoidPosterior: ['rear delt', 'rear delts', 'spinal deltoid', 'scapular spinal deltoid'],
    DetailedTarget.trapeziusUpper: ['traps', 'upper traps', 'descending trapezius', 'trapecios'],
    DetailedTarget.trapeziusMiddle: ['traps', 'mid traps', 'middle traps', 'transverse trapezius'],
    DetailedTarget.trapeziusLower: ['traps', 'lower traps', 'ascending trapezius'],
    DetailedTarget.latissimusDorsi: ['lats', 'dorsales'],
    DetailedTarget.quadriceps: ['quads', 'cuadriceps'],
    DetailedTarget.kneeFlexingHamstrings: ['hams', 'isquios', 'femoral'],
    DetailedTarget.hipExtendingHamstrings: ['hams', 'isquios', 'femoral'],
    DetailedTarget.tricepsSurae: ['calves', 'gemelos', 'pantorrilla'],
    DetailedTarget.gastrocnemius: ['calves', 'gastroc', 'gemelos'],
    DetailedTarget.gastrocnemiusLateral: ['calves', 'outer calf'],
    DetailedTarget.gastrocnemiusMedial: ['calves', 'inner calf'],
    DetailedTarget.soleus: ['calves'],
    DetailedTarget.supraspinatus: ['rotator cuff', 'manguito rotador'],
    DetailedTarget.infraspinatus: ['rotator cuff', 'manguito rotador'],
    DetailedTarget.teresMinor: ['rotator cuff', 'manguito rotador'],
    DetailedTarget.subscapularis: ['rotator cuff', 'manguito rotador'],
    DetailedTarget.rectusAbdominis: ['abs', 'abdominales'],
    DetailedTarget.transversusAbdominis: ['tra'],
    DetailedTarget.sternocleidomastoid: ['scm'],
    DetailedTarget.tensorFasciaeLatae: ['tfl'],
    DetailedTarget.fibularisLongus: ['peroneus longus', 'peroneals'],
    DetailedTarget.fibularisBrevis: ['peroneus brevis', 'peroneals'],
    DetailedTarget.fibularisTertius: ['peroneus tertius', 'peroneals'],
    DetailedTarget.lateralFibularis: ['lateral peroneals'],
    DetailedTarget.tibialisAnterior: ['tib ant', 'anterior tibialis'],
    DetailedTarget.tibialisPosterior: ['tib post', 'posterior tibialis'],
    DetailedTarget.semispinalisCervicis: ['semispinalis colli'],
    DetailedTarget.cervicalMultifidus: ['multifidus colli', 'multifidus cervicis'],
    DetailedTarget.lumbarMultifidus: ['multifidus lumborum'],
    DetailedTarget.adductorMagnusIschiocondylar: ['hamstring part of adductor magnus'],
    DetailedTarget.vastusLateralis: ['vl'],
    DetailedTarget.vastusMedialis: ['vm'],
    DetailedTarget.vastusIntermedius: ['vi'],
    DetailedTarget.flexorCarpiRadialis: ['fcr'],
    DetailedTarget.flexorCarpiUlnaris: ['fcu'],
    DetailedTarget.extensorCarpiRadialisLongus: ['ecrl'],
    DetailedTarget.extensorCarpiRadialisBrevis: ['ecrb'],
    DetailedTarget.extensorCarpiUlnaris: ['ecu'],
    DetailedTarget.flexorDigitorumSuperficialis: ['fds'],
    DetailedTarget.flexorDigitorumProfundus: ['fdp'],
    DetailedTarget.flexorPollicisLongus: ['fpl'],
    DetailedTarget.extensorDigitorum: ['edc', 'extensor digitorum communis'],
    DetailedTarget.extensorDigitiMinimi: ['edm'],
    DetailedTarget.extensorPollicisLongus: ['epl'],
    DetailedTarget.extensorPollicisBrevis: ['epb'],
    DetailedTarget.flexorHallucisLongus: ['fhl'],
    DetailedTarget.flexorDigitorumLongus: ['fdl'],
    DetailedTarget.extensorHallucisLongus: ['ehl'],
    DetailedTarget.extensorDigitorumLongus: ['edl'],
  };

  bool _matches(DetailedTarget target, String query) {
    if (foldText(target.label).contains(query)) return true;
    return _aliases[target]?.any((alias) => alias.length <= 3 ? alias == query : foldText(alias).contains(query)) ??
        false;
  }

  Widget _chip(GymColors gc, String id, String label, {bool inner = false, bool custom = false}) {
    final on = _selected.contains(id);
    return Semantics(
      key: ValueKey(id),
      selected: on,
      onLongPressHint: custom ? t.detailManageLabel : null,
      child: Pill(
        label: label,
        icon: on ? PhosphorIconsBold.check : null,
        bg: on ? gc.ember : (inner ? gc.bgRaised : gc.bgRaised2),
        fg: on ? gc.onEmber : gc.textSecondary,
        vPad: 7,
        fontSize: 12.5,
        onTap: () => _toggle(id),
        onLongPress: custom ? () => _manageLabel(id, label) : null,
      ),
    );
  }

  Widget _addChip(GymColors gc, String label, VoidCallback onTap) => Pill(
        key: const ValueKey('detail:add'),
        label: label,
        icon: PhosphorIconsBold.plus,
        bg: Colors.transparent,
        fg: gc.accent,
        vPad: 7,
        fontSize: 12.5,
        onTap: onTap,
      );

  Widget _wrap(List<Widget> chips) => Wrap(spacing: 8, runSpacing: 8, children: chips);

  Widget _region(GymColors gc, DetailedRegion region, List<DetailedTarget> targets) {
    final open = _open.contains(region);
    final picked = targets.where((x) => _selected.contains(x.id)).length;
    return Container(
      key: PageStorageKey(region),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          expanded: open,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => open ? _open.remove(region) : _open.add(region)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 14, 10),
                child: Row(children: [
                  Expanded(
                    child: Text(region.label,
                        style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                  ),
                  if (picked > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      constraints: const BoxConstraints(minWidth: 22),
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(100)),
                      child: Text(groupedInt(picked),
                          style: AppTheme.f(12, weight: FontWeight.w800, color: gc.accent)),
                    ),
                  ],
                  const SizedBox(width: 10),
                  AnimatedRotation(
                    turns: open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(PhosphorIconsBold.caretDown, size: 13, color: gc.textTertiary),
                  ),
                ]),
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: !open
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                  child: _wrap([for (final x in targets) _chip(gc, x.id, x.label, inner: true)]),
                ),
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final media = MediaQuery.of(context);
    final query = foldText(normalizeDetailedLabel(_search.text));
    final labels = {...fit.detailedLabels, ..._staged};
    final names = detailedCustomLabelNames(labels);
    final saved = fit.detailedLabels;
    final content = <Widget>[];
    if (query.isEmpty) {
      if (_shown.isNotEmpty) {
        content
          ..add(Row(children: [
            Expanded(child: SectionLabel('${t.detailSelected} · ${groupedInt(_selected.length)}')),
            if (_selected.isNotEmpty)
              GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() {
                _selected.clear();
                _changed = true;
                _inherit = false;
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(t.detailClear, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent)),
              ),
            ),
          ]))
          ..add(const SizedBox(height: 10))
          ..add(_wrap([
            for (final id in _shown)
              _chip(gc, id, detailedTargetLabel(id, names), custom: saved.containsKey(id)),
          ]))
          ..add(const SizedBox(height: 22));
      }
      for (final region in DetailedRegion.values) {
        final targets = DetailedTarget.values.where((x) => x.region == region).toList();
        if (targets.isEmpty) continue;
        content
          ..add(_region(gc, region, targets))
          ..add(const SizedBox(height: 8));
      }
      final custom = names.entries.where((e) => !_shown.contains(e.key)).toList();
      content
        ..add(const SizedBox(height: 14))
        ..add(SectionLabel(t.detailCustom))
        ..add(const SizedBox(height: 10))
        ..add(_wrap([
          for (final e in custom) _chip(gc, e.key, e.value, custom: saved.containsKey(e.key)),
          _addChip(gc, t.detailCreate, _createLabel),
        ]));
    } else {
      var found = false;
      for (final region in DetailedRegion.values) {
        final hits = DetailedTarget.values.where((x) => x.region == region && _matches(x, query)).toList();
        if (hits.isEmpty) continue;
        found = true;
        content
          ..add(SectionLabel(region.label))
          ..add(const SizedBox(height: 10))
          ..add(_wrap([for (final x in hits) _chip(gc, x.id, x.label)]))
          ..add(const SizedBox(height: 20));
      }
      final custom = names.entries
          .where((e) => foldText(e.value).contains(query) || foldText(labels[e.key]!).contains(query))
          .toList();
      if (custom.isNotEmpty) {
        found = true;
        content
          ..add(SectionLabel(t.detailCustom))
          ..add(const SizedBox(height: 10))
          ..add(_wrap([for (final e in custom) _chip(gc, e.key, e.value, custom: saved.containsKey(e.key))]))
          ..add(const SizedBox(height: 20));
      }
      if (!found) {
        content.add(Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 12),
          child: Text(t.detailNoMatches,
              textAlign: TextAlign.center, style: AppTheme.s(13.5, color: gc.textSecondary)),
        ));
      }
      final typed = normalizeDetailedLabel(_search.text);
      if (!found && _taken(typed) == null) {
        content.add(Align(
          alignment: Alignment.center,
          child: _addChip(gc, t.detailCreateNamed(typed), () => _createLabel(typed)),
        ));
      }
    }
    final canReset = widget.defaults != null && !_atDefaults;
    final actions = Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        PrimaryButton(label: t.done, onTap: _finish),
        if (canReset)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _reset,
            child: Container(
              height: 44,
              margin: const EdgeInsets.only(top: 4),
              alignment: Alignment.center,
              child: Text(t.detailReset, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent)),
            ),
          ),
      ]),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: Container(
        height: media.size.height * 0.86 - media.viewInsets.bottom * 0.5,
        padding: sheetPad(context, bottom: 16),
        decoration: sheetDecoration(gc),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(t.detailTargets, subtitle: widget.title),
          const SizedBox(height: 16),
          SearchField(
            controller: _search,
            hint: t.detailSearchTargets,
            color: gc.bgRaised2,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: FloatingActions(
              fade: 40,
              actions: actions,
              child: SheetScroll(
                padding: EdgeInsets.only(top: 6, bottom: canReset ? 130 : 84),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: content),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
