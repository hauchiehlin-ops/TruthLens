# TruthLens — 裝置端 AI 內容檢測 App

> 檢測文章、作業、論文中的 AI 生成內容。所有分析都在你的裝置上完成，文件內容不上傳。
>
> 目前 App 顯示名稱暫為「OmniTrace」，正式名稱與 Bundle ID 於上架前確定。

[繁體中文](#繁體中文) | [English](#english)

---

## 繁體中文

### 平台

| 平台 | 狀態 | 發行方式 |
|------|------|----------|
| **iOS**（主要平台） | 可建置 | App Store |
| iPadOS | 可建置（與 iOS 同一個 App） | App Store |
| macOS 14+ | 可建置 | Mac App Store |
| Android 7.0+（API 24） | 可建置 | 暫不上架 |
| Windows 10+ | 由 CI 建置 | 暫不上架 |

網頁版（含 iOS Safari 網頁版）已停止提供，相關程式碼已移除。

### 特色

- **裝置端推論**：檢測模型以 ONNX Runtime 在裝置上執行，搭配統計、風格與對抗改寫偵測引擎。文件內容不會送往任何伺服器或第三方 AI。
- **逐句說明**：每個判定都附上逐句理由與證據，報告由確定性模板產生，不使用生成式 AI。
- **多層級分析**：文件 → 段落 → 句子 → 詞彙。
- **抗規避**：偵測改寫工具、同義詞替換、同形字攻擊。
- **系統內建 OCR**：圖片與掃描檔使用各平台內建的文字辨識。
  - iOS／iPadOS／macOS：Apple Vision
  - Android：Google ML Kit（裝置端）
  - Windows：Windows.Media.Ocr
- **多種輸入**：貼上文字、匯入 PDF／Word／純文字，或拍照、選圖做 OCR。
- **14 種介面語系**：繁中、簡中、英、日、韓、德、法、西、葡、俄、泰、印尼、馬來等。
- **歷史紀錄**：存在本機 SQLite，可隨時刪除。

### 檢測引擎

四個子模型加權投票（Ensemble）：

| 子模型 | 權重 | 說明 |
|--------|------|------|
| A. Transformer 分類器 | 40% | 句子級，ONNX INT8 量化 |
| B. 統計分析 | 25% | Perplexity／Burstiness，滑動窗口 |
| C. 風格特徵 | 20% | Stylometry，可解釋性最高 |
| D. 對抗式防禦 | 15% | 改寫與規避偵測 |

偵測到非母語寫作時，會自動降低模型 B 的權重（ESL 偏差修正）。

App 內建小型模型（`assets/models/`），未下載任何額外模型也能完整分析。較大的模型可在設定中選擇下載：

- 來源：公開模型倉庫 [TruthLens-models](https://github.com/hauchiehlin-ops/TruthLens-models) 的 Releases，支援 HTTP 206 斷點續傳，下載後驗證 sha256。模型清單（`model_catalog.json`）也放在該倉庫，App 啟動時抓取，改清單不必更新 App。
- 存放位置：Application Support，並排除於 iCloud／iTunes 備份。

### 隱私

- 文件內容、OCR 影像與分析結果只存在裝置上。
- 只有以下輔助功能會連線，且只送出必要資訊，可在設定中關閉：
  - 模型更新偵測：只送版本號
  - 超連結存在性檢查：只送網址
  - 文獻驗證（DOI → Crossref 等）：只送 DOI 或書目資訊
- 不使用分析追蹤、不放廣告、沒有帳號系統、沒有自家後端。
- Android 上的 ML Kit 會在裝置端執行 OCR，Google 可能收集匿名使用統計（詳見 App 內隱私宣告）。
- 隱私權政策：`https://universal-flow.net/Kairumo/<語系>/privacy`
- 支援：`https://universal-flow.net/Kairumo/<語系>/support`

### 收費

- **Apple 平台**（iOS／iPadOS／macOS）：7 天全功能免費試用，之後以 App Store 內購一次買斷「專業版」（非消耗型，可恢復購買）。
- **Android／Windows**：不收費。

### 開發

#### 環境需求

- Flutter 3.50.2（stable）以上
- Xcode（iOS／macOS 建置），Android SDK（Android 建置），Visual Studio 2022 含 C++ 桌面開發工具（Windows 建置）
- iOS／macOS 使用 Swift Package Manager，**不需要 CocoaPods**
- 最低版本：iOS 16、macOS 14、Android API 24
- **專案必須放在 APFS 磁碟**。exFAT 外接碟無法建置或簽章 iOS。

#### 常用指令

```bash
flutter pub get
```

```bash
flutter run -d <ios|macos|android|windows>
```

```bash
flutter analyze
```

```bash
flutter test
```

建置檢查（不簽章）：

```bash
flutter build ios --release --no-codesign
```

```bash
flutter build macos --release
```

```bash
flutter build apk --release
```

```bash
flutter build windows --release
```

版本號遞增（patch + build）、提交並推送：

```bash
./scripts/commit_and_bump.sh "功能描述"
```

#### CI

`.github/workflows/build.yml` 會在每個 PR 與 `main` 推送時執行：

- Ubuntu：`flutter analyze`、`flutter test`
- macOS：iOS（不簽章）與 macOS release 建置
- Ubuntu：Android APK release 建置
- Windows：Windows release 建置

#### 專案結構

```
lib/
├── main.dart
├── app/          # 路由、主題、對外網址（app_links.dart）
├── core/         # detection/（引擎協調器）、models/、services/、utils/
├── features/     # input/、analysis/、report/、history/、help/
├── l10n/         # 14 種語系 ARB
└── shared/       # 共用 Widget
assets/models/    # 隨 App 打包的小型模型與授權說明
ios/ macos/ android/ windows/   # 各平台原生碼（OCR、裝置資訊 MethodChannel）
training/         # 模型訓練子專案（Python，獨立環境）
docs/             # 設計文件與整改方案
```

原生平台碼透過兩個 MethodChannel 與 Dart 溝通：

- `com.omnitrace/ocr`：系統 OCR
- `com.omnitrace/device`：實體記憶體大小、排除備份

#### 模型訓練

`training/` 是獨立的 Python 子專案（`training/.venv`，PyTorch／MPS），用來微調並匯出 INT8 量化 ONNX 模型。流程見 [training/README.md](training/README.md)。

> 第一版檢測模型使用 HC3 資料集，授權僅限研究用途。商業發行前必須改用可商用的開放資料重訓，找不到則取消對應模型。詳見 [docs/training_data_licensing.md](docs/training_data_licensing.md)。

### 文件

- [docs/native_app_plan.md](docs/native_app_plan.md)：原生 App 整改方案、決策紀錄與待辦
- [docs/implementation_plan.md](docs/implementation_plan.md)：原始系統設計
- [docs/release_checklist.md](docs/release_checklist.md)：上架檢查清單
- [DEVLOG.md](DEVLOG.md)：開發紀錄

### 限制

- AI 檢測結果是機率判斷，不是定論。請把報告當作參考證據，不要只憑分數處分學生或作者。
- 中文 Transformer 模型對現代中文 AI 文字的召回率仍不足，目前以統計與風格引擎為主要依據。

---

## English

TruthLens is a native AI-content detector for **iOS** (primary), iPadOS and macOS. It also builds for Android and Windows, but those are not published to stores. The web version has been discontinued and removed.

**How it works**

- Detection runs entirely on-device. A four-model ensemble votes on each sentence:
  - ONNX transformer classifier, 40%
  - Perplexity/burstiness statistics, 25%
  - Stylometry, 20%
  - Adversarial-rewrite detection, 15%
- Every verdict comes with sentence-level reasons.
- Reports are built from deterministic templates. No on-device or cloud LLM is used.

**OCR** uses the system engine on each platform:

- Apple Vision on iOS, iPadOS and macOS
- ML Kit on Android
- Windows.Media.Ocr on Windows

**Privacy**

- Document content never leaves the device.
- A few optional, user-disableable features connect to the network, sending only the minimum needed:
  - Model update checks send a version number.
  - Link checks send the URL.
  - DOI/citation verification sends the DOI.
- No analytics, no ads, no accounts, no backend.
- Privacy policy: `https://universal-flow.net/Kairumo/en/privacy`. Support: `https://universal-flow.net/Kairumo/en/support`.

**Pricing**

- Apple platforms: 7-day full-feature free trial, then a one-time "Pro" in-app purchase.
- Android and Windows: free.

**Build requirements**

- Flutter 3.50.2+.
- iOS and macOS use Swift Package Manager, so CocoaPods is not needed.
- Minimum OS versions: iOS 16, macOS 14, Android API 24.
- The project must live on an APFS volume.

Common commands:

```bash
flutter pub get
```

```bash
flutter test
```

```bash
flutter build ios --release --no-codesign
```

**Training data**

The first detector model was fine-tuned on HC3, which is licensed for research use only. It must be retrained on commercially licensed data before release. See [training/README.md](training/README.md).
