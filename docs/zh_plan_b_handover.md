# 交接說明：中文模型方案 B（可商用資料重訓）

> **狀態更新（2026-12-05）：使用者決定中文先只保留 zhv3，中文偵測器這條線「先暫停」。** 所有背景工作都已停止，**目前沒有任何程序在跑**。
> 字元 SVM v3 訓練了約 4.7 小時後被手動中止，沒有產出模型（`artifacts/zh_char_svm_commercial3.json` 不存在）；第 3 節的背景工作表已不適用。
> 決策細節見第 8 節。重啟時從第 5 節開始（先補「百科式問答體」人類語料）。階段 C（多語言）尚未開始，規劃在文末。

> 撰寫：2026-12-05。接手者請先讀 `CLAUDE.md`，再讀 `docs/training_data_licensing.md` 第六、七、八節（背景、數字與決策都在那裡）。

## 1. 任務與約束

**目標**：只用可商用資料，重訓三個中文模型；通過「誤報合約」才上線。

- 中文 Transformer（引擎 A）
- 中文字元 SVM（引擎 C，內建 `assets/models/detectrl_zh_char_svm.json`）
- 中文改寫偵測（引擎 D）

**合約**（`benchmark_contract.json`）：

- 人類誤報率的 Wilson 95% 上界 ≤ 1%，召回 ≥ 50%。
- 門檻只在 dev 上選（`--target-fpr 0.005`）；test 與外部集只用於報告。
- NLPCC-2025、HC3-Chinese 只能當外部評測，**不得進入訓練**。

**禁止事項**：

- 不要 commit。
- 對外上傳、付費委託撰寫、寄信，一律先問使用者。
- 未通過合約的模型不上傳、不放進 App。

**上線方式**（由主工作階段負責託管）：

- 模型上傳到公開倉庫 `hauchiehlin-ops/TruthLens-models` 的新 Release tag。
- 同步更新 `assets/model_catalog.json` 與該倉庫的 `model_catalog.json`。
- 字元 SVM 則以相同格式放回 `assets/models/detectrl_zh_char_svm.json`，並補 NOTICE；`DetectRlZhCharScorer` 會自動啟用。
- 不可商用的舊中文模型已全部刪除（commit f52ee33）。

## 2. 目前結果（所有指令都在 `training/` 下執行）

### 語料

| 語料 | 內容 |
|---|---|
| `data/zh_commercial2` | DetectRL-X、WildChat 中文、維基、FineWeb-2（2022-11 前）、CSL |
| `data/zh_commercial3` | ＋人類問答：oasst 436、外交部記者會 6,300、WebQA 5,600 |
| `data/zh_commercial4` | ＋維基條目首段 10,200；所有來源最短長度降為 80 字 |
| `data/zh_adversarial_commercial` | DetectRL-X 三種 LLM 改寫＋`zh_commercial3`，規則洗滌對稱套用 |

`zh_commercial3` 與 `zh_commercial4` 的新增人類文本都已與 NLPCC、HC3 測試集去重。

### 中文 Transformer（hfl/chinese-roberta-wwm-ext，INT8 ONNX 103 MB）

| 版本 | 門檻 | DetectRL-X test | NLPCC test | HC3 test | 判定 |
|---|---|---|---|---|---|
| commercial2 | 0.777 | 誤報 0.45%、召回 83.8% | 誤報 3.3%、召回 65% | 誤報 12.8% | ❌ |
| **commercial3** | 0.949 | 誤報 0.48%（上界 0.65%）、召回 88.1% | 誤報 0.49%（上界 0.67%）、召回 **46.2%** | 誤報 **5.1%**（上界 5.8%）、召回 84.9% | ❌ |
| commercial4 | 0.682 | 誤報 0.57%（上界 0.75%）、召回 83.7% | 誤報 **6.5%**（上界 7.1%）、召回 71.5% | 誤報 **6.3%**（上界 7.1%）、召回 85.3% | ❌ 比 commercial3 差 |

