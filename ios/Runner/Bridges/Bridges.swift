import Flutter

enum Bridges {
  @MainActor
  static func register(with messenger: FlutterBinaryMessenger) {
    GalleryBridge.register(with: messenger)
    ScreenBridge.register(with: messenger)
    WidgetBridge.register(with: messenger)
    LiveActivityBridge.register(with: messenger)
    BackupBridge.register(with: messenger)
    SoundBridge.register(with: messenger)
    DeviceBridge.register(with: messenger)
    VoiceBridge.register(with: messenger)
    IncomingBridge.register(with: messenger)
    HealthBridge.register(with: messenger)
    AppIconBridge.register(with: messenger)
    ShakeBridge.register(with: messenger)
    StrapBridge.register(with: messenger)
    VideoBridge.register(with: messenger)
  }
}
