// StoreKit 2 橋接：專業版內購、恢復購買、試用起算日（AppTransaction）。
// 契約見 lib/core/services/entitlement_service.dart（channel: com.omnitrace/store）。
// iOS 與 macOS 共用同一份原始碼：macos/Runner/StorePlugin.swift 必須與本檔一致。
#if os(iOS)
import Flutter
#else
import FlutterMacOS
#endif
import StoreKit

final class StorePlugin: NSObject {
  static let channelName = "com.omnitrace/store"
  private static var shared: StorePlugin?

  private let channel: FlutterMethodChannel
  private var updatesTask: Task<Void, Never>?
  private var productCache: [String: Product] = [:]

  /// 於 App 啟動時註冊一次；同時開始監聽 Transaction.updates
  /// （Ask to Buy 核准、其他裝置購買、退款撤銷都從這裡進來）。
  static func register(messenger: FlutterBinaryMessenger) {
    let instance = StorePlugin(messenger: messenger)
    shared = instance
  }

  private init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: StorePlugin.channelName, binaryMessenger: messenger)
    super.init()
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result)
    }
    updatesTask = Task.detached { [weak self] in
      for await update in Transaction.updates {
        guard case .verified(let transaction) = update else { continue }
        await transaction.finish()
        await self?.notifyEntitlementsChanged()
      }
    }
  }

  deinit { updatesTask?.cancel() }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any]
    Task { @MainActor in
      do {
        switch call.method {
        case "appTransaction":
          result(try await self.appTransaction())
        case "products":
          let ids = args?["ids"] as? [String] ?? []
          result(try await self.products(ids: ids))
        case "purchase":
          guard let id = args?["id"] as? String else {
            result(FlutterError(code: "bad_args", message: "Missing id", details: nil))
            return
          }
          result(try await self.purchase(id: id))
        case "entitlements":
          result(await self.currentEntitlements())
        case "restore":
          // AppStore.sync() 會要求使用者登入 Apple ID，只能由使用者按「恢復購買」觸發。
          try await AppStore.sync()
          result(await self.currentEntitlements())
        default:
          result(FlutterMethodNotImplemented)
        }
      } catch {
        result(FlutterError(code: "store_error", message: error.localizedDescription, details: nil))
      }
    }
  }

  /// 首次取得 App 的時間（跟著 Apple ID，刪除重裝或換裝置都不變）。
  /// 未通過 StoreKit 簽章驗證時回傳 nil，由 Dart 端退回本機紀錄。
  private func appTransaction() async throws -> [String: Any]? {
    let verification = try await AppTransaction.shared
    guard case .verified(let transaction) = verification else { return nil }
    return [
      "originalPurchaseDateMs": Int(transaction.originalPurchaseDate.timeIntervalSince1970 * 1000),
      "originalAppVersion": transaction.originalAppVersion,
      "environment": transaction.environment.rawValue,
    ]
  }

  private func products(ids: [String]) async throws -> [[String: Any]] {
    let products = try await Product.products(for: ids)
    for product in products { productCache[product.id] = product }
    return products.map {
      [
        "id": $0.id,
        "displayName": $0.displayName,
        "description": $0.description,
        "displayPrice": $0.displayPrice,
      ]
    }
  }

  /// 回傳 "purchased" / "pending" / "cancelled"。
  private func purchase(id: String) async throws -> String {
    var product = productCache[id]
    if product == nil {
      product = try await Product.products(for: [id]).first
    }
    guard let product else {
      throw NSError(domain: "StorePlugin", code: 1,
                    userInfo: [NSLocalizedDescriptionKey: "Product \(id) not found"])
    }
    let outcome = try await product.purchase()
    switch outcome {
    case .success(let verification):
      guard case .verified(let transaction) = verification else {
        throw NSError(domain: "StorePlugin", code: 2,
                      userInfo: [NSLocalizedDescriptionKey: "Transaction failed verification"])
      }
      await transaction.finish()
      return "purchased"
    case .pending:
      return "pending" // Ask to Buy：核准後經 Transaction.updates 通知
    case .userCancelled:
      return "cancelled"
    @unknown default:
      return "cancelled"
    }
  }

  /// 目前有效的非消耗型購買（已驗證、未退款撤銷）。離線時 StoreKit 會用快取。
  private func currentEntitlements() async -> [String] {
    var ids: [String] = []
    for await entitlement in Transaction.currentEntitlements {
      guard case .verified(let transaction) = entitlement,
            transaction.revocationDate == nil else { continue }
      ids.append(transaction.productID)
    }
    return ids
  }

  private func notifyEntitlementsChanged() async {
    let ids = await currentEntitlements()
    await MainActor.run {
      channel.invokeMethod("entitlementsChanged", arguments: ids)
    }
  }
}