- 評估結果在 `validation/zh_detector_commercial{2,3}_*.json`。
- commercial3 在 HC3 上的誤報，主要是**百科式短定義**（「X 是指…」，100–200 字）。commercial4 因此補了維基首段。
- ⚠️ 這個調整是看了 HC3 的失敗樣本才決定的，有對評測集過擬合的風險。若 commercial4 在 HC3 上通過，請在報告中註明這點；可行的話，另找一個從未看過的中文人類集做複驗。
- **commercial4 反而變差的原因（研判）**：門檻從 0.949 掉到 0.682。dev 加入大量容易判斷的維基首段後，「dev 上 0.5% 誤報」的切點變低，外部集的誤報就跟著升高。也就是說，**校準集的組成主導了外部誤報**。建議下一步：
  1. 用困難的 dev 子集選門檻：只用 dev 中的問答類人類（mfa_qa、webqa、oasst_zh、wikipedia_zh_lead）加上 wildchat AI。做法是另存 `dev_hard.json`，給 `--calibration-corpus` 使用。
  2. 先對 commercial3 與 commercial4 都用 `dev_hard` 重新校準、重新評估，不必重訓，因為 `evaluate_external_zh_transformer.py` 每次都會重算門檻。
  3. 若某一版 NLPCC 與 HC3 的誤報上界都 ≤ 1%、召回 ≥ 50%，即通過。注意：用 HC3 的失敗樣本去挑校準子集，仍屬間接接觸評測集，報告中須註明。

### 中文字元 SVM

| 版本 | DetectRL-X | NLPCC | HC3 | 判定 |
|---|---|---|---|---|
| v1 | 誤報 0.68%、召回 97.7% | 誤報 22% | 誤報 26.5% | ❌ |
| v2 | 誤報 0.85%、召回 97.3% | 誤報 8.4% | 誤報 11.3% | ❌ |
| v3（`zh_commercial3`） | 已中止（暫停決策），無產出 | | | — |

v3 的輸出是 `artifacts/zh_char_svm_commercial3.json`，結果在 JSON 的 `validation` 欄位，鍵名 `external_nlpcc2025_test`、`external_hc3_zh_test`。

### 中文改寫偵測

- 已訓練完：`artifacts/zh_adversarial_commercial`（dev AUC 很高，dev 誤報 5.3%，此為 0.5 門檻下的數字）。
- 已匯出：`artifacts/zh_adversarial_commercial_onnx/model_int8.onnx`（sha256 `87f4991a…`）。門檻 0.972 在 dev 上以 0.5% 誤報選定。結果：

  | 測試集 | 誤報 | 召回 |
  |---|---|---|
  | 改寫測試集（含 LLM 改寫與規則洗滌） | 0.35%（上界 0.54%） | 96.2% ✅ |
  | NLPCC | 1.09%（上界 1.35%） | 51.3% ❌（略超） |
  | HC3 | 6.2%（上界 7.0%） | 84.1% ❌ |

  **判定：未通過。** 失敗原因與中文 Transformer 相同（HC3 的百科式短定義）。建議改用 `zh_commercial4` 重建改寫語料再訓練：`--extra-train`／`--extra-dev` 指向 `zh_commercial4`。
  - 注意：`evaluate_external_zh_transformer.py` 的 `per_generator` 欄位不會輸出各家族的召回。要分家族的召回，請改用 `evaluate_zh_adversarial.py --onnx ... --test data/zh_adversarial_commercial/test.jsonl`。

## 3. 交接時仍在背景執行的工作（⚠️ 已全部停止，此節僅留作重跑參考）

| 工作 | 產出 | 確認是否完成 |
|---|---|---|
| 字元 SVM v3（單執行緒，約 2–3 小時） | `artifacts/zh_char_svm_commercial3.json`、`.log` | `ps aux \| grep export_detectrl` |
| commercial4 Transformer 訓練→匯出→評估（鏈式腳本） | `artifacts/zh_detector_commercial4*`、`validation/zh_detector_commercial4_*.json` | 看 `validation` 檔是否出現 |
| 改寫偵測匯出＋評估 | `validation/zh_adversarial_commercial_*.json` | 同上 |

- commercial4 的鏈式腳本已複製到 `training/zh_chain4.sh`（未納入 git）；若背景工作中斷，就照下方指令手動重跑。
- ⚠️ 等待背景工作時，不要用 `pgrep -f '<指令片段>'` 判斷它結束沒有：它會比對到等待迴圈自己的 shell，迴圈永遠不會結束。請先用 `ps -ax -o pid,command | grep Python` 找到 PID，再用 `kill -0 <PID>` 判斷。

## 4. 常用指令

