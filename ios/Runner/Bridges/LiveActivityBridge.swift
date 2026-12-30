import ActivityKit
import Flutter

enum LiveActivityBridge {
  @MainActor private static var channels: [String: FlutterMethodChannel] = [:]
  @MainActor private static var ready: Set<String> = []

  @MainActor
  static func prepare() {
    LiveActions.deliver = deliver
  }

  @MainActor
  static func register(with messenger: FlutterBinaryMessenger) {
    for kind in ["live", "live_recovery"] {
      let channel = FlutterMethodChannel(name: "gymmane/\(kind)", binaryMessenger: messenger)
      channel.setMethodCallHandler { call, result in handle(kind, call, result) }
      channels[kind] = channel
    }
  }

  @MainActor
  private static func handle(_ kind: String, _ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    guard #available(iOS 16.2, *) else {
      result(call.method == "supported" ? false : nil)
      return
    }
    switch call.method {
    case "supported":
      result(ActivityAuthorizationInfo().areActivitiesEnabled)
    case "takePending":
      ready.insert(kind)
      result(LivePending.take(kind))
    case "update":
      guard let args = call.arguments as? [String: Any] else {
        result(FlutterError(code: "bad-args", message: "missing state", details: nil))
        return
      }
      LivePending.remember(kind, args)
      Task {
        await LiveCards.update(kind, args)
        result(nil)
      }
    case "end":
      LivePending.forget(kind)
      Task {
        await LiveCards.end(kind)
        result(nil)
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  @MainActor
  private static func deliver(_ kind: String, _ id: String) async {
    guard #available(iOS 16.2, *) else { return }
    guard ready.contains(kind), let channel = channels[kind] else {
      LivePending.add(kind, id)
      await LiveCards.wait(kind, id)
      for _ in 0..<20 where LivePending.waits(kind) {
        try? await Task.sleep(nanoseconds: 250_000_000)
      }
      if !LivePending.waits(kind) { try? await Task.sleep(nanoseconds: 1_200_000_000) }
      return
    }
    await withCheckedContinuation { (done: CheckedContinuation<Void, Never>) in
      channel.invokeMethod("action", arguments: id) { _ in done.resume() }
    }
    try? await Task.sleep(nanoseconds: 1_200_000_000)
  }
}

private enum LivePending {
  private static let store = UserDefaults.standard

  private static func key(_ kind: String) -> String { "\(kind)_pending" }

  static func remember(_ kind: String, _ args: [String: Any]) {
    store.set(args.filter { ["index", "progress", "session"].contains($0.key) && !($0.value is NSNull) }, forKey: key(kind))
  }

  static func add(_ kind: String, _ id: String) {
    guard var saved = store.dictionary(forKey: key(kind)) else { return }
    saved["ids"] = (saved["ids"] as? [String] ?? []) + [id]
    saved["at"] = (saved["at"] as? [Int] ?? []) + [Int(Date().timeIntervalSince1970 * 1000)]
    store.set(saved, forKey: key(kind))
  }

  static func take(_ kind: String) -> [String: Any]? {
    guard var saved = store.dictionary(forKey: key(kind)), saved["ids"] != nil else { return nil }
    let taken = saved
    saved["ids"] = nil
    saved["at"] = nil
    store.set(saved, forKey: key(kind))
    return taken
  }

  static func waits(_ kind: String) -> Bool { store.dictionary(forKey: key(kind))?["ids"] != nil }

  static func forget(_ kind: String) { store.removeObject(forKey: key(kind)) }
}

@available(iOS 16.2, *)
@MainActor
private enum LiveCards {
  static func update(_ kind: String, _ args: [String: Any]) async {
    let shown = activities(kind)
    let content = state(args, before: shown.first?.content.state)
    if let activity = shown.first {
      await activity.update(content)
      return
    }
    guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
    do {
      _ = try Activity.request(attributes: LiveCard(kind: kind), content: content, pushType: nil)
    } catch {
      NSLog("Live Activity request failed: \(error.localizedDescription)")
    }
  }

  static func wait(_ kind: String, _ id: String) async {
    var shown = activities(kind)
    for _ in 0..<10 where shown.isEmpty {
      try? await Task.sleep(nanoseconds: 200_000_000)
      shown = activities(kind)
    }
    for activity in shown where LivePending.waits(kind) {
      var state = activity.content.state
      state.waiting = id
      await activity.update(ActivityContent(state: state, staleDate: activity.content.staleDate))
    }
  }

  static func end(_ kind: String) async {
    for activity in Activity<LiveCard>.activities where activity.attributes.kind == kind {
      await activity.end(nil, dismissalPolicy: .immediate)
    }
  }

  private static func activities(_ kind: String) -> [Activity<LiveCard>] {
    Activity<LiveCard>.activities.filter {
      $0.attributes.kind == kind && ($0.activityState == .active || $0.activityState == .stale)
    }
  }

  private static func state(
    _ args: [String: Any], before: LiveCard.ContentState?
  ) -> ActivityContent<LiveCard.ContentState> {
    let now = Date()
    let restEnd = (args["resting"] as? Bool ?? false) ? date(args["restEnd"]) : nil
    let index = args["index"] as? Int ?? 0
    let resting = before?.index == index && (before?.restEnd).map { $0 > now } ?? false
    let state = LiveCard.ContentState(
      title: args["title"] as? String ?? "GymMane",
      detail: args["detail"] as? String ?? "",
      chip: args["chip"] as? String ?? "",
      index: index,
      segments: args["segments"] as? [Int] ?? [],
      done: args["done"] as? [Bool] ?? [],
      progress: args["progress"] as? Int ?? 0,
      startedAt: date(args["startedAt"]),
      elapsed: args["elapsed"] as? Int ?? 0,
      restStart: restEnd == nil ? nil : resting ? before?.restStart ?? now : now,
      restEnd: restEnd,
      restLabel: args["restLabel"] as? String ?? "",
      paused: args["paused"] as? Bool ?? false,
      actions: actions(args["actions"]),
      afterRest: actions(args["afterRest"]),
      waiting: nil)
    return ActivityContent(state: state, staleDate: restEnd.flatMap { $0 > now ? $0 : nil })
  }

  private static func date(_ raw: Any?) -> Date? {
    guard let ms = (raw as? NSNumber)?.doubleValue, ms > 0 else { return nil }
    return Date(timeIntervalSince1970: ms / 1000)
  }

  private static func actions(_ raw: Any?) -> [LiveCard.Action] {
    (raw as? [[String: Any]] ?? []).compactMap {
      guard let id = $0["id"] as? String, let name = $0["name"] as? String else { return nil }
      return LiveCard.Action(id: id, name: name)
    }
  }
}
