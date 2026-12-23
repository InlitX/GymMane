import AVFoundation
import Accelerate
import Flutter
import Photos

enum VideoBridge {
  private static let worker = DispatchQueue(label: "com.gymmane.app.video")
  private static var writer: Mp4Writer?

  static func register(with messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "gymmane/video", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "start":
          guard let path = args["path"] as? String else {
            result(failure("path"))
            return
          }
          let width = args["width"] as? Int ?? 1080
          let height = args["height"] as? Int ?? 1920
          let fps = args["fps"] as? Int ?? 30
          run(result) {
            writer?.cancel()
            writer = nil
            writer = try Mp4Writer(path: path, width: width, height: height, fps: fps)
            return true
          }
        case "frame":
          guard let rgba = args["rgba"] as? FlutterStandardTypedData else {
            result(failure("rgba"))
            return
          }
          let stride = args["stride"] as? Int ?? 0
          run(result) {
            guard let writer = writer else { throw VideoError.notStarted }
            try writer.frame(rgba.data, stride: stride)
            return true
          }
        case "finish":
          run(result) {
            guard let current = writer else { throw VideoError.notStarted }
            writer = nil
            return try current.finish()
          }
        case "cancel":
          run(result) {
            writer?.cancel()
            writer = nil
            return true
          }
        case "save":
          guard let path = args["path"] as? String else {
            result(failure("path"))
            return
          }
          save(URL(fileURLWithPath: path), result)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
  }

  private static func failure(_ message: String) -> FlutterError {
    FlutterError(code: "video", message: message, details: nil)
  }

  private static func run(_ result: @escaping FlutterResult, _ work: @escaping () throws -> Any) {
    worker.async {
      let reply: Any
      do {
        reply = try work()
      } catch {
        reply = failure(error.localizedDescription)
      }
      DispatchQueue.main.async { result(reply) }
    }
  }

  private static func save(_ file: URL, _ result: @escaping FlutterResult) {
    PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
      guard status == .authorized || status == .limited else {
        DispatchQueue.main.async { result(false) }
        return
      }
      PHPhotoLibrary.shared().performChanges({
        PHAssetCreationRequest.forAsset().addResource(with: .video, fileURL: file, options: nil)
      }, completionHandler: { saved, _ in
        DispatchQueue.main.async { result(saved) }
      })
    }
  }
}

private enum VideoError: Error {
  case notStarted
  case frameSize
  case buffer
  case stalled
}

private final class Mp4Writer {
  private let url: URL
  private let width: Int
  private let height: Int
  private let fps: Int32
  private let writer: AVAssetWriter
  private let input: AVAssetWriterInput
  private let adaptor: AVAssetWriterInputPixelBufferAdaptor
  private var count: Int64 = 0

  init(path: String, width: Int, height: Int, fps: Int) throws {
    let url = URL(fileURLWithPath: path)
    try? FileManager.default.removeItem(at: url)
    let writer = try AVAssetWriter(outputURL: url, fileType: .mp4)
    let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
      AVVideoCodecKey: AVVideoCodecType.h264,
      AVVideoWidthKey: width,
      AVVideoHeightKey: height,
      AVVideoCompressionPropertiesKey: [
        AVVideoAverageBitRateKey: 10_000_000,
        AVVideoMaxKeyFrameIntervalKey: fps,
      ],
    ])
    input.expectsMediaDataInRealTime = false
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(
      assetWriterInput: input,
      sourcePixelBufferAttributes: [
        kCVPixelBufferPixelFormatTypeKey as String: Int(kCVPixelFormatType_32BGRA),
        kCVPixelBufferWidthKey as String: width,
        kCVPixelBufferHeightKey as String: height,
      ]
    )
    guard writer.canAdd(input) else { throw VideoError.buffer }
    writer.add(input)
    guard writer.startWriting() else { throw writer.error ?? VideoError.buffer }
    writer.startSession(atSourceTime: .zero)
    self.url = url
    self.width = width
    self.height = height
    self.fps = Int32(fps)
    self.writer = writer
    self.input = input
    self.adaptor = adaptor
  }

  func frame(_ rgba: Data, stride: Int) throws {
    let rowBytes = (stride > 0 ? stride : width) * 4
    guard rowBytes >= width * 4, rgba.count >= rowBytes * height else { throw VideoError.frameSize }
    try waitForInput()
    guard let pool = adaptor.pixelBufferPool else { throw writer.error ?? VideoError.buffer }
    var created: CVPixelBuffer?
    CVPixelBufferPoolCreatePixelBuffer(nil, pool, &created)
    guard let buffer = created else { throw VideoError.buffer }
    try fill(buffer, from: rgba, rowBytes: rowBytes)
    guard adaptor.append(buffer, withPresentationTime: CMTime(value: count, timescale: fps)) else {
      throw writer.error ?? VideoError.buffer
    }
    count += 1
  }

  func finish() throws -> String {
    input.markAsFinished()
    writer.endSession(atSourceTime: CMTime(value: count, timescale: fps))
    let done = DispatchSemaphore(value: 0)
    writer.finishWriting { done.signal() }
    done.wait()
    guard writer.status == .completed else { throw writer.error ?? VideoError.buffer }
    return url.path
  }

  func cancel() {
    if writer.status == .writing { writer.cancelWriting() }
    try? FileManager.default.removeItem(at: url)
  }

  private func waitForInput() throws {
    var tries = 0
    while !input.isReadyForMoreMediaData {
      guard writer.status == .writing, tries < 5000 else { throw writer.error ?? VideoError.stalled }
      tries += 1
      usleep(2000)
    }
  }

  private func fill(_ buffer: CVPixelBuffer, from rgba: Data, rowBytes: Int) throws {
    CVPixelBufferLockBaseAddress(buffer, [])
    defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
    guard let base = CVPixelBufferGetBaseAddress(buffer) else { throw VideoError.buffer }
    var target = vImage_Buffer(
      data: base,
      height: vImagePixelCount(height),
      width: vImagePixelCount(width),
      rowBytes: CVPixelBufferGetBytesPerRow(buffer)
    )
    let status: vImage_Error = rgba.withUnsafeBytes { raw in
      guard let start = raw.baseAddress else { return kvImageNullPointerArgument }
      var source = vImage_Buffer(
        data: UnsafeMutableRawPointer(mutating: start),
        height: vImagePixelCount(height),
        width: vImagePixelCount(width),
        rowBytes: rowBytes
      )
      let order: [UInt8] = [2, 1, 0, 3]
      return vImagePermuteChannels_ARGB8888(&source, &target, order, vImage_Flags(kvImageNoFlags))
    }
    guard status == kvImageNoError else { throw VideoError.buffer }
  }
}
