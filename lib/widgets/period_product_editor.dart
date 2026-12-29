import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/period.dart';
import '../theme/app_theme.dart';

class PeriodProductEditor extends StatelessWidget {
  const PeriodProductEditor({
    super.key,
    required this.product,
    required this.eventDate,
    required this.profiles,
    required this.selectedProfileId,
    required this.events,
    required this.onProfileSelected,
    required this.onProfileSaved,
    required this.onProfileRemoved,
    required this.onEventAdded,
    required this.onEventRemoved,
  });

  final PeriodProduct product;
  final DateTime eventDate;
  final List<PeriodProductProfile> profiles;
  final String? selectedProfileId;
  final List<PeriodProductEvent> events;
  final ValueChanged<String?> onProfileSelected;
  final ValueChanged<PeriodProductProfile> onProfileSaved;
  final ValueChanged<String> onProfileRemoved;
  final ValueChanged<PeriodProductEvent> onEventAdded;
  final ValueChanged<String> onEventRemoved;

  @override
  Widget build(BuildContext context) {
    final productProfiles = profiles.where((profile) => profile.product == product).toList();
    PeriodProductProfile? selectedProfile;
    for (final profile in productProfiles) {
      if (profile.id == selectedProfileId) {
        selectedProfile = profile;
        break;
      }
    }
    final timeline = [...events]..sort((a, b) => b.at.compareTo(a.at));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          key: ValueKey('period-product-profile-picker:${selectedProfile?.id}'),
          initialValue: selectedProfile?.id ?? '',
          decoration: InputDecoration(labelText: t.periodProductProfile),
          isExpanded: true,
          items: [
            DropdownMenuItem(value: '', child: Text(t.periodProductNoProfileSelected)),
            for (final profile in productProfiles)
              DropdownMenuItem(value: profile.id, child: Text(_profileLabel(profile))),
          ],
          onChanged: (id) => onProfileSelected(id?.isEmpty == true ? null : id),
        ),
        const SizedBox(height: 4),
        Text(
          t.periodProductProfileHistoryHint,
          style: AppTheme.f(11, color: Theme.of(context).hintColor, height: 1.35),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            OutlinedButton.icon(
              key: const ValueKey('period-product-profile-add'),
              onPressed: () => _editProfile(context),
              icon: const Icon(Icons.add, size: 18),
              label: Text(t.periodProductAddProfile),
            ),
            if (selectedProfile != null)
              TextButton.icon(
                key: const ValueKey('period-product-profile-edit'),
                onPressed: () => _editProfile(context, selectedProfile),
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: Text(t.periodProductEditProfile),
              ),
            if (selectedProfile != null)
              TextButton.icon(
                key: const ValueKey('period-product-profile-remove'),
                onPressed: () => _removeProfile(context, selectedProfile!),
                icon: const Icon(Icons.delete_outline, size: 16),
                label: Text(t.periodProductRemoveProfile),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              key: const ValueKey('period-product-check'),
              onPressed: () => _addEvent(context, PeriodProductAction.checked, selectedProfile),
              icon: const Icon(Icons.visibility_outlined),
              label: Text(t.periodCheckProduct),
            ),
            OutlinedButton.icon(
              key: const ValueKey('period-product-change'),
              onPressed: () => _addEvent(context, PeriodProductAction.changed, selectedProfile),
              icon: const Icon(Icons.sync),
              label: Text(t.periodChangeProduct),
            ),
            OutlinedButton.icon(
              key: const ValueKey('period-product-stop'),
              onPressed: () => _addEvent(context, PeriodProductAction.stopped, selectedProfile),
              icon: const Icon(Icons.stop_circle_outlined),
              label: Text(t.periodProductStop),
            ),
          ],
        ),
        if (timeline.isNotEmpty) ...[
          const SizedBox(height: 8),
          for (final event in timeline)
            Material(
              color: Colors.transparent,
              child: ListTile(
                key: ValueKey('period-product-event-${event.id}'),
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${_actionLabel(event.action)} · ${_productLabel(event.product)}',
                  style: AppTheme.f(
                    12,
                    weight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                subtitle: Text(
                  _eventDetails(context, event),
                  style: AppTheme.f(11, color: Theme.of(context).hintColor),
                ),
                trailing: IconButton(
                  tooltip: t.deleteEntry,
                  onPressed: () => onEventRemoved(event.id),
                  icon: const Icon(Icons.close, size: 16),
                ),
              ),
            ),
        ],
      ],
    );
  }

  Future<void> _editProfile(BuildContext context, [PeriodProductProfile? profile]) async {
    final saved = await showDialog<PeriodProductProfile>(
      context: context,
      builder: (_) => _ProductProfileDialog(product: product, existing: profile),
    );
    if (saved != null) onProfileSaved(saved);
  }

  Future<void> _removeProfile(BuildContext context, PeriodProductProfile profile) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.periodProductRemoveProfile),
        content: Text(t.periodProductRemoveProfileConfirmation),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(t.periodProductRemoveProfile),
          ),
        ],
      ),
    );
    if (confirmed == true) onProfileRemoved(profile.id);
  }

  Future<void> _addEvent(
    BuildContext context,
    PeriodProductAction action,
    PeriodProductProfile? profile,
  ) async {
    _ProductReading? reading;
    if (action != PeriodProductAction.stopped) {
      reading = await showModalBottomSheet<_ProductReading>(
        context: context,
        isScrollControlled: true,
        builder: (_) => _ProductReadingSheet(product: product, profile: profile, action: action),
      );
      if (reading == null) return;
    }
    final now = DateTime.now();
    final at = DateTime(
      eventDate.year,
      eventDate.month,
      eventDate.day,
      now.hour,
      now.minute,
      now.second,
      now.millisecond,
      now.microsecond,
    );
    onEventAdded(
      PeriodProductEvent(
        id: 'period-product-${at.microsecondsSinceEpoch}-${events.length}',
        at: at,
        product: product,
        action: action,
        fullnessPercent: reading?.fullnessPercent,
        measuredMl: reading?.measuredMl,
        profileId: profile?.id,
        profileName: profile?.name,
        profileCapacityMl: profile?.capacityMl,
        profileAbsorbency: profile?.absorbency,
      ),
    );
  }

  String _eventDetails(BuildContext context, PeriodProductEvent event) {
    final details = <String>[];
    if (event.profileName != null) details.add(event.profileName!);
    if (event.measuredMl != null) {
      details.add(t.periodProductEventVolume(event.measuredMl!.round()));
    } else if (event.fullnessPercent != null) {
      details.add(t.periodProductEventFullness(event.fullnessPercent!.round()));
    }
    details.add(MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(event.at)));
    return details.join(' · ');
  }

  String _profileLabel(PeriodProductProfile profile) {
    if (profile.capacityMl != null) {
      return '${profile.name} · ${profile.capacityMl!.round()} mL';
    }
    if (profile.absorbency != null) {
      return '${profile.name} · ${_absorbencyLabel(profile.absorbency!)}';
    }
    return profile.name;
  }

  String _actionLabel(PeriodProductAction action) => switch (action) {
    PeriodProductAction.checked => t.periodProductChecked,
    PeriodProductAction.changed => t.periodProductChanged,
    PeriodProductAction.stopped => t.periodProductStopped,
  };

  String _productLabel(PeriodProduct product) => switch (product) {
    PeriodProduct.pad => t.periodProductPad,
    PeriodProduct.tampon => t.periodProductTampon,
    PeriodProduct.cup => t.periodProductCup,
    PeriodProduct.disc => t.periodProductDisc,
    PeriodProduct.other => t.periodProductOther,
  };

  String _absorbencyLabel(PeriodProductAbsorbency absorbency) => switch (absorbency) {
    PeriodProductAbsorbency.light => t.periodProductAbsorbencyLight,
    PeriodProductAbsorbency.regular => t.periodProductAbsorbencyRegular,
    PeriodProductAbsorbency.superAbsorbency => t.periodProductAbsorbencySuper,
    PeriodProductAbsorbency.superPlus => t.periodProductAbsorbencySuperPlus,
  };
}

