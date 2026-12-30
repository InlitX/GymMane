import Foundation

enum AppGroup {
  private static let base = "group.com.gymmane.app"

  static let id: String = candidates().first { url($0) != nil } ?? base

  static var container: URL? { url(id) }

  static var defaults: UserDefaults? {
    container == nil ? nil : UserDefaults(suiteName: id)
  }

  private static func url(_ group: String) -> URL? {
    FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group)
  }

  private static func candidates() -> [String] {
    let altStore = Bundle.main.object(forInfoDictionaryKey: "ALTAppGroups") as? [String] ?? []
    return [base] + (altStore + profileGroups()).filter { $0.contains("com.gymmane.app") }
  }

  private static func profileGroups() -> [String] {
    guard let file = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
          let data = try? Data(contentsOf: file),
          let start = data.range(of: Data("<?xml".utf8)),
          let end = data.range(of: Data("</plist>".utf8), in: start.lowerBound..<data.endIndex),
          let plist = try? PropertyListSerialization.propertyList(
            from: data.subdata(in: start.lowerBound..<end.upperBound), options: [], format: nil),
          let profile = plist as? [String: Any],
          let entitlements = profile["Entitlements"] as? [String: Any]
    else { return [] }
    return entitlements["com.apple.security.application-groups"] as? [String] ?? []
  }
}