**評估一個中文 Transformer**（把 `<name>` 換成 commercial4 等）：

```bash
O=artifacts/zh_detector_<name>_onnx
.venv/bin/python export_hf_sequence_classifier.py artifacts/zh_detector_<name> $O/zh_detector_int8.onnx
for c in drx_test:data/commercial/detectrl_x/zh/test_with_label.json \
         nlpcc_test:data/nlpcc2025/test_with_label.json \
         hc3_test:data/hc3_zh/zh/test_with_label.json; do
  id=${c%%:*}; f=${c#*:}
  .venv/bin/python evaluate_external_zh_transformer.py --model $O/zh_detector_int8.onnx \
    --tokenizer $O/tokenizer.json --calibration-corpus data/zh_<語料>/dev.json --target-fpr 0.005 \
    --corpus $f --corpus-id $id --json-out validation/zh_detector_<name>_$id.json
done
```

**看 HC3 的人類誤報樣本**：`training/fp_probe.py`（參數依序為 onnx、tokenizer、語料、門檻）。它的邏輯是：

1. 用 onnxruntime 與 tokenizer 為 label 0 的文本打分（截斷 192 token）。
2. 列出分數 ≥ 門檻者。

**重建語料**：

```bash
.venv/bin/python -I prepare_zh_commercial.py --detectrl-dir data/commercial/detectrl_x/zh \
  --out-dir data/zh_commercial4 --min-chars 80 --csl 8000 --fineweb 30000 --oasst 2000 --mfa 13000 \
  --webqa 12000 --wiki-leads 12000 \
  --exclude data/nlpcc2025/test_with_label.json --exclude data/hc3_zh/zh/test_with_label.json
```

oasst 需要先以 zhv3 打分，產生 `data/commercial/oasst_zh_scored.jsonl`（已存在）。

**訓練**：

- Transformer：`.venv/bin/python train_zh_detector.py --data-dir data/<語料> --out-dir artifacts/<名稱> --max-train 40000 --max-eval 4000`，使用 MPS，約 50 分鐘。
- 字元 SVM：用 `export_detectrl_zh_char_svm.py`，參數照 `artifacts/zh_char_svm_commercial3.log` 對應的指令（見報告第六節），`--source` 要列全部語料。

**改寫偵測語料**：`prepare_zh_adversarial.py` 要用 `.venv/bin/python` 執行，**不能加 `-I`**，否則找不到 `zh_laundering`。參數：

```bash
--corpus data/zh_adv_src/detectrl_rewrite_humans.jsonl
--llm-humanized data/zh_adv_src/detectrl_rewrites.jsonl
--extra-train data/<語料>/train.json --extra-dev data/<語料>/dev.json
--exclude data/commercial/detectrl_x/zh/test_with_label.json
--exclude data/nlpcc2025/test_with_label.json
--exclude data/hc3_zh/zh/test_with_label.json
```

`group_id` 以 `pair:` 開頭時，真人原文與其改寫版會被分到同一側。

## 5. 接手後的下一步

1. **讀出三項背景工作的結果**，填入 `docs/training_data_licensing.md` 第八節（目前只寫到語料，結果表尚未填），並在 `DEVLOG.md` 頂端新增一則。
2. **判定合約**：
   - **commercial4 Transformer**：若 NLPCC 與 HC3 的誤報上界都 ≤ 1%、召回 ≥ 50%，即通過，回報主工作階段上傳。
   - **若 HC3 仍未過**：再看 HC3 誤報樣本屬於哪種語域，用可商用來源補該語域的人類文本後重訓。
   - **若只差召回**（NLPCC 46%）：可試 2 個 epoch（`--epochs 2`），或把 `--max-train` 提高到 60000。
3. **字元 SVM v3／v4**：同樣以 NLPCC、HC3 的誤報判定。若 commercial4 的語料有效，就用 `zh_commercial4` 再訓一次 SVM（v4）。
4. **改寫偵測**：
   - 誤報同樣以 NLPCC、HC3 上界 ≤ 1% 判定。
   - 召回看 `adv_test` 的 `per_generator`，那是按家族（original／rule_laundered／llm_humanized）分列的結果。
   - 若通過，App 目前讀取的介面與英文對抗模型相同（bert-wordpiece、192 token、AI 在 label 1）。
