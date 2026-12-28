import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var device: DeviceChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    device = DeviceChannel(messenger: engineBridge.applicationRegistrar.messenger())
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
        guard call.method == "keepOn" else { return result(FlutterMethodNotImplemented) }
        UIApplication.shared.isIdleTimerDisabled = call.arguments as? Bool ?? false
        result(nil)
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
