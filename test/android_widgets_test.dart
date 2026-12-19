import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _main = 'android/app/src/main';
const _wide = 'large|extraLarge|extraLargeLong';

void main() {
  final infos = Directory('$_main/res/xml')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('_widget_info.xml'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  String? attr(String xml, String name) => RegExp('$name="([^"]*)"').firstMatch(xml)?.group(1);
  String name(File f) => f.uri.pathSegments.last.replaceAll('_widget_info.xml', '');

  test('every home widget ships a preview the launcher can inflate', () {
    expect(infos.length, 10);
    for (final info in infos) {
      final xml = info.readAsStringSync();
      final preview = attr(xml, 'android:previewLayout');
      expect(preview, '@layout/widget_preview_${name(info)}', reason: name(info));
      final layout = File('$_main/res/${preview!.substring(1)}.xml').readAsStringSync();
      final image = attr(layout, 'android:src')!;
      expect(attr(xml, 'android:previewImage'), image, reason: name(info));
      expect(File('$_main/res/drawable-nodpi/${image.split('/').last}.png').existsSync(), isTrue, reason: image);
      expect(attr(xml, 'android:description'), '@string/widget_description', reason: name(info));
      expect(attr(xml, 'android:minResizeWidth'), isNotNull, reason: name(info));
      expect(attr(xml, 'android:minResizeHeight'), isNotNull, reason: name(info));
    }
  });

  test('One UI only offers the sizes each widget looks right in', () {
    for (final info in infos) {
      final xml = info.readAsStringSync();
      final tiny = name(info) == 'today_mini';
      expect(attr(xml, 'app:widgetStyle'), tiny ? isNull : 'colorful', reason: name(info));
      expect(attr(xml, 'app:widgetSize'), tiny
          ? isNull
          : attr(xml, 'android:targetCellWidth') == '4'
              ? _wide
              : 'medium|$_wide', reason: name(info));
      expect(attr(xml, 'android:minResizeWidth'), attr(xml, 'android:minWidth'), reason: name(info));
    }
  });

  test('every widget layout has the background One UI blurs, by day and by night', () {
    final layouts = {for (final i in infos) attr(i.readAsStringSync(), 'android:initialLayout')!.split('/').last};
    for (final layout in layouts) {
      for (final folder in ['layout', 'layout-night']) {
        final xml = File('$_main/res/$folder/$layout.xml').readAsStringSync();
        expect('@android:id/background'.allMatches(xml).length, 1, reason: '$folder/$layout');
        for (final id in ['widget_bg', 'widget_bg_night', 'widget_image', 'widget_image_night']) {
          expect('"@+id/$id"'.allMatches(xml).length, 1, reason: '$folder/$layout $id');
        }
      }
    }
  });

  test('every widget is registered with its own name', () {
    final manifest = File('$_main/AndroidManifest.xml').readAsStringSync();
    for (final folder in ['values', 'values-es']) {
      final strings = File('$_main/res/$folder/widgets.xml').readAsStringSync();
      final names = <String>{};
      for (final info in infos) {
        final receiver = manifest
            .split('<receiver')
            .singleWhere((r) => r.contains('@xml/${name(info)}_widget_info"'));
        final label = attr(receiver, 'android:label')!.split('/').last;
        names.add(RegExp('name="$label">([^<]+)<').firstMatch(strings)!.group(1)!);
      }
      expect(names.length, infos.length, reason: folder);
    }
  });
}
