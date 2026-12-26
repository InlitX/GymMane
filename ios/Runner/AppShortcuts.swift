import AppIntents

@available(iOS 16.0, *)
struct AppShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: StartWorkoutIntent(),
      phrases: ["Start my workout in \(.applicationName)", "Start \(.applicationName)"],
      shortTitle: "intent_start",
      systemImageName: "figure.strengthtraining.traditional")
    AppShortcut(
      intent: GymPassIntent(),
      phrases: ["Show my gym pass in \(.applicationName)"],
      shortTitle: "intent_pass",
      systemImageName: "qrcode")
  }
}
