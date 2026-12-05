# 原生 App 整改方案：iOS 上架 App Store，iPadOS／macOS／Android／Windows 同步支援，取消 Web 版

> 評估日期：2026-12-05　｜　依據：v6.3.8+1494 程式碼實況
> 範圍：**iOS 為主上架 App Store**，同一套程式碼支援 **iPadOS、macOS、Android、Windows**；**完全取消 Flutter Web 版**並清理無效程式碼。

## 〇、決策紀錄（2026-12-05 使用者拍板）

| 項目 | 決策 |
|---|---|
| 平台 | 全平台：Apple 以 iOS 為主，並適用 iPadOS 與 macOS；另含 Android、Windows |
| 正式名稱／Bundle ID | 準備上架時再申請（目前沿用 `com.omnitrace.omnitrace`） |
| 收費 | **僅 Apple 平台**：7 天全功能免費試用，之後一次性買斷「專業版」（非消耗型內購） |
| OCR | 各平台皆提供，以系統內建 OCR 為原則 |
| 訓練資料 | 優先找可商用的開放資料集；找不到則取消對應模型 |
| 隱私權政策／支援網址 | 託管於 `https://universal-flow.net/`，例如 `https://universal-flow.net/Kairumo/zh-Hant/privacy` |
| 其餘 | 同意本方案（排除建置阻斷、完成審核必要修改） |

## 〇之二、執行進度（2026-12-05，於 APFS 副本 `/Users/barretlin/TruthLens-main`）

| 項目 | 狀態 |
|---|---|
| B1 exFAT | ✅ 改在 APFS 副本開發 |
| B2 llama.cpp | ✅ 移除（Dart、iOS Pod、macOS 嵌入 dylib、Android jniLibs、catalog 的 llm 角色）；報告改用 `ReportComposer` 模板 |
| B3 推論卡 UI | ✅ `flutter_onnxruntime` 在原生背景執行緒推論（iOS/macOS background task queue、Android 背景執行緒、Windows worker）；tokenize 仍在 Dart 主 isolate |
| B4 windows/ | ✅ 重建，並新增 Windows.Media.Ocr 與裝置記憶體 channel（`windows/runner/native_channels.cpp`） |
| B5 ORT 下架 | ✅ 改用 `flutter_onnxruntime` 1.10（ORT 1.28），iOS/macOS 走 Swift Package Manager，已移除 CocoaPods |
| 去 Web | ✅ 刪除 `*_web.dart`、條件匯入、`kIsWeb`、Vercel 代理、ghproxy 鏡像、PWA、SEO、Gemini／本地伺服器 OCR、`web/`、`api/`、部署腳本 |
| 審核修改 | ✅ PrivacyInfo.xcprivacy（iOS/macOS）、刪除未用的定位權限字串、模型目錄排除備份、macOS Release 移除 library-validation 例外、隱私權政策／支援網址入口 |
| 文件／隱私宣告 | ✅ README 改寫為原生 App；App 內隱私宣告（14 語系）依平台顯示並移除 Web 內容；Web／LLM 舊文件（部署、14 語系快速入門、FAQ、疑難排解、LLM 指南等 24 份）移至 `docs/archive/`；`release_checklist.md`、`plan_status.md` 改寫為原生 App 現況 |
| 模型託管 | ✅ 新建公開倉庫 `TruthLens-models`（Release `v1`＋遠端 catalog）；英文偵測／改寫偵測換成可商用重訓版，所有不可商用模型（含中文偵測器、內建中文字元 SVM）已自 catalog、App、GitHub Releases、Hugging Face 移除。中文改走方案 B 重訓 |
| 建置驗證 | iOS ✅（debug＋release，`--no-codesign`）；macOS ✅ debug＋release（升級 Flutter 3.50.2 解決 Xcode 27 `lipo` 不相容）；Android ✅ debug APK；Windows 未驗證（需 Windows 機器或 CI）；`flutter analyze` 0 error；`flutter test` 剩 5 項失敗皆為改動前既有 |
| 未完成 | 7 天試用＋專業版買斷（StoreKit）；可商用訓練資料；正式名稱；iPad 版面驗收；商店素材 |

---

## 一、結論摘要

