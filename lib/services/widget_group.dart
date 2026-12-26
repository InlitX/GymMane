import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';

class WidgetGroup {
  WidgetGroup._();

  static const _channel = MethodChannel('gymmane/widgets');
  static String id = 'group.com.gymmane.app';
  static String? _path;

  static Future<String?> open() async {
    if (_path != null) return _path;
    try {
      final group = await _channel.invokeMapMethod<String, String>('group');
      final (found, path) = (group?['id'], group?['path']);
      if (found == null || path == null) return null;
      await HomeWidget.setAppGroupId(found);
      id = found;
      return _path = path;
    } catch (e) {
      debugPrint('WidgetGroup.open falló: $e');
      return null;
    }
  }
}
