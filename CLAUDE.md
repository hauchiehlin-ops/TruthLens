# TruthLens — 原生 AI 內容檢測 App（iOS 為主，iPadOS／macOS／Android／Windows）

**架構決策**（Phase 7，2026-12-05）：改為**原生應用程式**，取消 Flutter Web 版。
平台：**iOS 為主（上架 App Store）**，同一套程式碼支援 iPadOS、macOS、Android、Windows（後三者目前只需可建置）。
所有 AI 推論在裝置端以 ONNX Runtime（`flutter_onnxruntime`，原生背景執行緒）＋ Dart 啟發式／風格／對抗引擎完成，
文件內容不上傳。少數輔助功能（模型更新偵測、超連結與文獻 DOI 驗證）會連線，只送版本號／網址／DOI，可在設定關閉。
OCR 一律用各平台**系統內建**引擎（Vision／ML Kit／Windows.Media.Ocr）。不提供端上 LLM，報告由確定性模板生成。

整改方案與待辦見 [docs/native_app_plan.md](docs/native_app_plan.md)；原始設計見 [docs/implementation_plan.md](docs/implementation_plan.md)。

## 核心設計原則

1. **裝置端推論**：核心 AI 推論與文件內容一律留在裝置，不上傳；僅模型更新偵測、超連結存在性與
   文獻驗證（DOI → Crossref 等）會連線，只送出版本號／網址／DOI，使用者可在設定關閉。
   不得新增把文件內容或影像送往第三方 AI 的功能（App Store 準則 5.1.2(i)）
2. **透明可解釋**：每個判定附帶逐句理由，杜絕黑箱
3. **多層級分析**：文件 → 段落 → 句子 → 詞彙
4. **抗規避**：對抗改寫工具、同義詞替換、同形字攻擊
5. **多語系優先**：架構底層即支援多語言（XLM-RoBERTa，104+ 語言）

## 系統架構速覽

- **UI 層**（Flutter/Dart）：輸入（文字/OCR/文件）→ 分析進度 → AI 動態報告 → 歷史 → 設定
- **檢測引擎**（Ensemble 四子模型加權投票）：
  - A. XLM-RoBERTa 分類器（權重 40%）— 句子級
  - B. 統計分析 Perplexity/Burstiness（25%）— 滑動窗口
  - C. 風格特徵 Stylometry + XGBoost（20%）— 可解釋性最高
  - D. 對抗式防禦/改寫偵測（15%）
  - ESL 偏差修正：偵測到非母語寫作時自動降低模型 B 權重
- **報告生成**：確定性模板（`ReportComposer`）；不提供端上 LLM
- **OCR**：系統內建——Vision（iOS/iPadOS/macOS）、ML Kit（Android）、Windows.Media.Ocr（Windows），經 `com.omnitrace/ocr` MethodChannel
- **儲存**：SQLite（sqflite；Windows 用 sqflite_common_ffi）+ SharedPreferences，無後端
- **收費**：僅 Apple 平台——7 天全功能免費試用，之後一次性買斷「專業版」（App Store 內購，非消耗型）；其他平台不收費

## 專案結構（Flutter）

```
lib/
├── main.dart
├── app/          # 路由、主題、對外網址（app_links.dart）
├── core/         # detection/（引擎協調器）、models/、services/、utils/
├── features/     # input/、analysis/、report/、history/（settings/ 併入 InputScreen endDrawer）
└── shared/       # 共用 Widget
assets/models/    # 隨 App 打包的小型模型
assets/templates/ # 報告版面模板
```

## 技術約定

- Material Design 3，深色模式優先；字體 Inter + Noto Sans
- **推論**：`flutter_onnxruntime`（ORT 1.28；iOS/macOS 走 Swift Package Manager，專案已移除 CocoaPods）。最低版本 iOS 16、macOS 14、Android API 24
- **模型下載**：HTTP 206 Partial Content 續傳支援（斷點重連）
- **UI 佈局**：InputScreen 主區 + endDrawer 設定面板（取代專用設定頁）
- **版本號**：AppBar 標題內顯示（TruthLens v${displayVersion}）
- 模型自動安裝與更新（使用者不挑模型；catalog 每個變體標 `install: auto|optional`，auto 首次啟動自動下載、optional 的大型增強模型才詢問；公開倉庫 `hauchiehlin-ops/TruthLens-models` 的 Releases 直連 + sha256 驗證；遠端 catalog 也在該倉庫，只放可商用模型。程式碼倉庫上架後改 private），存於 Application Support 並排除於備份（準則 2.23）；未下載時 App 仍可用內建小模型與啟發式引擎完整分析
- 隱私權政策／支援網址：`https://universal-flow.net/<產品代號>/<語系>/privacy|support`（見 `lib/app/app_links.dart`）
- 效能目標：500 字 < 5 秒、冷啟動 < 3 秒、記憶體峰值 < 2GB

## 開發流程規則

- **每次有意義的開發進展（新功能、重大決策、問題解決）都要在 [DEVLOG.md](DEVLOG.md) 追加記錄**，格式見該檔案開頭的記錄規則
- 開發階段依 implementation_plan.md 第十一節：①基礎建設 → ②AI 引擎 → ③智慧報告 → ④打磨上架
- 尚未確認：正式名稱與 Bundle ID（準備上架時再申請）；訓練資料改用可商用的開放資料集，找不到則取消對應模型

## 模型訓練子專案（`training/`）

第一版檢測模型用公開資料集 HC3（英+中）微調，產出 INT8 量化 ONNX。**HC3 授權為研究用途，商業發行前須改用可商用資料重訓**（見 docs/native_app_plan.md）。
獨立的 Python 環境（`training/.venv`，Python 3.14 + PyTorch/MPS），不屬 Flutter 建置。
流程見 [training/README.md](training/README.md)。

```bash
cd training
.venv/bin/python prepare_data.py      # 下載整理資料（--quick 煙霧測試）
.venv/bin/python train_classifier.py  # 微調（自動用 MPS）
.venv/bin/python export_onnx.py       # 匯出 + INT8 量化
.venv/bin/python verify_onnx.py       # ONNX Runtime 推論驗證
```

## 常用指令

```bash
flutter pub get                    # 安裝依賴
flutter run -d <ios|macos|android|windows>   # 執行
flutter build ios --no-codesign    # iOS 建置檢查（另有 macos / apk / windows）
flutter test                       # 跑測試
flutter analyze                    # 靜態分析
```

**便捷開發流程**：自動版本號遞增 (patch+build) + 提交 + 推送
```bash
./scripts/commit_and_bump.sh "功能描述"
```
- 例：`./scripts/commit_and_bump.sh "新增：雷達圖報告"`
- 結果：commit → 版本遞增 → push 至遠端

**建置環境**：專案必須放在 APFS 磁碟（exFAT 外接碟無法建置／簽章 iOS）。CI：`.github/workflows/build.yml` 在四種 runner 上建置 iOS、macOS、Android、Windows。
