import AppIntents
import WidgetKit

@available(iOS 17.0, *)
struct AddNutritionIntent: AppIntent {
  static let title: LocalizedStringResource = "GymMane"
  static let isDiscoverable = false

  @Parameter(title: "vessel")
  var vessel: String

  init() {}

  init(vessel: Vessel) {
    self.vessel = vessel.rawValue
  }

  func perform() async throws -> some IntentResult {
    if let vessel = Vessel(rawValue: vessel) { WidgetStore(at: Date()).add(vessel) }
    return .result()
  }
}
