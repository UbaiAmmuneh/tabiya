import AVFoundation
import Flutter
import UIKit
import UniformTypeIdentifiers
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var device: DeviceChannel?
  private var sounds: SoundChannel?
  private var reminders: ReminderChannel?
  private var documents: DocumentChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let messenger = engineBridge.applicationRegistrar.messenger()
    device = DeviceChannel(messenger: messenger)
    sounds = SoundChannel(messenger: messenger)
    reminders = ReminderChannel(messenger: messenger)
    documents = DocumentChannel(messenger: messenger)
  }
}

/// Tells the app how the phone is doing, and keeps the screen on when asked. The other side is
/// `lib/engine/device.dart`.
class DeviceChannel: NSObject, FlutterStreamHandler {
  private var sink: FlutterEventSink?

  init(messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterEventChannel(name: "tabiya/device", binaryMessenger: messenger).setStreamHandler(self)
    FlutterMethodChannel(name: "tabiya/screen", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        switch call.method {
        case "keepOn":
          UIApplication.shared.isIdleTimerDisabled = call.arguments as? Bool ?? false
          result(nil)
        case "openPage":
          // The browser loads the page. The app itself never goes online.
          guard let address = call.arguments as? String, let page = URL(string: address),
            page.scheme == "https"
          else { return result(false) }
          UIApplication.shared.open(page) { result($0) }
        default: result(FlutterMethodNotImplemented)
        }
      }
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink)
    -> FlutterError?
  {
    sink = events
    UIDevice.current.isBatteryMonitoringEnabled = true
    for name in [
      ProcessInfo.thermalStateDidChangeNotification, .NSProcessInfoPowerStateDidChange,
      UIDevice.batteryLevelDidChangeNotification, UIDevice.batteryStateDidChangeNotification,
    ] {
      NotificationCenter.default.addObserver(
        self, selector: #selector(changed), name: name, object: nil)
    }
    send()
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    NotificationCenter.default.removeObserver(self)
    sink = nil
    return nil
  }

  // Some of these arrive on other threads.
  @objc private func changed() { DispatchQueue.main.async { self.send() } }

  private func send() {
    let battery = UIDevice.current.batteryLevel
    sink?([
      // Nominal, fair, serious and critical, from 0 to 3.
      "heat": ProcessInfo.processInfo.thermalState.rawValue,
      "savesPower": ProcessInfo.processInfo.isLowPowerModeEnabled,
      "battery": battery < 0 ? nil : Int((battery * 100).rounded()),
      "isCharging": [.charging, .full].contains(UIDevice.current.batteryState),
    ] as [String: Any?])
  }
}

/// Plays the short sounds of the board. The other side is `lib/ui/feel.dart`.
class SoundChannel {
  private var players: [String: AVAudioPlayer] = [:]

  init(messenger: FlutterBinaryMessenger) {
    FlutterMethodChannel(name: "tabiya/sound", binaryMessenger: messenger)
      .setMethodCallHandler { [weak self] call, result in
        guard call.method == "play", let asset = call.arguments as? String else {
          return result(FlutterMethodNotImplemented)
        }
        self?.play(asset)
        result(nil)
      }
  }

  private func play(_ asset: String) {
    if players.isEmpty {
      // Mixes with music, and is silent when the phone is.
      try? AVAudioSession.sharedInstance().setCategory(.ambient)
    }
    if players[asset] == nil {
      let key = FlutterDartProject.lookupKey(forAsset: asset)
      guard let path = Bundle.main.path(forResource: key, ofType: nil) else { return }
      players[asset] = try? AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
    }
    players[asset]?.currentTime = 0
    players[asset]?.play()
  }
}

/// Notifications about moves that wait for review. The other side is `lib/phone/reminders.dart`.
class ReminderChannel: NSObject {
  private let center = UNUserNotificationCenter.current()

  init(messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterMethodChannel(name: "tabiya/reminders", binaryMessenger: messenger)
      .setMethodCallHandler { [weak self] call, result in self?.handle(call, result) }
    // Whoever has the app open sees what waits.
    NotificationCenter.default.addObserver(
      self, selector: #selector(clear), name: UIApplication.didBecomeActiveNotification,
      object: nil)
  }

