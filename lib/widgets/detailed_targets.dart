import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:sync/detailed_muscles.dart';

import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart';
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
  const DetailedTargetField({super.key, required this.targets, required this.labels, required this.onTap});

  final List<String> targets;
  final Map<String, String> labels;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final names = detailedCustomLabelNames(labels);
    final visibleTargets = targets.where((id) => !fit.isDetailedLabelDeleted(id));
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        t.detailTargets,
        style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text),
      ),
      subtitle: Text(
        visibleTargets.isEmpty
            ? t.detailEmptySelection
            : visibleTargets.map((id) => detailedTargetLabel(id, names)).join(', '),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTheme.s(12, color: gc.textSecondary),
      ),
      trailing: Icon(PhosphorIconsRegular.caretRight, color: gc.textTertiary, size: 16),
      onTap: onTap,
    );
  }
}

Future<DetailedMuscleSelection?> showDetailedTargets(
  BuildContext context, {
  required List<String> targets,
  Map<String, String> stagedLabels = const {},
  List<String>? defaults,
}) {
  final gc = context.gc;
  return showAppSheet<DetailedMuscleSelection>(
    context: context,
    isScrollControlled: true,
    backgroundColor: gc.bgRaised,
    shape: sheetShape(gc),
    builder: (_) => _DetailedTargetPicker(targets: targets, stagedLabels: stagedLabels, defaults: defaults),
  );
}

class _DetailedTargetPicker extends StatefulWidget {
  const _DetailedTargetPicker({required this.targets, required this.stagedLabels, required this.defaults});

  final List<String> targets;
  final Map<String, String> stagedLabels;
  final List<String>? defaults;

  @override
  State<_DetailedTargetPicker> createState() => _DetailedTargetPickerState();
}

enum _LabelAction { rename, delete }

class _DetailedTargetPickerState extends State<_DetailedTargetPicker> {
  late final _selected = widget.targets.where((id) => !fit.isDetailedLabelDeleted(id)).toSet();
  late final _staged = Map<String, String>.of(widget.stagedLabels);
  final _search = TextEditingController();
  final _label = TextEditingController();
  bool _creating = false;
  String? _renaming;
  bool _inherit = false;
  bool _changed = false;
  final _scroll = ScrollController();
  String? _labelError;

  @override
  void dispose() {
    _search.dispose();
    _label.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _saveLabel(Map<String, String> labels) {
    final name = normalizeDetailedLabel(_label.text);
    final key = name.toLowerCase();
    final used = [
      for (final entry in labels.entries)
        if (entry.key != _renaming) entry.value,
      for (final target in DetailedTarget.values) target.label,
    ].any((label) => normalizeDetailedLabel(label).toLowerCase() == key);
    if (name.isEmpty || used) {
      setState(() => _labelError = name.isEmpty ? t.detailLabelRequired : t.detailDuplicateLabel);
      return;
    }
    final renamed = _renaming;
    if (renamed != null) fit.renameDetailedLabel(renamed, name);
    setState(() {
      if (renamed == null) {
        final id = fit.newDetailedLabelId();
        _staged[id] = name;
        _selected.add(id);
        _changed = true;
        _inherit = false;
      }
      _search.clear();
      _closeLabelEditor();
    });
  }

  void _closeLabelEditor() {
    _label.clear();
    _labelError = null;
    _creating = false;
    _renaming = null;
  }

  void _renameLabel(String id, String name) {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() {
      _renaming = id;
      _creating = true;
      _label.value = TextEditingValue(
        text: name,
        selection: TextSelection(baseOffset: 0, extentOffset: name.length),
      );
    });
  }

