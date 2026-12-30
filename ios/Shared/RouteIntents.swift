import AppIntents

@MainActor
enum AppRoute {
  static var open: ((String) -> Void)?
}

@available(iOS 16.0, *)
struct StartWorkoutIntent: AppIntent {
  static let title: LocalizedStringResource = "intent_start"
  static let openAppWhenRun = true

  @MainActor
  func perform() async throws -> some IntentResult {
    AppRoute.open?("today")
    return .result()
  }
}

@available(iOS 16.0, *)
struct GymPassIntent: AppIntent {
  static let title: LocalizedStringResource = "intent_pass"
  static let openAppWhenRun = true

  @MainActor
  func perform() async throws -> some IntentResult {
    AppRoute.open?("pass")
    return .result()
  }
}