class _ProductProfileDialog extends StatefulWidget {
  const _ProductProfileDialog({required this.product, this.existing});

  final PeriodProduct product;
  final PeriodProductProfile? existing;

  @override
  State<_ProductProfileDialog> createState() => _ProductProfileDialogState();
}

class _ProductProfileDialogState extends State<_ProductProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _capacityController;
  PeriodProductAbsorbency? _absorbency;
  bool _invalid = false;

  bool get _hasCapacity => widget.product == PeriodProduct.cup || widget.product == PeriodProduct.disc;

  bool get _hasAbsorbency => widget.product == PeriodProduct.pad || widget.product == PeriodProduct.tampon;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _capacityController = TextEditingController(text: widget.existing?.capacityMl?.toString() ?? '');
    _absorbency = widget.existing?.absorbency;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.existing == null ? t.periodProductAddProfile : t.periodProductEditProfile),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            key: const ValueKey('period-product-profile-name'),
            controller: _nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: t.periodProductProfileName,
              errorText: _invalid && _nameController.text.trim().isEmpty
                  ? t.periodProductRequiredValue
                  : null,
            ),
          ),
          if (_hasCapacity) ...[
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('period-product-profile-capacity'),
              controller: _capacityController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: t.periodProductCapacityMl,
                suffixText: 'mL',
                errorText: _invalid && _validCapacity == null ? t.periodProductRequiredValue : null,
              ),
            ),
          ],
          if (_hasAbsorbency) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<PeriodProductAbsorbency>(
              initialValue: _absorbency,
              decoration: InputDecoration(
                labelText: t.periodProductAbsorbency,
                errorText: _invalid && _absorbency == null ? t.periodProductRequiredValue : null,
              ),
              items: [
                for (final level in PeriodProductAbsorbency.values)
                  DropdownMenuItem(value: level, child: Text(_absorbencyName(level))),
              ],
              onChanged: (value) => setState(() => _absorbency = value),
            ),
          ],
        ],
      ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
      FilledButton(key: const ValueKey('period-product-profile-save'), onPressed: _save, child: Text(t.save)),
    ],
  );

  double? get _validCapacity {
    final value = double.tryParse(_capacityController.text.trim());
    return value != null && value > 0 ? value : null;
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty || (_hasCapacity && _validCapacity == null) || (_hasAbsorbency && _absorbency == null)) {
      setState(() => _invalid = true);
      return;
    }
    final id = widget.existing?.id ?? 'period-product-profile-${DateTime.now().microsecondsSinceEpoch}';
    Navigator.pop(
      context,
      PeriodProductProfile(
        id: id,
        product: widget.product,
        name: name,
        capacityMl: _hasCapacity ? _validCapacity : null,
        absorbency: _hasAbsorbency ? _absorbency : null,
      ),
    );
  }

  String _absorbencyName(PeriodProductAbsorbency absorbency) => switch (absorbency) {
    PeriodProductAbsorbency.light => t.periodProductAbsorbencyLight,
    PeriodProductAbsorbency.regular => t.periodProductAbsorbencyRegular,
    PeriodProductAbsorbency.superAbsorbency => t.periodProductAbsorbencySuper,
    PeriodProductAbsorbency.superPlus => t.periodProductAbsorbencySuperPlus,
  };
}

