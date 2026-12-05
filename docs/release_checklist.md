# 上架檢查清單（原生 App）

> 更新：2026-12-05（Phase 7）。範圍：**iOS 為主上架 App Store**，iPadOS 隨 iOS 發行，macOS 走 Mac App Store。
> Android、Windows 只需可建置，不上架。整改方案見 [native_app_plan.md](native_app_plan.md)。

標記：✅ 完成 · 🟡 進行中 · ⬜ 未開始 · ⚠️ 阻塞（需決策或外部資源）

## 0. 阻塞上架的事項

- ⚠️ **正式名稱與 Bundle ID**：準備上架時再申請。目前沿用 `com.omnitrace.omnitrace`，App 顯示名稱暫為 OmniTrace。定案後需同步修改：
  - Xcode 專案的 Bundle ID
  - `StoreConfig.proProductId` 與 `storekit/OmniTracePro.storekit`
  - `lib/app/app_links.dart` 的產品代號（目前為 `Kairumo`）
- ✅ **訓練資料授權**：不可商用的模型已全部移除（2026-12-05），盤點見 [training_data_licensing.md](training_data_licensing.md)。
  - 從 catalog、App 內建資產、GitHub Releases、Hugging Face 移除
  - 英文偵測、英文改寫偵測、英文詞彙 SVM 已換成可商用重訓版
- 🟡 **中文能力**（方案 B，重訓中，預估 1–3 週）：目前中文只有 `aigc-detector-zhv3`（Apache-2.0）與統計、規則引擎。
  - 中文 Transformer、中文字元 SVM、中文改寫偵測待補齊人類問答語料後重訓
  - 重訓結果通過誤報合約才上線
- ⚠️ **隱私權政策與支援網頁**：`https://universal-flow.net/Kairumo/<語系>/privacy|support` 須在送審前上線，內容與 App 內隱私宣告一致。

## 1. 功能

- ✅ 輸入：貼上文字、匯入 PDF／Word／純文字、拍照或選圖 OCR
- ✅ 分析：四引擎集成投票（Transformer 40／統計 25／風格 20／對抗 15），不可用引擎自動重分配權重；ESL 修正
- ✅ 報告：確定性模板（`ReportComposer`），逐句理由；匯出 PDF／CSV／JSON／PNG 摘要卡
- ✅ 歷史：本機 SQLite
- ✅ 模型管理：必要模型自動下載與更新（GitHub Releases、HTTP 206 續傳、sha256 驗證；行動網路先問一次），使用者不必挑模型；大型增強模型才詢問。未下載完成時用內建小模型與啟發式引擎完整分析
- ✅ 系統 OCR：Vision（iOS／iPadOS／macOS）、ML Kit（Android）、Windows.Media.Ocr（Windows）
- ✅ 已移除端上 LLM、遠端 LLM、Web 版
- 🟡 收費（Apple 平台）：StoreKit 2 已實作，尚未在 Sandbox／TestFlight 驗證，見第 3 節
- 🟡 iPad 版面：同一 App 可建置執行，尚未逐畫面驗收（分割畫面、橫向、Stage Manager）

## 2. 各平台

| 平台 | 建置 | OCR | 推論 | 發行 | 待辦 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| iOS | ✅ debug／release（`--no-codesign`） | ✅ Vision | ✅ flutter_onnxruntime（SPM） | App Store | 實機簽章、TestFlight、實機效能 |
| iPadOS | ✅（同 iOS） | ✅ Vision | ✅ | App Store | 版面驗收、iPad 截圖 |
| macOS | ✅ debug／release | ✅ Vision | ✅ | Mac App Store | 沙盒下實測選檔、模型下載、OCR |
| Android | ✅ debug APK | ✅ ML Kit | ✅ | 不上架 | 實機煙霧測試 |
| Windows | ⬜ 本機無法驗證，交由 CI | ✅ Windows.Media.Ocr（未實測） | ✅（未實測） | 不上架 | 在 Windows 或 CI 確認建置與 OCR |

最低版本：iOS 16、macOS 14、Android API 24。專案須放在 APFS 磁碟。

## 3. 收費（僅 Apple 平台）

規則：7 天全功能免費試用，之後一次性買斷「專業版」（非消耗型）。Android、Windows 不收費，也不顯示付費 UI。