  Future<void> _showLabelMenu(String id, String name, String label) async {
    final action = await showAppSheet<_LabelAction>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(
        children: [
          SheetTitle(label),
          const SizedBox(height: 14),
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
        _renameLabel(id, name);
      case _LabelAction.delete:
        await _deleteLabel(id, label);
      case null:
        break;
    }
  }

  Future<void> _deleteLabel(String id, String name) async {
    final confirmed = await askConfirm(
      context,
      title: t.detailDeleteLabel,
      body: t.detailDeleteLabelBody(name),
      confirmLabel: t.delete,
      danger: true,
    );
    if (!mounted || !confirmed) return;
    fit.deleteDetailedLabel(id);
    setState(() => _selected.remove(id));
  }

  Widget _labelEditor(Map<String, String> labels) {
    if (!_creating) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton(onPressed: () => setState(() => _creating = true), child: Text(t.detailCreate)),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _label,
          autofocus: true,
          onChanged: (_) => setState(() => _labelError = null),
          onSubmitted: (_) => _saveLabel(labels),
          decoration: InputDecoration(labelText: t.detailLabelName, errorText: _labelError),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(onPressed: () => setState(_closeLabelEditor), child: Text(t.cancel)),
            TextButton(
              onPressed: () => _saveLabel(labels),
              child: Text(_renaming == null ? t.detailApplyLabel : t.save),
            ),
          ],
        ),
      ],
    );
  }

  void _finish() {
    if (!_changed) {
      Navigator.pop(context);
      return;
    }
    Navigator.pop<DetailedMuscleSelection>(context, (
      targets: _selected.toList(),
      labels: Map.of(_staged),
      inherit: _inherit,
    ));
  }

  static const _aliases = <DetailedTarget, List<String>>{
    DetailedTarget.pectoralisMajor: ['pec', 'pecs', 'chest muscle', 'lower chest'],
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
    DetailedTarget.trapeziusUpper: ['traps', 'upper traps', 'descending trapezius'],
    DetailedTarget.trapeziusMiddle: ['traps', 'mid traps', 'middle traps', 'transverse trapezius'],
    DetailedTarget.trapeziusLower: ['traps', 'lower traps', 'ascending trapezius'],
    DetailedTarget.latissimusDorsi: ['lats'],
    DetailedTarget.quadriceps: ['quads'],
    DetailedTarget.kneeFlexingHamstrings: ['hams'],
    DetailedTarget.hipExtendingHamstrings: ['hams'],
    DetailedTarget.tricepsSurae: ['calves'],
    DetailedTarget.gastrocnemius: ['calves', 'gastroc'],
    DetailedTarget.gastrocnemiusLateral: ['calves', 'outer calf'],
    DetailedTarget.gastrocnemiusMedial: ['calves', 'inner calf'],
    DetailedTarget.soleus: ['calves'],
    DetailedTarget.supraspinatus: ['rotator cuff'],
    DetailedTarget.infraspinatus: ['rotator cuff'],
    DetailedTarget.teresMinor: ['rotator cuff'],
    DetailedTarget.subscapularis: ['rotator cuff'],
    DetailedTarget.rectusAbdominis: ['abs'],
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

  void _searchChanged() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final query = normalizeDetailedLabel(_search.text).toLowerCase();
    final saved = fit.detailedLabels;
    final labels = {...saved, ..._staged};
    final names = detailedCustomLabelNames(labels);
    bool matches(String label) => label.toLowerCase().contains(query);
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: Text(
        label,
        style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary),
      ),
    );
    Widget option(String id, String label) {
      final checkbox = CheckboxListTile(
        key: ValueKey(id),
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        activeColor: gc.ember,
        checkColor: gc.onEmber,
        title: Text(label, style: AppTheme.s(13, color: gc.text)),
        value: _selected.contains(id),
        onChanged: (checked) => setState(() {
          _changed = true;
          _inherit = false;
          if (checked == true) {
            _selected.add(id);
          } else {
            _selected.remove(id);
          }
        }),
      );
      final name = saved[id];
      if (name == null) return checkbox;
      return Row(
        children: [
          Expanded(child: checkbox),
          IconButton(
            key: ValueKey('manage:$id'),
            tooltip: t.detailManageLabel,
            color: gc.textSecondary,
            disabledColor: gc.textTertiary,
            icon: const Icon(PhosphorIconsRegular.dotsThree),
            onPressed: _creating ? null : () => _showLabelMenu(id, name, label),
          ),
        ],
      );
    }

    final sections = {
      for (final region in DetailedRegion.values)
        region: DetailedTarget.values
            .where(
              (target) =>
                  target.region == region &&
                  (query.isEmpty
                      ? !_selected.contains(target.id)
                      : matches(target.label) ||
                            (_aliases[target]?.any(
                                  (alias) => alias.length <= 3 ? alias == query : alias.contains(query),
                                ) ??
                                false)),
            )
            .toList(),
    };
    final custom = names.entries
        .where(
          (entry) => query.isEmpty
              ? !_selected.contains(entry.key)
              : matches(entry.value) || matches(labels[entry.key]!),
        )
        .toList();
    final noMatches =
        query.isNotEmpty && sections.values.every((targets) => targets.isEmpty) && custom.isEmpty;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.83,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(margin: EdgeInsets.only(bottom: 10)),
                SheetTitle(t.detailTargets),
                const SizedBox(height: 10),
                TextField(
                  controller: _search,
                  onChanged: (_) => _searchChanged(),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: gc.bgRaised2,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: const Icon(PhosphorIconsRegular.magnifyingGlass),
                    labelText: t.detailSearchTargets,
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: t.detailClearSearch,
                            icon: const Icon(PhosphorIconsRegular.x),
                            onPressed: () {
                              _search.clear();
                              _searchChanged();
                            },
                          ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: _scroll,
                    clipBehavior: Clip.hardEdge,
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      _labelEditor(labels),
                      if (_selected.isNotEmpty && query.isEmpty) ...[
                        heading(t.detailSelected),
                        for (final id in _selected) option(id, detailedTargetLabel(id, names)),
                      ],
                      if (noMatches) heading(t.detailNoMatches),
                      for (final entry in sections.entries)
                        if (entry.value.isNotEmpty)
                          if (query.isEmpty)
                            ExpansionTile(
                              key: PageStorageKey(entry.key),
                              shape: const Border(),
                              collapsedShape: const Border(),
                              title: Text(entry.key.label, style: AppTheme.s(13, color: gc.text)),
                              children: [for (final target in entry.value) option(target.id, target.label)],
                            )
                          else ...[
                            heading(entry.key.label),
                            for (final target in entry.value) option(target.id, target.label),
                          ],
                      if (custom.isNotEmpty) ...[
                        heading(t.detailCustom),
                        for (final entry in custom) option(entry.key, entry.value),
                      ],
                    ],
                  ),
                ),
                Divider(color: gc.border, height: 12),
                Text(t.detailHistory, style: AppTheme.s(11.5, color: gc.textSecondary)),
                Wrap(
                  alignment: WrapAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setState(() {
                        _selected.clear();
                        _changed = true;
                        _inherit = false;
                      }),
                      child: Text(t.detailClear),
                    ),
                    if (widget.defaults != null)
                      TextButton(
                        onPressed: () => setState(() {
                          _selected
                            ..clear()
                            ..addAll(widget.defaults!);
                          _changed = true;
                          _inherit = true;
                        }),
                        child: Text(t.detailReset),
                      ),
                    TextButton(onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: gc.ember,
                        foregroundColor: gc.onEmber,
                        disabledBackgroundColor: gc.mutedFill,
                        disabledForegroundColor: gc.textSecondary,
                      ),
                      onPressed: _label.text.trim().isEmpty ? _finish : null,
                      child: Text(t.done),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
