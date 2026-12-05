# 計劃完成度對照（對 implementation_plan.md）

> 更新：2026-12-05（Phase 7：原生 App，取消 Web 版與端上 LLM）。
> 上架進度見 [release_checklist.md](release_checklist.md)，整改方案見 [native_app_plan.md](native_app_plan.md)。

狀態：✅ 完成 · 🟡 可運作但待強化 · ❌ 未做 · ⛔ 已取消

## 模組 1：多層級檢測引擎（Ensemble）

| 子項 | 狀態 | 說明 |
| :--- | :--- | :--- |
| A. Transformer 分類器 | ✅ | `flutter_onnxruntime`（ORT 1.28）端上推論，原生背景執行緒；WordPiece＋RoBERTa BPE tokenizer。模型：英文偵測器（可商用重訓）、`aigc-detector-zhv3`（中文），自動安裝。混合語言文件逐段路由：各語言段落用各自的模型，沒有適用模型的語言段落不計分並在報告註明。中文自訓偵測器待方案 B 重訓 |
| B. 統計分析 | ✅ | Burstiness／TTR／Entropy 啟發式；已安裝困惑度模型（DistilGPT2、Qwen2.5-0.5B）時納入真 Perplexity，門檻依「模型 × 語言」查表 |
| C. 風格特徵 | 🟡 | 規則式特徵庫（過渡詞、句式重複等）＋英文詞彙 SVM（DACTYL＋MAGE 重訓）。中文字元 SVM 不可商用已移除，待方案 B 重訓；XGBoost 未加入 |
| D. 對抗防禦 | 🟡 | 英文改寫偵測（`omnitrace-en-adversarial-commercial-int8`，RAID＋DACTYL 重訓）需下載才啟用，未安裝時回報 unavailable；中文版待方案 B 重訓 |
| 集成加權投票 | ✅ | 40／25／20／15，不可用引擎自動重分配權重 |
| ESL 偏差修正 | ✅ | 偵測非母語寫作時降低統計引擎權重（可關） |
| 逐句熱力分數 | ✅ | 神經模型逐句機率 |

## 模組 2：報告生成

| 子項 | 狀態 | 說明 |
| :--- | :--- | :--- |
| 確定性模板（`ReportComposer`） | ✅ | 依判定、混合、改寫選版面，逐句理由 |
| 本地 LLM（Gemma／llama.cpp） | ⛔ | Phase 7 移除：體積、記憶體與審核風險高，模板已足以說明判定 |
| 遠端 LLM | ⛔ | 移除：不得把文件內容送往第三方 AI（App Store 準則 5.1.2(i)） |

## 模組 3：OCR（系統內建）

| 平台 | 狀態 |
| :--- | :--- |
| iOS／iPadOS（Vision） | ✅ |
| macOS（Vision） | ✅ 實測可辨識中英 |
| Android（ML Kit，裝置端） | ✅ |
| Windows（Windows.Media.Ocr） | 🟡 C++/WinRT 已實作（`windows/runner/native_channels.cpp`），未在 Windows 實測 |
| Gemini／本地伺服器 OCR | ⛔ 隨 Web 版移除 |

## 模組 4：本地資料管理

| 子項 | 狀態 |
| :--- | :--- |
| SQLite 歷史紀錄 | ✅（Windows 用 sqflite_common_ffi） |
| 偏好設定 | ✅ |
| 模型管理（自動安裝與更新、HTTP 206 續傳、sha256、多變體、硬體選型） | ✅ 必要模型首次啟動自動下載（行動網路先問一次），catalog 換檔即自動更新；只有大型增強模型（Qwen）在分析相關文件時詢問一次。使用者不必挑模型。存於 Application Support，排除於備份 |
| 匯出（PDF／CSV／JSON／PNG 摘要卡） | ✅ |
| 自訂 ONNX 模型匯入 | 🟡 `ModelManager.importLocalModel` 與測試存在，目前沒有 UI 入口 |

## 模組 5：收費（僅 Apple 平台）

| 子項 | 狀態 |
| :--- | :--- |
| 7 天全功能試用 | ✅ 依 `AppTransaction.originalPurchaseDate` 起算，後備為本機首次啟動時間 |
| 專業版一次性買斷（StoreKit 2，非消耗型） | ✅ 已實作，待 Sandbox／TestFlight 驗證 |
| 恢復購買、付費牆 | ✅ |
| Android／Windows | ✅ 不收費，不顯示付費 UI |

## UI/UX

| 子項 | 狀態 |
| :--- | :--- |
| 輸入／分析／報告／歷史 + 首啟引導；設定併入 InputScreen endDrawer | ✅ |
| Material 3 深色優先、Inter／Noto | ✅ |
| 分析動畫（AnalysisWave） | ✅ |
| 14 種介面語系 | ✅ |
| 隱私宣告（依平台顯示）、隱私權政策與支援連結 | ✅ |
| iPad 版面 | 🟡 可執行，未逐畫面驗收 |
| 無障礙（螢幕閱讀器語意） | 🟡 輸入／分析／報告／歷史已加 Semantics；設定與模型頁待補 |

## 平台支援

| 面向 | iOS／iPadOS | macOS | Android | Windows |
| :--- | :--- | :--- | :--- | :--- |
| 發行 | App Store | Mac App Store | 不上架 | 不上架 |
| 建置（本機） | ✅ debug／release | ✅ debug／release | ✅ debug APK | ⬜ 交由 CI |
| ONNX 推論 | ✅ SPM | ✅ SPM | ✅ | 🟡 未實測 |
| 系統 OCR | ✅ | ✅ | ✅ | 🟡 未實測 |
| 裝置記憶體偵測、排除備份 | ✅ | ✅ | ✅（無需排除） | ✅（無需排除） |
| 實機執行驗證 | ⬜ | ✅ | ⬜ | ⬜ |

Web 版（含 iOS Safari）已於 Phase 7 取消，相關程式碼與文件已移除或封存至 [archive/](archive/)。

## 建議優先處理

1. **上架阻斷**：
   - 訓練資料授權：以可商用資料重訓或取消模型，見 [training_data_licensing.md](training_data_licensing.md)
   - 正式名稱與 Bundle ID
   - 隱私權政策與支援網頁上線
2. **Apple 實機驗證**：
   - iPhone／iPad 效能（500 字 < 5 秒、冷啟動 < 3 秒、記憶體 < 2GB）
   - StoreKit Sandbox 全流程
   - iPad 版面
3. **品質**：
   - 修正 5 項既有測試失敗
   - Windows 在 CI 確認建置
   - 無障礙補齊
4. **準確性**：
   - 中文改寫偵測重訓
   - 風格引擎加入 XGBoost
   - 集成權重校準
