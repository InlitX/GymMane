import Foundation
import HealthKit

enum StepsReader {
  private static let health = HKHealthStore()

  static func refresh(_ store: WidgetStore, then: @escaping () -> Void) {
    guard store.stepsOn, HKHealthStore.isHealthDataAvailable() else { return then() }
    let clock = store.clock
    let today = clock.day(store.date)
    let days = (0..<7).map { clock.shift(today, -$0) }
    let type = HKQuantityType(.stepCount)
    let group = DispatchGroup()
    let lock = NSLock()
    var counts: [String: Int] = [:]
    for day in days {
      let from = clock.calendar.startOfDay(for: day)
      let to = clock.calendar.startOfDay(for: clock.shift(day, 1))
      group.enter()
      let query = HKStatisticsQuery(
        quantityType: type,
        quantitySamplePredicate: HKQuery.predicateForSamples(withStart: from, end: to, options: .strictStartDate),
        options: .cumulativeSum
      ) { _, found, error in
        if error == nil || (error as? HKError)?.code == .errorNoData {
          let count = found?.sumQuantity()?.doubleValue(for: .count()) ?? 0
          lock.lock()
          counts[clock.stamp(day)] = Int(count)
          lock.unlock()
        }
        group.leave()
      }
      health.execute(query)
    }
    group.notify(queue: .global()) {
      let sum = counts.values.reduce(0, +)
      if counts.count == days.count, sum > 0 { store.save(steps: counts) }
      then()
    }
  }
}
