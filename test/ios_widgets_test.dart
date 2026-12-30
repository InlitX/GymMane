import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/home_widget_bridge.dart';
import 'package:gymmane/services/widget_group.dart';

String _read(String path) => File(path).readAsStringSync();

void main() {
  final swift = [
    for (final f in Directory('ios/GymManeWidgets').listSync(recursive: true).whereType<File>())
      if (f.path.endsWith('.swift')) f.readAsStringSync(),
  ].join('\n');
  final dart = [
    for (final f in ['home_widget_bridge', 'nutrition_widgets', 'widget_facts', 'steps_widget'])
      _read('lib/services/$f.dart'),
  ].join('\n');

  test('every iPhone widget is reloaded by the app', () {
    final kinds = {for (final m in RegExp(r'case \w+ = "(\w+Widget)"').allMatches(swift)) m[1]!};
    expect(kinds, hasLength(12));
    for (final kind in kinds) {
      expect(HomeWidgetBridge.providers, contains('${kind}Provider'));
    }
  });

  test('every value the iPhone widgets read is written by the app', () {
    final keys = {
      for (final m in RegExp(r'(?:forKey: |text\(|number\()([^)]*)\)').allMatches(swift))
        for (final k in RegExp(r'"([a-z]+_\w+)"').allMatches(m[1]!)) k[1]!,
    };
    expect(keys, containsAll(['widget_card', 'day_cutoff', 'art_facts', 'art_tones', 'steps_goal']));
    for (final key in keys) {
      final base = key.replaceFirst(RegExp(r'_night$'), '');
      expect(dart.contains("'$key'") || dart.contains("'${base}_night'") || dart.contains("'${base.split('_').last}':"), isTrue, reason: key);
    }
  });

  test('every Swift file of the iPhone app is in the Xcode project', () {
    final project = _read('ios/Runner.xcodeproj/project.pbxproj');
    for (final root in ['Runner', 'Shared', 'GymManeWidgets']) {
      for (final f in Directory('ios/$root').listSync(recursive: true).whereType<File>()) {
        final name = f.uri.pathSegments.last;
        if (!name.endsWith('.swift') || name == 'GeneratedPluginRegistrant.swift') continue;
        final times = '/* $name in Sources */ = {'.allMatches(project).length;
        expect(times, root == 'Shared' ? 2 : 1, reason: f.path);
      }
    }
  });

  test('every channel the app talks to exists on the iPhone', () {
    final native = [
      for (final f in Directory('ios/Runner/Bridges').listSync().whereType<File>()) f.readAsStringSync(),
    ].join('\n');
    for (final name in ['backup', 'sounds', 'device', 'widgets', 'open', 'incoming']) {
      expect(native, contains('"gymmane/$name"'));
    }
    expect(native, contains('["live", "live_recovery"]'));
    for (final m in RegExp(r"_channel\.invoke\w*(?:<[^(]*>)?\('(\w+)'").allMatches(
      _read('lib/services/auto_backup.dart') + _read('lib/services/live_channel.dart'),
    )) {
      expect(native, contains('case "${m[1]}"'), reason: m[1]);
    }
    for (final m in RegExp(r"_sounds\s*\.invoke\w*(?:<[^(]*>)?\('(\w+)'").allMatches(_read('lib/services/notif_sound.dart'))) {
      expect(native, contains('case "${m[1]}"'), reason: m[1]);
    }
  });

  test('every widget text exists in every language', () {
    final used = {
      for (final m in RegExp(r'"(widget_\w+_(?:name|desc)|widget_open_app|intent_\w+)"').allMatches(swift)) m[1]!,
      for (final m in RegExp(r'"(widget_\w+)_name"').allMatches(swift)) '${m[1]}_desc',
    };
    final folders = Directory('ios/GymManeWidgets').listSync().where((d) => d.path.endsWith('.lproj')).toList();
    expect(folders, hasLength(22));
    for (final folder in folders) {
      final strings = _read('${folder.path}/Localizable.strings');
      for (final key in used) {
        expect(strings, contains('"$key" = "'), reason: folder.path);
      }
    }
  });

  testWidgets('the app group is the one the signer left, and none is not an error', (tester) async {
    final calls = <String>[];
    Object? group;
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(const MethodChannel('gymmane/widgets'), (_) async => group);
    messenger.setMockMethodCallHandler(const MethodChannel('home_widget'), (call) async {
      calls.add('${call.method} ${call.arguments}');
      return true;
    });
    expect(await WidgetGroup.open(), isNull);
    expect(calls, isEmpty);
    group = {'id': 'group.com.gymmane.app.TEAM', 'path': '/shared'};
    expect(await WidgetGroup.open(), '/shared');
    expect(WidgetGroup.id, 'group.com.gymmane.app.TEAM');
    expect(calls.single, contains('group.com.gymmane.app.TEAM'));
  });
}