1. **不是從零開始。** Phase 6 雖宣稱「原生實裝完全移除」，但 `lib/` 仍完整保留一條 `dart:io` 原生路徑
   （`onnx_detector_io`、`model_manager_io`（997 行）、`llama_ffi_io`、`ocr_service_io`、`history_repository_io`…），
   iOS 有 Vision OCR、Android 有 ML Kit OCR 的 MethodChannel 實作。整改的本質是 **「把 io 路徑扶正為唯一實作、刪除 web 路徑與條件匯入」**。
2. **目前 iOS 無法建置**，有三個硬阻斷（見第二節），須先排除。
3. **最佳方案**：單一 `dart:io` 程式碼庫 + 三個原生殼（iOS / Android / Windows），推論移到背景 Isolate，
   首版**不帶端上 LLM**（報告走既有模板生成器），OCR 用各平台系統內建引擎，所有輔助連線只送 DOI／網址／版本號。
4. 取消 Web 版**不等於**不需要任何網頁：App Store 強制要求「隱私權政策網址」與「支援網址」，
   需保留兩個靜態頁（建議 GitHub Pages，與 App 程式碼分離）。

---

## 二、現況診斷

### 2.1 硬阻斷（不排除就無法建置／上架）

| # | 問題 | 位置 | 處理 |
|---|---|---|---|
| B1 | 專案位於 **exFAT 外接碟**，`flutter build ios` 無法刪除 `ios/Flutter/ephemeral`；codesign 也依賴 APFS 擴充屬性 | `/Volumes/Mobil`（exfat） | 開發與建置一律在 APFS 磁碟（內建碟或 APFS 格式外接碟） |
| B2 | iOS Podspec 引用 Phase 6 已刪除的 `native/llama_bridge`，`omnitrace_llama_bridge.cpp` 只 `#include` 一個不存在的檔案 | `ios/OmniTraceLlamaBridge*`、`ios/Podfile` | 首版移除 llama pod（見 4.3） |
| B3 | 原生推論在**主 Isolate** 執行（`*_io.dart` 無 `Isolate`/`compute`），Web 版靠 Web Worker 避免卡頓；原生長文分析會凍結 UI，iOS 可能被 watchdog 終止 | `onnx_detector_io.dart`、`perplexity_scorer_io.dart` | 推論改在背景 Isolate（見 4.2） |
| B4 | `windows/` 已於 Phase 6 刪除 | — | `flutter create --platforms=windows .` 重建 |
| B5 | **`onnxruntime` pub 1.4.1 鎖定 ORT 1.15.1，其 CocoaPods 二進位已下架**：`pod install` 下載 `onnxruntime-c 1.15.1` 回 404（2026-12-05 於 APFS 實測） | `pubspec.yaml`、`ios/Podfile.lock` | 更換 ONNX Runtime 綁定套件，或 fork 該套件把原生依賴升到目前仍可取得的 ORT 版本（Android AAR／Windows DLL 一併升級）；這是 iOS 上架的**第一優先** |

### 2.2 與 Web 綁定、原生不需要的部分

| 類別 | 內容 |
|---|---|
| Dart（約 3,100 行） | `*_web.dart`（device_capabilities / llama_ffi / model_file_exists / model_manager / onnx_detector / perplexity_scorer / web_runtime / history_repository / ocr_service / pwa_install / public_locale_bridge）、`web_js_bridge.dart`、`web_file_picker*.dart`、`pwa_install*.dart`、`public_locale_bridge*.dart`、`web_runtime*.dart`、`features/settings/web_ocr_settings.dart`（560 行，Gemini API 金鑰 + 本地 OCR 伺服器腳本） |
| 條件匯入外殼 | `model_manager.dart`、`onnx_detector.dart`、`ocr_service.dart` 等以 `dart.library.js_interop` 分派的 facade |
| `kIsWeb` 分支 | `main.dart`(4)、`input_screen.dart`(3)、`settings_screen.dart`(2)、`network_status.dart`、`link_verifier.dart`、`bibliography_verifier.dart` |
| CORS 代理 | `https://truthlens.vercel.app/api/proxy`（5 處）、`api/proxy.js`、ghproxy 類鏡像（`ghproxy.net`、`ghfast.top`、`gh-proxy.com`）——原生 HTTP 無 CORS 限制，全部不需要 |
| 遠端 LLM | `remote_llm_provider.dart`（Ollama/Groq/Together 等） |
| 前端資產 | `web/`（ORT JS bridge、Service Worker、PWA、SEO 內容網 ~1.8MB、index.html） |
| 部署 | `vercel.json`、`.vercel/`、`.github/workflows/deploy*.yml`、`scripts/release_web.sh`、`scripts/sync_seo_changelog.py`、`test/web_seo_test.dart` |
| 依賴 | `web`、`flutter_launcher_icons` 的 `web:`／`macos:` 區塊 |
| 根目錄雜項 | `fix_*.py`、`rename_project.py`、`process_icon.py`、`flutter_01.log`、`test_interactive2.txt`、`CORRECTION_COMPLETION_REPORT.md` |

