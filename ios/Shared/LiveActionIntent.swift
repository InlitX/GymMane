import AppIntents

@MainActor
enum LiveActions {
  static var deliver: ((_ kind: String, _ id: String) async -> Void)?
}

@available(iOS 17.0, *)
struct LiveActionIntent: LiveActivityIntent {
  static let title: LocalizedStringResource = "GymMane"
  static let isDiscoverable = false

  @Parameter(title: "kind")
  var kind: String

  @Parameter(title: "action")
  var action: String

  init() {}

  init(kind: String, action: String) {
    self.kind = kind
    self.action = action
  }

  func perform() async throws -> some IntentResult {
    await LiveActions.deliver?(kind, action)
    return .result()
  }
}