5. **任何模型通過時**：先停下來問使用者是否上傳，並準備好 sha256、檔案大小、門檻與授權字串，交給主工作階段（session `local_384b92c9-dfae-4677-8d6d-a25410747472`）或使用者。

## 6. 授權注意事項（新增來源）

| 來源 | 授權 | 風險 |
|---|---|---|
| oasst1／oasst2 | Apache-2.0 | ✅ |
| 外交部記者會（MNBVC `qa/mfa`） | 政府發布會紀錄 | 低，需律師確認 |
| WebQA（`suolyer/webqa`） | HF 標 Apache-2.0，原始資料為百度釋出 | 中 |
| CSL | 鏡像為 Apache-2.0，原 repo 無授權 | 中 |
| 維基 | CC-BY-SA | — |
| FineWeb-2 | ODC-By | — |
| WildChat | ODC-By | — |
| DetectRL-X | MIT | — |

**已排除**：

- Zhihu-KOL／MNBVC 知乎：無授權。
- wikiHow：CC-BY-NC-SA，禁止商用。
- COIG exam：內容來自版權網站（菁优网）。
- COIG human_value_alignment：疑似由 LLM 生成。
- chinese-dolly：機器翻譯，不是母語寫作。

## 7. 最新：commercial3 重新校準結果（未通過）


| 版本 | 門檻（選定方式） | DetectRL-X test | NLPCC test | HC3 test | 判定 |
|---|---|---|---|---|---|
| commercial3 | 0.949（全 dev，0.5%） | 誤報 0.48%（上界 0.65%）、召回 88.1% | 誤報 0.49%（上界 0.67%）、召回 46.2% | 誤報 5.1%（上界 5.8%）、召回 84.9% | ❌ |
| commercial4（＋維基首段） | 0.682（全 dev，0.5%） | 誤報 0.57%、召回 83.7% | 誤報 6.5%、召回 71.5% | 誤報 6.3%、召回 85.3% | ❌（dev 變容易，門檻被拉低） |
| **commercial3 重新校準** | **0.963**（困難 dev：問答類人類 1,889 篇＋WildChat 1,819 篇，0.5%） | 誤報 0.33%（上界 0.48%）、召回 85.1% ✅ | 誤報 0.31%（上界 0.46%）、召回 **38.7%** ❌ | 誤報 **3.9%**（上界 4.6%）、召回 81.0% ❌ | ❌ |
| 中文改寫偵測 v1 | 0.972（全 dev，0.5%） | 改寫測試集：誤報 0.35%、召回 96.2% | 誤報 1.09%（上界 1.35%）、召回 51.3% | 誤報 6.2%、召回 84.1% | ❌ |

**診斷**：以下門檻掃描只用於診斷，不用於選門檻。

- HC3 要壓到誤報上界 ≤ 1%，門檻需約 0.99，此時 HC3 召回只剩 46.6%。
- NLPCC 在門檻 0.95 時召回已只有 45.9%。

所以 commercial3 **不論怎麼選門檻**都無法同時通過兩個外部集，校準不是瓶頸，是模型本身對 HC3 問答體人類文本的分數太高。HC3 被誤判的樣本以「X 是指…」式的百科短定義為主。

**下一步建議**：

1. 補一批「問答體的百科式解釋」人類文本。這是 HC3 human 的主體（百度百科、知道式回答）。可商用來源仍缺；最乾淨的做法是付費委託撰寫 1,000 篇以上，這需要使用者同意。
2. 或者接受中文 Transformer 暫不上線，只保留 zhv3：在 HC3 上誤報 0.15%、召回 31%；在 DetectRL-X 上誤報上界 1.09%，略超合約。
3. 字元 SVM v3 的結果待背景訓練完成，見 `training/artifacts/zh_char_svm_commercial3.json`。


## 8. 決策（2026-12-05，使用者）：中文先只保留 zhv3

