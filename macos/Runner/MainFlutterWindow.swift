import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)

    // OmniTrace 原生外掛
    OcrPlugin.register(with: flutterViewController)
    DevicePlugin.register(with: flutterViewController)
    StorePlugin.register(messenger: flutterViewController.engine.binaryMessenger)

    super.awakeFromNib()
  }
}
