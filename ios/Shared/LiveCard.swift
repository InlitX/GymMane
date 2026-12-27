import ActivityKit
import Foundation

@available(iOS 16.2, *)
struct LiveCard: ActivityAttributes {
  struct Action: Codable, Hashable {
    let id: String
    let name: String
  }

  struct ContentState: Codable, Hashable {
    var title: String
    var detail: String
    var chip: String
    var index: Int
    var segments: [Int]
    var done: [Bool]
    var progress: Int
    var startedAt: Date?
    var elapsed: Int
    var restStart: Date?
    var restEnd: Date?
    var restLabel: String
    var paused: Bool
    var actions: [Action]
    var afterRest: [Action]
    var waiting: String?
  }

  let kind: String
}
