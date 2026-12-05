import Cocoa
import FlutterMacOS

/// 回報裝置實體記憶體（MB），供模型選型。契約見 lib/core/detection/device_capabilities.dart。
enum DevicePlugin {
  static func register(with registrar: FlutterViewController) {
    let channel = FlutterMethodChannel(
      name: "com.omnitrace/device",
      binaryMessenger: registrar.engine.binaryMessenger)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "physicalMemoryMb":
        let bytes = ProcessInfo.processInfo.physicalMemory
        result(Int(bytes / (1024 * 1024)))
      case "excludeFromBackup":
        guard let args = call.arguments as? [String: Any],
              let path = args["path"] as? String else {
          result(FlutterError(code: "bad_args", message: "Missing path", details: nil))
          return
        }
        // 可重新下載的模型不得佔用 iCloud／Time Machine 備份（App Store 準則 2.23）。
        var url = URL(fileURLWithPath: path)
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        do {
          try url.setResourceValues(values)
          result(true)
        } catch {
          result(FlutterError(code: "exclude_failed", message: error.localizedDescription, details: nil))
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
