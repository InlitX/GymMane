import Flutter

enum WidgetBridge {
  static func register(with messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "gymmane/widgets", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        guard call.method == "group" else {
          result(FlutterMethodNotImplemented)
          return
        }
        result(AppGroup.container.map { ["id": AppGroup.id, "path": $0.path] })
      }
  }
}