class _ProductReadingSheet extends StatefulWidget {
  const _ProductReadingSheet({required this.product, required this.action, this.profile});

  final PeriodProduct product;
  final PeriodProductAction action;
  final PeriodProductProfile? profile;

  @override
  State<_ProductReadingSheet> createState() => _ProductReadingSheetState();
}

class _ProductReadingSheetState extends State<_ProductReadingSheet> {
  late final TextEditingController _volumeController;
  int? _fullnessPercent;
  bool _invalidVolume = false;
  bool _invalidFullness = false;

  bool get _usesMeasuredVolume =>
      (widget.product == PeriodProduct.cup || widget.product == PeriodProduct.disc) &&
      (widget.profile?.capacityMl ?? 0) > 0;

  @override
  void initState() {
    super.initState();
    _volumeController = TextEditingController();
  }

  @override
  void dispose() {
    _volumeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.action == PeriodProductAction.checked
                ? t.periodProductCheckReadingTitle
                : t.periodProductChangeReadingTitle,
            style: AppTheme.f(18, weight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            widget.action == PeriodProductAction.checked
                ? t.periodProductCheckReadingHint
                : t.periodProductChangeReadingHint,
            style: AppTheme.f(12, color: Theme.of(context).hintColor),
          ),
          const SizedBox(height: 16),
          if (_usesMeasuredVolume) ...[
            TextField(
              key: const ValueKey('period-product-reading-volume'),
              controller: _volumeController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: t.periodProductReadingVolume,
                suffixText: 'mL',
                errorText: _invalidVolume ? t.periodProductRequiredValue : null,
                helperText: t.periodProductCapacityHint(widget.profile!.capacityMl!.round()),
              ),
              onChanged: (_) {
                if (_invalidVolume) setState(() => _invalidVolume = false);
              },
            ),
          ] else ...[
            Text(t.periodProductFullness, style: AppTheme.f(13, weight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final percent in [0, 25, 50, 75, 100])
                  ChoiceChip(
                    key: ValueKey('period-product-fullness-$percent'),
                    label: Text('$percent%'),
                    selected: _fullnessPercent == percent,
                    onSelected: (_) => setState(() {
                      _fullnessPercent = percent;
                      _invalidFullness = false;
                    }),
                  ),
              ],
            ),
            if (_invalidFullness)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  t.periodProductRequiredValue,
                  style: AppTheme.f(11, color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              TextButton(onPressed: () => Navigator.pop(context), child: Text(t.cancel)),
              const Spacer(),
              TextButton(
                key: const ValueKey('period-product-reading-skip'),
                onPressed: () => Navigator.pop(context, const _ProductReading()),
                child: Text(t.periodProductSaveWithoutReading),
              ),
              FilledButton(
                key: const ValueKey('period-product-reading-save'),
                onPressed: _saveReading,
                child: Text(t.save),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  void _saveReading() {
    if (_usesMeasuredVolume) {
      final volume = double.tryParse(_volumeController.text.trim());
      if (volume == null || volume < 0) {
        setState(() => _invalidVolume = true);
        return;
      }
      final percent = (volume / widget.profile!.capacityMl! * 100).clamp(0, 100).toDouble();
      Navigator.pop(context, _ProductReading(measuredMl: volume, fullnessPercent: percent));
      return;
    }
    final fullnessPercent = _fullnessPercent;
    if (fullnessPercent == null) {
      setState(() => _invalidFullness = true);
      return;
    }
    Navigator.pop(context, _ProductReading(fullnessPercent: fullnessPercent.toDouble()));
  }
}

class _ProductReading {
  const _ProductReading({this.measuredMl, this.fullnessPercent});

  final double? measuredMl;
  final double? fullnessPercent;
}
