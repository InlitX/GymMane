import CoreBluetooth
import Flutter
import Foundation

final class StrapBridge: NSObject, CBCentralManagerDelegate, CBPeripheralDelegate {
  private static let shared = StrapBridge()
  private static let scanSeconds = 6.0

  private let service = CBUUID(string: "180D")
  private let measurement = CBUUID(string: "2A37")
  private var channel: FlutterMethodChannel?
  private var central: CBCentralManager?
  private var waiting: [(Bool) -> Void] = []
  private var pairing: FlutterResult?
  private var nearest: (peripheral: CBPeripheral, name: String, rssi: Int)?
  private var wanted: CBPeripheral?

  static func register(with messenger: FlutterBinaryMessenger) {
    let strap = FlutterMethodChannel(name: "gymmane/strap", binaryMessenger: messenger)
    strap.setMethodCallHandler { call, result in shared.handle(call, result) }
    shared.channel = strap
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    switch call.method {
    case "canPair":
      result(true)
    case "available":
      if CBCentralManager.authorization == .notDetermined {
        result(true)
      } else {
        whenReady { result($0) }
      }
    case "granted":
      result(CBCentralManager.authorization == .allowedAlways)
    case "permission":
      whenReady { _ in result(CBCentralManager.authorization == .allowedAlways) }
    case "pair":
      whenReady { [weak self] on in
        guard on, let self = self else {
          result(nil)
          return
        }
        self.pair(result)
      }
    case "forget":
      if let id = call.arguments as? String, wanted?.identifier.uuidString == id { stop() }
      result(nil)
    case "start":
      let id = call.arguments as? String ?? ""
      whenReady { [weak self] on in
        guard on, let self = self else {
          result(false)
          return
        }
        result(self.start(id))
      }
    case "stop":
      stop()
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func whenReady(_ block: @escaping (Bool) -> Void) {
    if let central = central, central.state != .unknown, central.state != .resetting {
      block(central.state == .poweredOn)
      return
    }
    waiting.append(block)
    if central == nil {
      central = CBCentralManager(
        delegate: self,
        queue: .main,
        options: [CBCentralManagerOptionShowPowerAlertKey: false]
      )
    }
  }

  func centralManagerDidUpdateState(_ central: CBCentralManager) {
    guard central.state != .unknown, central.state != .resetting else { return }
    let on = central.state == .poweredOn
    let blocks = waiting
    waiting = []
    blocks.forEach { $0(on) }
    if on {
      if let peripheral = wanted, peripheral.state == .disconnected { central.connect(peripheral, options: nil) }
    } else {
      if wanted != nil { channel?.invokeMethod("lost", arguments: nil) }
      finishPairing()
    }
  }

  private func pair(_ result: @escaping FlutterResult) {
    pairing?(nil)
    pairing = result
    nearest = nil
    guard let central = central else {
      finishPairing()
      return
    }
    if let known = central.retrieveConnectedPeripherals(withServices: [service]).first {
      nearest = (known, known.name ?? "", 0)
      finishPairing()
      return
    }
    central.scanForPeripherals(withServices: [service], options: nil)
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.scanSeconds) { [weak self] in
      self?.finishPairing()
    }
  }

  private func finishPairing() {
    guard let result = pairing else { return }
    pairing = nil
    if central?.state == .poweredOn { central?.stopScan() }
    if let found = nearest {
      result(["id": found.peripheral.identifier.uuidString, "name": found.name])
    } else {
      result(nil)
    }
    nearest = nil
  }

  func centralManager(
    _ central: CBCentralManager,
    didDiscover peripheral: CBPeripheral,
    advertisementData: [String: Any],
    rssi RSSI: NSNumber
  ) {
    let strength = RSSI.intValue == 127 ? -127 : RSSI.intValue
    if let best = nearest, best.rssi >= strength { return }
    let name = advertisementData[CBAdvertisementDataLocalNameKey] as? String ?? peripheral.name ?? ""
    nearest = (peripheral, name, strength)
  }

  private func start(_ id: String) -> Bool {
    stop()
    guard let central = central,
          let uuid = UUID(uuidString: id),
          let peripheral = central.retrievePeripherals(withIdentifiers: [uuid]).first
    else { return false }
    wanted = peripheral
    peripheral.delegate = self
    central.connect(peripheral, options: nil)
    return true
  }

  private func stop() {
    guard let peripheral = wanted else { return }
    wanted = nil
    peripheral.delegate = nil
    if central?.state == .poweredOn { central?.cancelPeripheralConnection(peripheral) }
  }

  func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
    guard peripheral === wanted else { return }
    peripheral.discoverServices([service])
  }

  func centralManager(_ central: CBCentralManager, didFailToConnect peripheral: CBPeripheral, error: Error?) {
    retry(peripheral)
  }

  func centralManager(_ central: CBCentralManager, didDisconnectPeripheral peripheral: CBPeripheral, error: Error?) {
    retry(peripheral)
  }

  private func retry(_ peripheral: CBPeripheral) {
    guard peripheral === wanted else { return }
    channel?.invokeMethod("lost", arguments: nil)
    DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
      guard let self = self, peripheral === self.wanted, self.central?.state == .poweredOn else { return }
      self.central?.connect(peripheral, options: nil)
    }
  }

  func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
    guard let found = peripheral.services?.first(where: { $0.uuid == service }) else { return }
    peripheral.discoverCharacteristics([measurement], for: found)
  }

  func peripheral(
    _ peripheral: CBPeripheral,
    didDiscoverCharacteristicsFor service: CBService,
    error: Error?
  ) {
    guard let found = service.characteristics?.first(where: { $0.uuid == measurement }) else { return }
    peripheral.setNotifyValue(true, for: found)
  }

  func peripheral(
    _ peripheral: CBPeripheral,
    didUpdateValueFor characteristic: CBCharacteristic,
    error: Error?
  ) {
    guard characteristic.uuid == measurement, let value = characteristic.value else { return }
    let bytes = [UInt8](value)
    guard bytes.count >= 2 else { return }
    let wide = bytes[0] & 1 == 1
    if wide && bytes.count < 3 { return }
    let bpm = wide ? Int(bytes[1]) | Int(bytes[2]) << 8 : Int(bytes[1])
    if bpm > 0 { channel?.invokeMethod("bpm", arguments: bpm) }
  }
}