### 2.3 其他風險

- **ONNX Runtime 版本落差**：原生用 pub `onnxruntime 1.4.1`（底層 ORT 1.15.1，iOS 二進位已無法下載，見 B5），Web 用 ORT 1.30。換綁定後應盡量對齊 Web 的 ORT 版本，「模型專屬 Worker／批次」等最佳化在原生要重做；需以同一批測試文本比對 Web 與原生分數一致性。
- **模型資料授權**：`model_catalog.json` 標示 HC3「研究用途」，另有 DetectRL、PAN25 授權聲明。**若 App 收費或商業發行，必須先確認可商用**，否則是上架後的法律風險。
- **文件與實況不符**：`CLAUDE.md`、`DEVLOG` Phase 6 描述與程式碼不一致，整改後須同步改寫。

---

## 三、目標架構

```
lib/
├── app/            # 路由、主題（移除 web/PWA/公開頁語系橋接）
├── core/
│   ├── detection/  # 引擎 + 推論（單一 dart:io 實作，無 _io/_web 後綴）
│   │   └── inference_isolate.dart   # 新增：背景 Isolate 推論服務
│   ├── platform/   # 新增：MethodChannel 封裝（ocr、device），以 Platform.isX 分派
│   ├── models/ services/ utils/
├── features/ shared/
ios/  android/  windows/   # 三個原生殼；刪除 web/ macos/
```

原則：
1. **刪除所有條件匯入**：`*_io.dart` 改名為主檔，`*_web.dart`／`*_stub.dart` 刪除。
2. 平台差異只存在於 `core/platform/` 與少數 `Platform.isIOS/isAndroid/isWindows` 判斷。
3. 所有重運算（tokenize + ONNX + 困惑度）走背景 Isolate，UI 只收進度與結果。

---

## 四、各模組整改

### 4.1 平台能力對照

| 模組 | iOS（上架） | Android（建置） | Windows（建置） |
|---|---|---|---|
| ONNX 推論 | 換新綁定（B5），目標 ORT 版本與 Web 1.30 對齊 | 同（AAR） | 同（DLL） |
| OCR | Vision `VNRecognizeTextRequest`（**已實作**） | ML Kit 中/日/拉丁（**已實作**） | `Windows.Media.Ocr`（需新寫 C++ plugin；首版可先隱藏 OCR 入口） |
| 歷史紀錄 | `sqflite` | `sqflite` | `sqflite_common_ffi` |
| 檔案匯入 | `file_picker`（UIDocumentPicker，免權限） | 同 | 同 |
| PDF 解析 | `pdfrx`（PDFium，三平台皆支援） | 同 | 同 |
| 裝置記憶體 | `com.omnitrace/device`（已實作） | 已實作 | 以 `Platform.numberOfProcessors` 估算或補 Win32 API |
| 報告 LLM | 首版不提供，走模板 | 同 | 同 |

### 4.2 推論改背景 Isolate（最重要的工程項）

- 新增 `InferenceIsolate`：長駐 Isolate 持有 `OrtSession`，以 `SendPort` 接收句子批次、回傳分數與進度。
- 模型以檔案路徑傳入 Isolate 內載入（避免跨 Isolate 複製 100MB+ bytes）。
- 沿用 Web 版的 `AdaptiveSentenceBatcher` 與逐句語意，確保跨平台分數一致。
- iOS 啟用 `com.apple.developer.kernel.increased-memory-limit` entitlement，給大模型與長文件餘裕。
- 驗收：500 字 < 5 秒（iPhone 12 等級）、分析期間 UI 維持 60fps、10 萬字文件不被系統終止。

