import SwiftUI
import WidgetKit

@available(iOS 18.0, *)
struct StartControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: "StartControl") {
      ControlWidgetButton(action: StartWorkoutIntent()) {
        Label("intent_start", systemImage: "figure.strengthtraining.traditional")
      }
    }
    .displayName("intent_start")
  }
}

@available(iOS 18.0, *)
struct PassControl: ControlWidget {
  var body: some ControlWidgetConfiguration {
    StaticControlConfiguration(kind: "PassControl") {
      ControlWidgetButton(action: GymPassIntent()) {
        Label("intent_pass", systemImage: "qrcode")
      }
    }
    .displayName("intent_pass")
  }
}
