import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var device: DeviceChannel?
  private var sounds: SoundChannel?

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
