import UIKit
import UniformTypeIdentifiers

@MainActor
final class FilePicker: NSObject, UIDocumentPickerDelegate {
  private static var current: FilePicker?
  private let done: (URL?) -> Void

  private init(_ done: @escaping (URL?) -> Void) {
    self.done = done
  }

  static func pick(_ types: [UTType], copy: Bool, then done: @escaping (URL?) -> Void) {
    current?.finish(nil)
    guard let host = top() else { return done(nil) }
    let picker = FilePicker(done)
    let controller = UIDocumentPickerViewController(forOpeningContentTypes: types, asCopy: copy)
    controller.delegate = picker
    current = picker
    host.present(controller, animated: true)
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    finish(urls.first)
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    finish(nil)
  }

  private func finish(_ url: URL?) {
    FilePicker.current = nil
    done(url)
  }

  private static func top() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap(\.windows).first(where: \.isKeyWindow)
    var controller = window?.rootViewController
    while let next = controller?.presentedViewController, !next.isBeingDismissed { controller = next }
    return controller
  }
}