### 4.3 端上 LLM：首版移除

- 1.2GB 模型 + llama.cpp xcframework 會讓建置、記憶體與審核複雜度大幅上升，而報告已有確定性模板回退。
- 刪除 `ios/OmniTraceLlamaBridge*`、`ios/Libs/llama.xcframework`、`android/app/src/main/jniLibs/*llama*/ggml*`、`macos/Libs`、`llama_ffi*.dart`、`llm_manager.dart`、`remote_llm_provider.dart`、`report_llm_service.dart` 的 LLM 分支。
- 日後若要加回，建議改用平台原生方案（iOS 的 Apple Foundation Models、Android 的 Gemini Nano），而不是自維護 llama.cpp 三平台編譯。

### 4.4 模型下載與儲存

- 只保留 GitHub Releases（或自有 CDN）直連，**移除 Vercel 代理與所有 ghproxy 鏡像**；保留 sha256 驗證與 HTTP 206 續傳（`model_manager_io.dart` 已有）。
- 模型存放 `Application Support`（已是），但 **iOS 必須設定 `isExcludedFromBackup`**（審核準則 2.23：可重新下載的內容不得進 iCloud 備份）——需透過 device channel 補一個原生呼叫。
- 啟動不強制下載：內建 3MB 的 SVM 模型 + 統計／風格／對抗引擎即可完成分析，大模型為可選增強。這也讓審核人員**不下載任何東西就能完整使用 App**（準則 2.1）。
- 遠端 catalog（raw.githubusercontent）保留，僅傳版本號。

### 4.5 OCR

- iOS／Android 用系統 OCR（離線、免費、無隱私疑慮）。
- **移除 Gemini OCR 與「本地 OCR 伺服器」設定**（`web_ocr_settings.dart`、`.sh/.bat` 腳本連結）：把使用者文件影像送往第三方 AI 會觸發準則 5.1.2(i) 的明確同意要求，且引導使用者下載執行 shell 腳本在 iOS 上無意義。

### 4.6 連線功能（保留，但要可關閉並揭露）

| 功能 | 送出內容 | 處理 |
|---|---|---|
| 模型更新偵測 | catalog 版本 | 保留 |
| 超連結存在性 | 網址 | 保留，改直連（去代理） |
| 文獻驗證 | DOI → Crossref／Europe PMC | 保留，改直連；首次使用前提示 |

---

## 五、App Store 合規清單（iOS）

| 項目 | 現況 | 需要做的事 |
|---|---|---|
| Privacy Manifest `PrivacyInfo.xcprivacy` | **缺** | 新增；宣告 Required Reason API：UserDefaults（`CA92.1`）、檔案時間戳（`C617.1`）、磁碟空間（`E174.1`，若檢查可用空間）；`NSPrivacyTracking=false`、無收集資料 |
| App 隱私標籤 | — | 可申報「不收集資料」，但需在說明中揭露 DOI／網址查詢 |
| Info.plist 權限字串 | 有 Location ×2、Camera、Photo | **刪除兩個 Location**（未使用，易被質疑）；Camera 只在實作拍照 OCR 時保留；`file_picker` 走系統選擇器不需 Photo 權限，若改用 PHPicker 亦免 |
| 文件開啟整合 | 無 | 加 `CFBundleDocumentTypes`（PDF/DOCX/ODT/TXT）讓「分享 → 用 App 開啟」可用，強化原生價值 |
| 加密出口 | `ITSAppUsesNonExemptEncryption=false` | 僅 HTTPS，維持即可 |
| 正式名稱 | 顯示名 OmniTrace、套件名 omnitrace、專案代號 TruthLens | 定案正式名稱並做商標檢索；統一 Bundle ID（目前 `com.omnitrace.omnitrace`，上架後不可改） |
| 裝置家族 | iPhone + iPad（`1,2`） | 若保留 iPad 需 iPad 截圖與版面驗收；否則首版改 iPhone only |
| 準確度宣稱（2.3.1／1.1.6） | catalog 註記含「AUC 1.000」等 | 商店文案與 App 內不宣稱絕對準確；報告頁固定顯示「結果僅供參考，不應作為唯一判定依據」 |
| 收費 | 未定 | 若有付費功能必須用 IAP（3.1.1），需新增 StoreKit 整合 |
| 隱私權政策／支援網址 | 目前在 Vercel Web | 遷到獨立靜態站（GitHub Pages），內容改為 App 版 |
| 審核備註 | — | 說明全部離線推論、哪些功能會連網、模型下載為可選 |
| 最低版本 | iOS 15 | 建議提升到 iOS 16（覆蓋率已足，減少測試面） |