- **中文 Transformer**：只保留 `aigc-detector-zhv3-int8`（Apache-2.0，已在 catalog）。可商用重訓版（commercial2、3、4）全部不上線、不上傳。
- **中文字元 SVM、中文改寫偵測**：同樣不上線。內建 `detectrl_zh_char_svm.json` 維持缺席，`DetectRlZhCharScorer` 自動停用。中文改寫由規則式 `evasion_scanner` 頂替。
- **App 端需要的改動**（交主工作階段）：理論上不需要，zhv3 已在 catalog。唯一建議是複查 zhv3 的 `ai_evidence_threshold`（目前 0.969）。它在 DetectRL-X 上的誤報上界為 1.09%，略超合約；若要嚴格符合，門檻需略為提高。這需要用可商用的 `zh_commercial3/dev_hard.json` 重新量測後再定，不能用測試集選門檻。
- **重啟條件**：取得「百科式問答體」人類語料後（例如委託撰寫，或取得 C-ReD 商用授權），即可沿用交接文件的管線重訓，不必重寫程式。

---

# 階段 C：多語言能力（2026-12-05 由主工作階段併入，尚未開始）

使用者已核准階段 C，主工作階段把它併入中文方案 B。交接時**還沒有開始任何運算**：前一個工作階段的 quota 快用完，所以只完成規劃。

## C.0 額外約束

- **不要改 `lib/` 與 `assets/model_catalog.json`**。主工作階段正在改模型自動安裝與語言路由（model_manager、provisioner、workspace、engines）。需要改 App 的地方，請寫進 `docs/training_data_licensing.md` 新增的「九、多語言」一節，交由主工作階段處理。
- 其餘約束與方案 B 相同：只用可商用資料、通過合約才發布、不 commit；上傳、付費、寄信前先問使用者。
- **生成 AI 文本只能用 Apache-2.0／MIT 的開放權重模型**，例如 Qwen2.5-0.5B、1.5B、7B-Instruct，或 DeepSeek-V3（MIT，本機跑不動）。
  - ⚠️ **Qwen2.5-3B 和 72B 是 Qwen 自訂授權，不可用**。
  - 不要用商用 API 生成訓練資料。

## C.1 語言範圍（依 `lib/core/utils/language_id.dart`）

- 以文字系統判斷：zh、ja、ko、th
- 以停用詞判斷：en、es、pt、fr、de、it、id、ms、ru、bg、ar、ur

因此要做的是 ja、ko、fr、de、es、pt、ru、th、id、ms、it、bg、ar、ur。en 與 zh 已有。

## C.2 可商用資料來源（逐語言）

| 語言 | 真人側 | AI 側 |
|---|---|---|
| fr、de、es、pt、ru、ar | DetectRL-X（MIT，已下載於 `training/data/commercial/detectrl_x/binary_*_open.json`，欄位 `lang` 為 french、german…，每語言約 1.56 萬對）＋Wikipedia | 同一份 DetectRL-X 的 `llm_generated_text`（DeepSeek-V3、Gemini-2.5、GPT-4o、Qwen-Max）。⚠️ 這些是商用 API 的輸出，但已由資料集作者以 MIT 釋出；用來訓練「偵測器」的條款問題已列入律師清單 |
| ja、ko、th、id、ms、it、bg、ur | `wikimedia/wikipedia`（CC-BY-SA）＋`HuggingFaceFW/fineweb-2`（ODC-By，只取 dump < `CC-MAIN-2022-49`） | **本機生成**：Qwen2.5-7B-Instruct 或 1.5B-Instruct（Apache-2.0），以真人文本的主題或首句為提示，寫同語言、同長度的文章 |

FineWeb-2 的設定名：jpn_Jpan、kor_Hang、tha_Thai、ind_Latn、zsm_Latn（馬來文）、ita_Latn、bul_Cyrl、urd_Arab、fra_Latn、deu_Latn、spa_Latn、por_Latn、rus_Cyrl、arb_Arab。

**本機生成工具**：`training/binoculars/generate_ai_corpus.py` 只支援雲端 API，沒有本機模式。需要新寫一支 `training/generate_local_ai.py`：

- 用 transformers＋MPS 載入 `Qwen/Qwen2.5-7B-Instruct`（約 15 GB，fp16；記憶體不足就改用 1.5B）。
- 每語言生成 600 篇以上，150–600 字。
- 輸出 JSONL：`text`、`label=1`、`lang`、`group`（對應真人文本的 id，讓同題的真人文本與 AI 文本切分在同側）。
- 生成速度約每篇 10–30 秒，14 語言 × 600 篇需要數小時，請放背景執行。

## C.3 步驟 1：多語困惑度校準（最優先，成本最低）

