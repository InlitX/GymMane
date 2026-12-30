import Flutter
import UIKit

enum BackupBridge {
  private static let queue = DispatchQueue(label: "gymmane.backup", qos: .utility)
  private static let folderKey = "backup_folder"
  private static let tokenKey = "backup_token"
  @MainActor private static var hold = UIBackgroundTaskIdentifier.invalid

  @MainActor
  static func register(with messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "gymmane/backup", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        let args = call.arguments as? [String: Any] ?? [:]
        let token = args["uri"] as? String ?? ""
        switch call.method {
        case "pick":
          pick(result)
        case "check":
          run(result) { inside(token) { FileManager.default.isWritableFile(atPath: $0.path) } ?? false }
        case "list":
          let prefix = args["prefix"] as? String ?? ""
          run(result) { names(token, prefix) }
        case "read":
          guard let name = args["name"] as? String, let path = args["path"] as? String else { return result(false) }
          run(result) { read(token, name, to: URL(fileURLWithPath: path)) }
        case "write":
          guard let name = args["name"] as? String, let path = args["path"] as? String else { return result(false) }
          let prefix = args["prefix"] as? String ?? ""
          let keep = max(1, args["keep"] as? Int ?? 5)
          run(result) { write(token, URL(fileURLWithPath: path), name, prefix, keep) }
        default:
          result(FlutterMethodNotImplemented)
        }
      }
    NotificationCenter.default.addObserver(
      forName: UIApplication.didEnterBackgroundNotification, object: nil, queue: .main
    ) { _ in MainActor.assumeIsolated { holdOn() } }
    NotificationCenter.default.addObserver(
      forName: UIApplication.willEnterForegroundNotification, object: nil, queue: .main
    ) { _ in MainActor.assumeIsolated { letGo() } }
  }

  private static func run<Value>(_ result: @escaping FlutterResult, _ work: @escaping () -> Value) {
    queue.async {
      let value = work()
      DispatchQueue.main.async { result(value) }
    }
  }

  @MainActor
  private static func pick(_ result: @escaping FlutterResult) {
    FilePicker.pick([.folder], copy: false) { url in
      guard let url, let token = save(url) else { return result(nil) }
      result(["uri": token, "name": FileManager.default.displayName(atPath: url.path)])
    }
  }

  private static func save(_ url: URL) -> String? {
    let open = url.startAccessingSecurityScopedResource()
    defer { if open { url.stopAccessingSecurityScopedResource() } }
    guard let mark = try? url.bookmarkData() else { return nil }
    let token = UUID().uuidString
    UserDefaults.standard.set(mark, forKey: folderKey)
    UserDefaults.standard.set(token, forKey: tokenKey)
    return token
  }

  private static func locate(_ token: String) -> URL? {
    let store = UserDefaults.standard
    guard !token.isEmpty, store.string(forKey: tokenKey) == token, let mark = store.data(forKey: folderKey) else {
      return nil
    }
    var stale = false
    guard let url = try? URL(resolvingBookmarkData: mark, bookmarkDataIsStale: &stale) else { return nil }
    if stale {
      let open = url.startAccessingSecurityScopedResource()
      if let fresh = try? url.bookmarkData() { store.set(fresh, forKey: folderKey) }
      if open { url.stopAccessingSecurityScopedResource() }
    }
    return url
  }

  private static func inside<Value>(_ token: String, _ work: (URL) -> Value?) -> Value? {
    guard let url = locate(token) else { return nil }
    let open = url.startAccessingSecurityScopedResource()
    defer { if open { url.stopAccessingSecurityScopedResource() } }
    return work(url)
  }

  private static func names(_ token: String, _ prefix: String) -> [String] {
    inside(token) { names(in: $0, prefix) } ?? []
  }

  private static func names(in folder: URL, _ prefix: String) -> [String] {
    var found: [String] = []
    NSFileCoordinator().coordinate(readingItemAt: folder, options: [], error: nil) { url in
      found = (try? FileManager.default.contentsOfDirectory(atPath: url.path)) ?? []
    }
    return Set(found.map(visible)).filter { $0.hasPrefix(prefix) && $0.hasSuffix(".zip") }.sorted()
  }

  private static func visible(_ name: String) -> String {
    let cloud = ".icloud"
    return name.hasPrefix(".") && name.hasSuffix(cloud) ? String(name.dropFirst().dropLast(cloud.count)) : name
  }

  private static func read(_ token: String, _ name: String, to target: URL) -> Bool {
    inside(token) { folder in
      copy(from: folder.appendingPathComponent(name), to: target)
    } ?? false
  }

  private static func write(_ token: String, _ source: URL, _ name: String, _ prefix: String, _ keep: Int) -> Bool {
    inside(token) { folder in
      guard copy(from: source, to: folder.appendingPathComponent(name)) else { return false }
      if !prefix.isEmpty { prune(folder, prefix, keep) }
      return true
    } ?? false
  }

  private static func copy(from source: URL, to target: URL) -> Bool {
    var done = false
    NSFileCoordinator().coordinate(
      readingItemAt: source, options: .withoutChanges, writingItemAt: target, options: .forReplacing, error: nil
    ) { from, to in
      guard let data = try? Data(contentsOf: from) else { return }
      done = (try? data.write(to: to)) != nil
      if !done { try? FileManager.default.removeItem(at: to) }
    }
    return done
  }

  private static func prune(_ folder: URL, _ prefix: String, _ keep: Int) {
    for name in names(in: folder, prefix).reversed().dropFirst(keep) {
      let old = folder.appendingPathComponent(name)
      NSFileCoordinator().coordinate(writingItemAt: old, options: .forDeleting, error: nil) { url in
        try? FileManager.default.removeItem(at: url)
      }
    }
  }

  @MainActor
  private static func holdOn() {
    guard hold == .invalid, UserDefaults.standard.data(forKey: folderKey) != nil else { return }
    hold = UIApplication.shared.beginBackgroundTask(withName: "backup") { MainActor.assumeIsolated { letGo() } }
    let mine = hold
    Task {
      try? await Task.sleep(nanoseconds: 20_000_000_000)
      if hold == mine { letGo() }
    }
  }

  @MainActor
  private static func letGo() {
    guard hold != .invalid else { return }
    UIApplication.shared.endBackgroundTask(hold)
    hold = .invalid
  }
}