  @objc private func clear() { center.removeAllDeliveredNotifications() }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    // The answers arrive on other threads.
    let answer = { (value: Any?) in DispatchQueue.main.async { result(value) } }
    switch call.method {
    case "ask":
      center.requestAuthorization(options: [.alert, .sound]) { isAllowed, _ in answer(isAllowed) }
    case "areAllowed":
      center.getNotificationSettings { settings in
        answer([.authorized, .provisional].contains(settings.authorizationStatus))
      }
    case "openSettings":
      if let url = URL(string: UIApplication.openSettingsURLString) {
        UIApplication.shared.open(url)
      }
      result(nil)
    case "plan":
      let arguments = call.arguments as? [String: Any]
      plan(arguments?["reminders"] as? [[String: Any]] ?? [])
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func plan(_ reminders: [[String: Any]]) {
    center.removeAllPendingNotificationRequests()
    for (n, reminder) in reminders.enumerated() {
      guard let at = reminder["at"] as? [Int], at.count == 5 else { continue }
      let content = UNMutableNotificationContent()
      content.title = reminder["title"] as? String ?? ""
      content.body = reminder["text"] as? String ?? ""
      content.sound = .default
      content.threadIdentifier = "reviews"
      // Without a time zone, so 19:00 stays 19:00 wherever the phone is by then.
      let time = DateComponents(year: at[0], month: at[1], day: at[2], hour: at[3], minute: at[4])
      center.add(
        UNNotificationRequest(
          identifier: "review-\(n)", content: content,
          trigger: UNCalendarNotificationTrigger(dateMatching: time, repeats: false)))
    }
  }
}

/// The phone's dialogs for keeping and choosing a file. The other side is `lib/phone/documents.dart`.
class DocumentChannel: NSObject, UIDocumentPickerDelegate,
  UIAdaptivePresentationControllerDelegate
{
  /// What to do with the file that comes out of the open dialog. Nil when none does.
  private var finish: ((URL?) -> Void)?

  init(messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterMethodChannel(name: "tabiya/documents", binaryMessenger: messenger)
      .setMethodCallHandler { [weak self] call, result in self?.handle(call, result) }
  }

  private func handle(_ call: FlutterMethodCall, _ result: @escaping FlutterResult) {
    switch call.method {
    case "keep":
      guard let path = call.arguments as? String else { return result(FlutterMethodNotImplemented) }
      let picker = UIDocumentPickerViewController(
        forExporting: [URL(fileURLWithPath: path)], asCopy: true)
      show(picker, result) { url in result(url != nil) }
    case "choose":
      guard let asked = call.arguments as? [String: Any], let path = asked["folder"] as? String,
        let mark = asked["mark"] as? NSNumber
      else { return result(FlutterMethodNotImplemented) }
      let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.data], asCopy: true)
      show(picker, result) { url in
        guard let url = url else { return result(nil) }
        DispatchQueue.global(qos: .userInitiated).async {
          let answer = Self.take(url, into: path, mark: mark.uint32Value)
          DispatchQueue.main.async { result(answer) }
        }
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func show(
    _ picker: UIDocumentPickerViewController, _ result: FlutterResult,
    then finish: @escaping (URL?) -> Void
  ) {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }.flatMap { $0.windows }
    guard var top = (windows.first { $0.isKeyWindow } ?? windows.first)?.rootViewController else {
      return result(FlutterError(code: "failed", message: "No window", details: nil))
    }
    while let next = top.presentedViewController { top = next }
    done(nil)
    self.finish = finish
    picker.delegate = self
    top.present(picker, animated: true)
    // Swiping the dialog away is an answer too.
    picker.presentationController?.delegate = self
  }

  private func done(_ url: URL?) {
    let finish = self.finish
    self.finish = nil
    finish?(url)
  }

  func documentPicker(_: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    done(urls.first)
  }

  func documentPickerWasCancelled(_: UIDocumentPickerViewController) { done(nil) }

  func presentationControllerDidDismiss(_: UIPresentationController) { done(nil) }

  /// Moves the phone's copy of the chosen file into `folder`, if it is a database that carries `mark`.
  private static func take(_ url: URL, into folder: String, mark: UInt32) -> Any {
    // Whatever happens, the phone's copy does not stay behind.
    defer { try? FileManager.default.removeItem(at: url) }
    let place = URL(fileURLWithPath: folder).appendingPathComponent("chosen.db")
    do {
      let file = try FileHandle(forReadingFrom: url)
      let start = try file.read(upToCount: 100) ?? Data()
      try file.close()
      // How every SQLite file begins. Whose it is stands in four bytes from the 69th on.
      guard start.count == 100, start.starts(with: Data("SQLite format 3\0".utf8)),
        start[68..<72].reduce(0, { $0 << 8 | UInt32($1) }) == mark
      else {
        return FlutterError(code: "other", message: nil, details: nil)
      }
      try FileManager.default.moveItem(at: url, to: place)
      return place.path
    } catch {
      return FlutterError(code: "failed", message: "\(type(of: error))", details: nil)
    }
  }
}