1. **建校準語料** `training/data/calibration/multilingual_ppl.jsonl`：每語言真人 400 篇、AI 400 篇；JSONL 欄位為 `text`、`label`（1 = AI）、`lang`。
2. **量測**：沿用正式尺度，與中英文相同：

   ```bash
   cd training
   .venv/bin/python calibrate_multilingual_ppl.py --onnx <qwen05b INT8 onnx> --tokenizer <tokenizer 目錄> \
     --data data/calibration/multilingual_ppl.jsonl --max-length 192 --n 400 > validation/ppl_qwen05b_multilingual.txt
   ```

   - Qwen INT8 ONNX 與 tokenizer 在之前的中英文校準中用過，路徑見 `validation/ppl_qwen05b_commercial.txt` 開頭，或 `artifacts/` 下的 qwen 目錄。
   - 腳本目前按 zh／en 分組。若它不讀 `lang` 欄位，需要小改，讓它依 `lang` 逐語言輸出。
   - 已支援 `--data` 參數，GPT-2 設定鍵也相容。
3. **判定**：
   - AUC ≥ 0.65 才採用（與 `minimumUsableAuc` 相同）。
   - aiCut 取真人 5% 誤報預算下的切點（與中英文 11.26／12.03 的做法相同）。
   - humanCut 取「只有 5% AI 高於此值」的切點。
   - 過不了的語言標示「不採用」。
4. **產出**：一張可直接貼進 `lib/core/detection/perplexity_calibration.dart` 的 `_table['qwen05b-ppl-int8']` 的 Dart 片段（格式照現有 zh／en 條目），寫進報告第九節，交給主工作階段貼上。

## C.4 步驟 2：Binoculars 評估

- `lib/core/detection/binoculars_scorer.dart` 已寫好但尚未接上。
- 用 `training/binoculars/run_binoculars.py`：

  ```bash
  --observer Qwen/Qwen2.5-0.5B --performer Qwen/Qwen2.5-0.5B-Instruct --device mps --max-tokens 192
  ```

  - 語料用 C.3 的校準語料加上中英文的那一份，先轉成 `binoculars/data/corpus.jsonl` 的格式（見 `prepare_corpus.py`）。
- 用 `binoculars/evaluate.py`、`calibrate_threshold.py`（`--target-fpr 0.01`）逐語言給出門檻與 AUC。
- **值不值得接上**：比較同語言下 Binoculars 與單純困惑度（C.3）的 AUC 和 1% 誤報下的召回。
  - 明顯較好（例如 AUC 高 0.05 以上），就建議接上。
  - 同時要考慮 App 要多載入一個 Instruct 模型（約 500 MB INT8），以及兩次推論的時間。
  - 結論寫進報告第九節。

## C.5 步驟 3：多語 AI 文字偵測模型

- **基底**：`distilbert/distilbert-base-multilingual-cased`（Apache-2.0，與英文商用版相同，App 已支援 bert-wordpiece），或 `FacebookAI/xlm-roberta-base`（MIT，但 App 需要支援 sentencepiece tokenizer，要先問主工作階段）。
- **資料**：C.2 的逐語言資料，加上英文 DACTYL＋MAGE、中文 `zh_commercial4`。
  - **逐語言、逐來源平衡標籤**。這是英文的教訓：不平衡時模型會學到「這段文字來自哪個語料」，而不是「是不是 AI」。可沿用 `prepare_en_commercial.py` 的 `balance()`。
- **訓練**：`train_zh_detector.py --base-model distilbert/distilbert-base-multilingual-cased`（名稱是歷史遺留，它可以訓練任何 WordPiece 分類器）。
- **評估**：逐語言報告 test 的誤報上界與召回；外部集再加 NLPCC、HC3（中文）與 RAID（英文）。只發布每語言都過合約的語言清單，catalog 的 `languages` 只列這些語言。

## C.6 建議順序與時間估計

1. C.3 困惑度：先用 fr／de／es／pt／ru／ar（DetectRL-X 現成）跑出結果，再補需要本機生成的語言。約 2–4 小時（含生成）。
2. C.4 Binoculars：沿用 C.3 的語料，約 2 小時。
3. C.5 多語偵測模型：約 1 天（含生成與訓練）。
4. 中文方案 B 的收尾（第 5 節）與上述工作可以並行，但 GPU（MPS）同一時間只跑一個訓練或生成。
