import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/liquid_notch.dart';
import 'fit_file.dart';
import 'gpx_file.dart';
import 'workout_import.dart';

Future<List<ParsedSession>?> _pickRoutes({bool many = true}) async {
  final fits = <List<int>>[];
  final gpxs = <String>[];
  try {
    final result = await FilePicker.platform.pickFiles(withData: true, allowMultiple: many);
    if (result == null || result.files.isEmpty) return null;
    for (final picked in result.files) {
      final read = picked.bytes ?? (picked.path == null ? null : await File(picked.path!).readAsBytes());
      if (read == null) continue;
      if (looksLikeFit(read)) {
        fits.add(read);
      } else if (looksLikeGpx(read)) {
        gpxs.add(utf8.decode(read, allowMalformed: true));
      } else if (read.length > 2 && read[0] == 0x50 && read[1] == 0x4B) {
        fits.addAll(fitFilesFromZip(read));
        gpxs.addAll(gpxFilesFromZip(read));
      }
    }
  } catch (_) {
    return const [];
  }
  return [
    ...parseFitFiles(fits, unknownName: t.recapCardLift).sessions,
    ...parseGpxFiles(gpxs).sessions,
  ].where((s) => s.route != null).toList();
}

void _toast(BuildContext context, String text, {bool ok = false}) {
  if (!context.mounted) return;
  final gc = context.gc;
  showNotchToast(context, text,
      icon: ok ? PhosphorIconsRegular.mapTrifold : PhosphorIconsRegular.warningCircle, accent: ok ? gc.accent : gc.textSecondary);
}

Future<void> importRoutes(BuildContext context) async {
  final parsed = await _pickRoutes();
  if (parsed == null || !context.mounted) return;
  if (parsed.isEmpty) return _toast(context, t.routeNoneFound);
  final added = fit.importParsedSessions(parsed);
  if (added == 0) return _toast(context, t.routeAlreadyHere);
  _toast(context, t.routesAdded(added), ok: true);
  if (added == 1) {
    final date = parsed.first.date;
    final s = fit.sessions.where((s) => s.route != null && s.date == date).firstOrNull;
    if (s != null) fit.openWorkout(s);
  }
}

Future<void> addRouteTo(BuildContext context, LoggedSession session) async {
  final parsed = await _pickRoutes(many: false);
  if (parsed == null || !context.mounted) return;
  if (parsed.isEmpty) return _toast(context, t.routeNoneFound);
  fit.attachRoute(session, parsed.first);
}

Future<void> addWatchRoute(BuildContext context, LoggedSession session) async {
  final ok = await fit.pullWatchRoute(session);
  if (!context.mounted) return;
  _toast(context, ok ? t.routesAdded(1) : t.routeWatchNone, ok: ok);
}

final _indoor = RegExp(r'treadmill|indoor|stationary|spin|row|ellip|ski|stair|bike-erg|air-bike|assault');

bool canAddRoute(LoggedSession s) =>
    fit.routesOn && s.route == null && s.exercises.any((e) => fit.loggedDistance(e) && !_indoor.hasMatch('${e.id} ${e.name}'.toLowerCase()));
