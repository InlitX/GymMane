import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

const _channel = MethodChannel('gymmane/story');

@visibleForTesting
bool? instagramForTests;

Future<bool> instagramInstalled() async {
  if (instagramForTests != null) return instagramForTests!;
  if (kIsWeb || !Platform.isAndroid) return false;
  try {
    return await _channel.invokeMethod<bool>('available') ?? false;
  } catch (_) {
    return false;
  }
}

String _hex(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

Future<bool> shareInstagramStory(Uint8List? sticker, {File? background, Color? top, Color? bottom}) async {
  try {
    final dir = Directory('${(await getTemporaryDirectory()).path}/stories');
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    dir.createSync(recursive: true);
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final stickerFile = sticker == null ? null : (File('${dir.path}/sticker-$stamp.png')..writeAsBytesSync(sticker, flush: true));
    String? backgroundPath;
    if (background != null) {
      final lower = background.path.toLowerCase();
      final ext = lower.endsWith('.mp4') ? 'mp4' : lower.endsWith('.png') ? 'png' : 'jpg';
      backgroundPath = (await background.copy('${dir.path}/background-$stamp.$ext')).path;
    }
    return await _channel.invokeMethod<bool>('share', {
          'sticker': stickerFile?.path,
          'background': backgroundPath,
          'top': top == null ? null : _hex(top),
          'bottom': bottom == null ? null : _hex(bottom),
        }) ??
        false;
  } catch (_) {
    return false;
  }
}
