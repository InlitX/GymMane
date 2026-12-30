import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'host.dart';

enum SoundGroup { train, food, other }

class NotifSound {
  NotifSound._();

  static const silent = 'silent';
  static const _channel = MethodChannel('gymmane/device');

  static final Map<SoundGroup, String> uris = {};

  static String uriOf(SoundGroup g) => uris[g] ?? '';

  static bool plays(SoundGroup g) => uriOf(g) != silent;

  static AndroidNotificationSound? soundOf(SoundGroup g) {
    final u = uriOf(g);
    return u.contains('://') ? UriAndroidNotificationSound(u) : null;
  }

  static DarwinNotificationDetails darwin(SoundGroup g) {
    final u = uriOf(g);
    return DarwinNotificationDetails(
      presentAlert: true,
      presentBanner: true,
      presentList: true,
      presentSound: plays(g),
      sound: u.isEmpty || u == silent || u.contains('://') ? null : u,
    );
  }

  static Future<String?> alarm(String path) async {
    if (!onIOS) return null;
    try {
      return await _sounds.invokeMethod<String>('alarm', {'path': path});
    } catch (_) {
      return null;
    }
  }

  static String channelOf(String base, SoundGroup g) {
    final u = uriOf(g);
    if (u.isEmpty) return base;
    if (u == silent) return '${base}_silent';
    var h = 0x811c9dc5;
    for (final c in u.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0xffffffff;
    }
    return '${base}_${h.toRadixString(36)}';
  }

  static Future<({String uri, String name})?> pick(String current) async {
    if (!onMobile) return null;
    try {
      final r = onIOS
          ? await _sounds.invokeMapMethod<String, String>('pick')
          : await _channel.invokeMapMethod<String, String>('pickSound', {'current': current});
      final uri = r?['uri'] ?? '';
      if (uri.isEmpty) return null;
      return (uri: uri, name: r?['name'] ?? '');
    } catch (_) {
      return null;
    }
  }

  static const _sounds = MethodChannel('gymmane/sounds');
  static List<({String uri, String name})>? _list;

  static Future<List<({String uri, String name})>> phoneSounds() async {
    if (_list case final cached?) return cached;
    if (!onMobile) return const [];
    try {
      final raw = await _sounds.invokeListMethod<Map>('list') ?? const [];
      return _list = [
        for (final m in raw) (uri: '${m['uri'] ?? ''}', name: '${m['title'] ?? ''}'),
      ];
    } catch (_) {
      return const [];
    }
  }

  static Future<void> preview(String uri) async {
    if (!onMobile) return;
    try {
      await _sounds.invokeMethod('play', {'uri': uri});
    } catch (_) {}
  }

  static Future<void> stopPreview() async {
    if (!onMobile) return;
    try {
      await _sounds.invokeMethod('stop');
    } catch (_) {}
  }

  static Future<void> dropOld(List<String> bases, Set<String> keep) async {
    if (onIOS) {
      try {
        await _sounds.invokeMethod<void>('keep', {'names': uris.values.toList()});
      } catch (_) {}
      return;
    }
    if (!onAndroid) return;
    try {
      final android = FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      final channels = await android?.getNotificationChannels() ?? const [];
      for (final c in channels) {
        if (keep.contains(c.id)) continue;
        if (bases.any((b) => c.id == b || c.id.startsWith('${b}_'))) {
          await android?.deleteNotificationChannel(channelId: c.id);
        }
      }
    } catch (_) {}
  }
}
