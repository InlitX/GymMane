import 'package:flutter/foundation.dart';

class PeerLink {
  PeerLink._();

  static final PeerLink instance = PeerLink._();

  final ValueNotifier<bool> connected = ValueNotifier(false);

  Future<void> init({required bool watch}) async {}
}