---

## 六、清理清單（一次性刪除）

```
web/  api/  vercel.json  .vercel/
.github/workflows/deploy.yml  .github/workflows/deploy_vercel.yml
scripts/release_web.sh  scripts/sync_seo_changelog.py
test/web_seo_test.dart
macos/                                   # 未列入範圍（待確認）
ios/OmniTraceLlamaBridge/  ios/OmniTraceLlamaBridge.podspec  ios/Libs/
android/app/src/main/jniLibs/            # llama/ggml .so
lib/**/*_web.dart  lib/**/*_stub.dart  lib/core/detection/web_js_bridge.dart
lib/core/services/web_file_picker.dart  lib/core/services/pwa_install*.dart
lib/core/utils/public_locale_bridge*.dart  lib/core/detection/web_runtime*.dart
lib/features/settings/web_ocr_settings.dart
lib/core/detection/{llama_ffi*,llm_manager,remote_llm_provider}.dart
fix_*.py  rename_project.py  process_icon.py  flutter_01.log  test_interactive2.txt
CORRECTION_COMPLETION_REPORT.md
```

並同步：
- `pubspec.yaml`：移除 `web`；`flutter_launcher_icons` 刪 `web`/`macos`，`min_sdk_android` 跟隨 ML Kit 要求（21→23 建議）；`description` 改為「離線 AI 內容檢測 App」。
- l10n：刪除 Web 專屬字串（PWA、SEO、Gemini OCR、本地伺服器、遠端 LLM）。
- `.metadata` / `flutter config --no-enable-web`。
- `CLAUDE.md`、`README.md`、`docs/deployment.md`、`docs/release_checklist.md` 改寫為原生 App 流程；`docs/` 中 web/LLM 相關文件標記封存。

---

## 七、執行階段與驗收

| 階段 | 內容 | 驗收標準 | 估計 |
|---|---|---|---|
| P0 環境 | 專案移至 APFS；`flutter config --no-enable-web --enable-windows-desktop` | 能在本機執行 `flutter build ios --no-codesign` 至 Xcode 階段 | 0.5 天 |
| P1 去 Web | 執行第六節清理、移除條件匯入、`kIsWeb` 分支、代理 | `flutter analyze` 0 error；`flutter test` 全綠；`grep -r "kIsWeb\|js_interop\|package:web" lib` 為空 | 2–3 天 |
| P2 原生扶正 | 更換 ONNX Runtime 綁定（B5）；背景 Isolate 推論；excludeFromBackup；重建 `windows/`；Windows OCR 隱藏或實作 | 三平台 `flutter build` 成功；同一組 30 篇測試文本 Web 舊版 vs 原生分數差 < 0.02 | 5–8 天 |
| P3 iOS 合規 | Privacy Manifest、Info.plist、文件類型、圖示、啟動畫面、名稱與 Bundle ID 定案 | Xcode Archive 通過 `Validate App` 無警告 | 2 天 |
| P4 CI | GitHub Actions 矩陣：`macos-latest` → `build ios --no-codesign`、`ubuntu-latest` → `build apk`、`windows-latest` → `build windows`，加上 `analyze`/`test` | PR 上三平台皆綠 | 1 天 |
| P5 上架 | TestFlight 內測 → 商店素材（6.9″／13″ 截圖）、隱私標籤、審核備註 → 送審 | 審核通過 | 1–2 週（含審核） |

---

## 八、待決事項（需要你拍板）

1. **macOS**：本方案預設移除（未列入範圍）。若要保留 Mac 版（可走 Mac App Store 或 iOS App on Apple Silicon），需另外維護。
2. **正式名稱與 Bundle ID**：上架後 Bundle ID 不可更改。
3. **收費模式**：免費／買斷／訂閱——決定是否需要 StoreKit。
4. **iPad**：首版是否支援。
5. **訓練資料商用授權**：HC3 等資料集的授權是否允許商業發行。
6. **Windows OCR**：首版實作或隱藏。
