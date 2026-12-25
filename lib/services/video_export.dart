import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const _channel = MethodChannel('gymmane/video');

bool get videoExportAvailable => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

class VideoWriter {
  VideoWriter._(this.path);

  final String path;
  bool _open = true;

  static Future<VideoWriter> start(String path, {int width = 1080, int height = 1920, int fps = 30}) async {
    await _channel.invokeMethod('start', {'path': path, 'width': width, 'height': height, 'fps': fps});
    return VideoWriter._(path);
  }

  Future<void> frame(Uint8List rgba, int stride) => _channel.invokeMethod('frame', {'rgba': rgba, 'stride': stride});

  Future<String> finish() async {
    _open = false;
    return await _channel.invokeMethod<String>('finish') ?? path;
  }

  Future<void> cancel() async {
    if (!_open) return;
    _open = false;
    try {
      await _channel.invokeMethod('cancel');
    } catch (_) {}
  }
}

Future<bool> saveVideoToGallery(String path, String name) async {
  try {
    return await _channel.invokeMethod<bool>('save', {'path': path, 'name': name}) ?? false;
  } catch (_) {
    return false;
  }
}