- ✅ `EntitlementService`、付費牆畫面、StoreKit 2 橋接（`ios|macos/Runner/StorePlugin.swift`，channel `com.omnitrace/store`）
- ✅ 試用起算：以 `AppTransaction.originalPurchaseDate` 為準，取不到時用本機首次啟動時間
- ✅ 恢復購買按鈕（準則 3.1.1）
- ✅ 價格一律用 StoreKit 回傳的在地化字串
- ⬜ App Store Connect 建立非消耗型產品（ID 隨正式 Bundle ID 定案）、填寫價格與審核截圖
- ⬜ Sandbox 帳號實測：試用倒數、到期鎖定、購買、恢復購買、Ask to Buy、退款撤銷
- ⬜ 付費牆文案符合準則 3.1.2：清楚說明試用到期後的限制與一次性價格
- ⬜ 已知限制：換 Apple ID 重新下載會重新取得試用期。這是 StoreKit 的設計，可接受

## 4. 審核與隱私

- ✅ `PrivacyInfo.xcprivacy`（iOS、macOS），必要原因 API：CA92.1、C617.1、35F9.1
- ✅ Info.plist：只保留相機與相簿權限說明，已移除未使用的定位權限字串
- ✅ 模型目錄排除於 iCloud 備份（準則 2.23）
- ✅ 不把文件內容或影像送往第三方 AI（準則 5.1.2(i)）
- ✅ macOS Release entitlements 已移除 `allow-unsigned-executable-memory` 與 `disable-library-validation`
- ✅ App 內隱私宣告（14 種語系）依平台顯示，設定頁有隱私權政策與支援連結
- ⬜ App Store Connect 隱私問卷，建議填「不收集資料」：
  - 連線只送版本號、網址、DOI，不與使用者身分連結
  - 送審前請再核對所有第三方套件
- ✅ 出口合規（加密）：只使用 HTTPS，可申報豁免。iOS 與 macOS 的 Info.plist 皆已設 `ITSAppUsesNonExemptEncryption` = NO
- ⬜ 審核備註：說明 App 離線運作、首次啟動自動下載分析模型（約 460 MB，行動網路先詢問）、試用與內購機制

## 5. 商店資產

- 🟡 App 圖示：已設定 iOS、macOS、Android、Windows，正式名稱定案後可能需重繪
- ⬜ 截圖：iPhone 6.9"、iPad 13"、Mac
- ⬜ App 描述、關鍵字、副標題（至少繁中與英文）
- ⬜ 分類：Productivity（已設定 `LSApplicationCategoryType`），次分類可考慮 Education
- ⬜ 年齡分級問卷

## 6. 效能

目標：500 字 < 5 秒、冷啟動 < 3 秒、記憶體峰值 < 2GB。

- ✅ macOS 實測（distilbert 分類器 + distilgpt2 困惑度，INT8）：
  - 500 字 0.35 秒
  - 5000 字 1.06 秒
  - 這是改用 `flutter_onnxruntime` 之前的數據，需重測
- ⬜ iPhone 實機：分析時間、冷啟動、記憶體峰值（下載最大模型時）
- ⬜ 長文分析時 UI 不卡頓（推論在原生背景執行緒，tokenize 仍在 Dart 主 isolate）
- 基準測試：`test/perf_benchmark_test.dart`（host）、`integration_test/perf_benchmark_test.dart`（真實推論）

## 7. 品質

- ✅ `flutter analyze`：0 error、0 warning
- 🟡 `flutter test`：773 項通過，5 項失敗。這 5 項在 Phase 7 之前就已失敗，需修正：
  - 文獻核實
  - 舊式 PDF OCR 備援
  - 行動設定抽屜
  - 模型名稱在地化
  - OCR 服務
- ✅ CI：`.github/workflows/build.yml` 涵蓋 analyze／test、iOS、macOS、Android、Windows
- 🟡 無障礙：輸入、分析、報告、歷史已加 Semantics；設定與模型頁待補；動態字級待驗收

## 8. 簽章與發佈

- ⬜ Apple Developer Program 帳號、App ID、憑證、Provisioning Profile
- ⬜ iOS／iPadOS：Archive → TestFlight 內測 → 送審
- ⬜ macOS：Mac App Store 簽章（沙盒）→ TestFlight → 送審
- ✅ 模型託管：公開倉庫 [`hauchiehlin-ops/TruthLens-models`](https://github.com/hauchiehlin-ops/TruthLens-models) 的 Releases 與遠端 catalog。程式碼倉庫上架後改 private 不受影響
- ✅ 不可商用模型已移除：主倉庫的 mBERT、XLM-R、HC3 對抗模型、中文偵測器 Release，以及重複的 `v0.5-models-commercial`。主倉庫剩下的 Release（zhv3、Qwen、DistilGPT2、Gemma）App 都不再引用
