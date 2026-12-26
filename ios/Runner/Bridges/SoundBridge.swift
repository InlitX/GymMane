import AVFoundation
import Flutter

enum SoundBridge {
  private static let queue = DispatchQueue(label: "gymmane.sounds", qos: .userInitiated)
  private static let own = ["Alba", "Coral", "Eco", "Luna", "Nova", "Zen"]
  private static let longest: TimeInterval = 29
  private static var player: AVAudioPlayer?

  @MainActor
  static func register(with messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "gymmane/sounds", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "list":
          result(own.map { ["title": $0, "uri": "\($0).wav"] })
        case "play":
          play(args["uri"] as? String ?? "")
          result(nil)
        case "stop":
          player?.stop()
          player = nil
          result(nil)
        case "pick":
          pick(result)
        case "keep":
          let used = Set(args["names"] as? [String] ?? [])
          queue.async { prune(used) }
          result(nil)
        case "alarm":
          let source = (args["path"] as? String).map { URL(fileURLWithPath: $0) }
          queue.async {
            let name = source.flatMap { convert($0, as: "rest_custom") }
            DispatchQueue.main.async { result(name) }
          }
        default:
          result(FlutterMethodNotImplemented)
        }
      }
  }

  private static func folder() -> URL? {
    guard let library = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask).first else { return nil }
    let sounds = library.appendingPathComponent("Sounds", isDirectory: true)
    try? FileManager.default.createDirectory(at: sounds, withIntermediateDirectories: true)
    return sounds
  }

  private static func play(_ name: String) {
    let file = (name as NSString).lastPathComponent
    let mine = folder()?.appendingPathComponent(file)
    let bundled = Bundle.main.url(forResource: file, withExtension: nil)
    let found = mine.flatMap { FileManager.default.fileExists(atPath: $0.path) ? $0 : nil } ?? bundled
    player?.stop()
    player = found.flatMap { try? AVAudioPlayer(contentsOf: $0) }
    player?.play()
  }

  @MainActor
  private static func pick(_ result: @escaping FlutterResult) {
    FilePicker.pick([.audio], copy: true) { url in
      guard let url else { return result(nil) }
      queue.async {
        let name = convert(url, as: "notif_\(UUID().uuidString.prefix(8))")
        try? FileManager.default.removeItem(at: url)
        let title = url.deletingPathExtension().lastPathComponent
        DispatchQueue.main.async { result(name.map { ["uri": $0, "name": title] }) }
      }
    }
  }

  private static func prune(_ used: Set<String>) {
    guard let folder = folder() else { return }
    let names = (try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? []
    for name in names where name.hasPrefix("notif_") && !used.contains(name) {
      try? FileManager.default.removeItem(at: folder.appendingPathComponent(name))
    }
  }

  private static func convert(_ source: URL, as name: String) -> String? {
    guard let target = folder()?.appendingPathComponent("\(name).caf") else { return nil }
    guard let input = try? AVAudioFile(forReading: source) else { return nil }
    let format = input.processingFormat
    let settings: [String: Any] = [
      AVFormatIDKey: kAudioFormatLinearPCM,
      AVSampleRateKey: format.sampleRate,
      AVNumberOfChannelsKey: format.channelCount,
      AVLinearPCMBitDepthKey: 16,
      AVLinearPCMIsFloatKey: false,
      AVLinearPCMIsBigEndianKey: false,
    ]
    try? FileManager.default.removeItem(at: target)
    do {
      let output = try AVAudioFile(
        forWriting: target, settings: settings, commonFormat: format.commonFormat, interleaved: format.isInterleaved)
      var left = min(input.length, AVAudioFramePosition(longest * format.sampleRate))
      while left > 0 {
        guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: 32_768) else { break }
        try input.read(into: buffer, frameCount: AVAudioFrameCount(min(left, 32_768)))
        guard buffer.frameLength > 0 else { break }
        try output.write(from: buffer)
        left -= AVAudioFramePosition(buffer.frameLength)
      }
      return target.lastPathComponent
    } catch {
      try? FileManager.default.removeItem(at: target)
      return nil
    }
  }
}
