import CoreMotion
import Flutter
import Foundation

enum ShakeBridge {
  private static let motion = CMMotionManager()
  private static var channel: FlutterMethodChannel?
  private static var peaks = 0
  private static var firstPeak: TimeInterval = 0
  private static var lastPeak: TimeInterval = 0
  private static var lastShake: TimeInterval = 0
  private static var push = 0.0

  static func register(with messenger: FlutterBinaryMessenger) {
    let shakes = FlutterMethodChannel(name: "gymmane/shake", binaryMessenger: messenger)
    shakes.setMethodCallHandler { call, result in
      switch call.method {
      case "start":
        result(start())
      case "stop":
        motion.stopAccelerometerUpdates()
        result(true)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    channel = shakes
  }

  private static func start() -> Bool {
    guard motion.isAccelerometerAvailable else { return false }
    if motion.isAccelerometerActive { return true }
    motion.accelerometerUpdateInterval = 0.02
    motion.startAccelerometerUpdates(to: .main) { data, _ in
      guard let data = data else { return }
      moved(data.acceleration, at: data.timestamp)
    }
    return true
  }

  private static func moved(_ a: CMAcceleration, at now: TimeInterval) {
    let force = (a.x * a.x + a.y * a.y + a.z * a.z).squareRoot()
    guard force >= 2.2, now - lastPeak >= 0.09 else { return }
    if now - firstPeak > 0.9 {
      peaks = 0
      firstPeak = now
      push = 0
    }
    peaks += 1
    lastPeak = now
    if abs(a.x) > abs(push) { push = a.x }
    guard peaks >= 2, now - lastShake > 1.2 else { return }
    lastShake = now
    peaks = 0
    channel?.invokeMethod("shake", arguments: push > 0 ? 1 : -1)
  }
}
