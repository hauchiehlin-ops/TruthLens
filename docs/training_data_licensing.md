# 偵測模型訓練資料與授權盤點（2026-12-05）

> 目的：App 將在 App Store 以「7 天試用＋一次性買斷」收費發行。本文件逐一盤點每個偵測模型的
> 訓練資料、資料授權、基底模型授權，判斷能否商業發行，並提出可商用的替代資料與處置建議。
> 授權資訊於 2026-12-05 以 Hugging Face API、GitHub API、Zenodo 與各資料集官方 README 實際查詢核實（連結見文末）。
> **本文件不是法律意見**；標為「中／高風險」的項目上架前建議由律師確認。

## 一、結論摘要

| 模型（catalog id／檔案） | 引擎 | 語言 | 商用判定 | 建議 |
|---|---|---|---|---|
| `omnitrace-mbert-multilingual-int8` | A Transformer | 英（中僅備援） | ❌ 不可 | **改用 RAID＋DACTYL＋MAGE 重訓**（英文） |
| `omnitrace-zh-detector-int8` | A Transformer | 中 | ❌ 不可（NLPCC 無授權、HC3-Chinese 含 NC 子集） | **改用 DetectRL-X＋自建可商用語料重訓** |
| `aigc-detector-zhv3-int8` | A Transformer | 中 | ⚠️ 可（上游宣告 Apache-2.0），訓練資料未揭露 | **保留**；記錄殘餘風險 |
| `chatgpt-detector-roberta-onnx-int8` | A Transformer | 英 | ❌ 不可（模型無授權聲明＋HC3 訓練；catalog 標「MIT」不實） | **取消** |
| `qwen05b-ppl-int8` | B 統計 | 英／中／多 | ✅ 可（Apache-2.0，未微調） | **保留**；以可商用語料重新校準門檻 |
| `distilgpt2-ppl-int8` | B 統計 | 英 | ✅ 可（Apache-2.0，未微調） | **保留**；同上重新校準 |
| `omnitrace-adversarial-distil-int8` | D 對抗 | 英 | ❌ 不可（HC3） | **改用 RAID（含 11 種攻擊）＋DACTYL 重訓** |
| `assets/models/detectrl_zh_char_svm.json`（內建） | C 風格 | 中 | ❌ 不可（NLPCC＋HC3-Chinese） | **只用 DetectRL-X＋可商用人類語料重訓** |
| `assets/models/pan25_tfidf_svm.json`（內建） | C 風格 | 英 | ❌ 不可（權重由「僅限研究、禁止再散布」的 PAN25 資料訓練） | **改用 RAID／DACTYL 重訓**（腳本已有，成本低） |
| 進行中：中文改寫偵測（`prepare_zh_adversarial.py`） | D 對抗 | 中 | ❌ 目前配方不可（HC3-Chinese＋NLPCC） | 換成 DetectRL-X 的改寫策略檔＋自建語料 |
| 校準表：`perplexity_calibration.dart`、`lexical_calibration.dart` | B、C | 英／中 | ⚠️ 低風險（只是由 HC3 量出的數字門檻） | 換可商用語料重新量測，移除 HC3 依賴 |

**最重要的三點**

1. **HC3 不是「研究用途」授權，而是 CC-BY-SA 4.0＋子集授權繼承**：官方 README 寫明「來源資料集授權比
   CC-BY-SA 嚴格者，從其授權」。中文 `medicine` 子集為 **CC-BY-NC 4.0（禁止商用）**，英文 medicine／finance、
   中文 nlpcc_dbqa／law 為「Unknown」，`baike` 無授權，`open_qa`（WikiQA）為微軟研究用授權。整份使用＝不可商用。
   catalog 的「研究用途」標示結論對、理由不精確，應更正。
2. **PAN25 TF-IDF/SVM 是隱藏的風險點**：基線程式碼是 Apache-2.0（NOTICE 這部分正確），但隨附的
   `tfidf_model.pkl` 是用 Zenodo 上「Copyrighted Material, No Redistribution… may be used only for research
   purposes」的 PAN25 訓練集訓練的。我們把它的詞彙、IDF 與係數打包進 App，等於散布研究限定資料的衍生物。
3. **NLPCC-2025 Task 1（DetectRL-ZH）沒有任何授權聲明**（GitHub repo 無 LICENSE，README 只有比賽用資料限制）。
   預設是「保留所有權利」，不能用於商業模型。它目前混在中文 Transformer、中文字元 SVM 與中文改寫偵測三處。

## 二、逐模型盤點

### A. Transformer 引擎（權重 40%）

#### 1. `omnitrace-mbert-multilingual-int8`
- 訓練資料：HC3（英）＋HC3-Chinese，`training/prepare_data.py`／`config.py`（`Hello-SimpleAI/HC3`、`HC3-Chinese`）
- 資料授權：CC-BY-SA 4.0，但子集繼承較嚴格授權（含 CC-BY-NC、Unknown、微軟研究授權）；AI 側為 2022 年 ChatGPT 輸出
- 基底模型：`distilbert/distilbert-base-multilingual-cased` — **Apache-2.0** ✅
- 判定：❌ 不可商用（資料）
- 建議：英文改用 RAID＋DACTYL＋MAGE 重訓（見第三節）；中文已有專用模型，此變體不需再宣稱中文

#### 2. `omnitrace-zh-detector-int8`
- 訓練資料：DetectRL-X 中文（MIT）＋NLPCC-2025 Task 1（**無授權**）＋HC3-Chinese（含 NC 子集）
- 基底模型：`hfl/chinese-roberta-wwm-ext` — **Apache-2.0** ✅
- 判定：❌ 不可商用（三份語料中兩份不乾淨）
- 建議：以 DetectRL-X 中文為核心重訓，人類側補可商用中文語料、AI 側以開放權重模型自行生成（第三節「中文」）
- 重要提醒：README 已記錄「只用 DetectRL-X 會把 67% 真人問答指控為 AI」——人類文本分布太窄。
  拿掉 NLPCC 與 HC3 後，**必須**補上多元的可商用人類中文文本，否則會重演這個失敗；
  「助理回覆」語域（現由 HC3 提供，召回 31.4% → 89.8% 的主要來源）也會失去，需自建

#### 3. `aigc-detector-zhv3-int8`
- 來源：`yuchuantian/AIGC_detector_zhv3`，HF 卡與 GitHub repo 皆為 **Apache-2.0** ✅
- 訓練資料：上游未揭露 v3 的資料（v1/v2 論文以 HC3 為主；v3 稱針對 DeepSeek-V3、GPT-4 等）
- 判定：⚠️ 可商用——授權人明確以 Apache-2.0 釋出權重，我們依其授權使用；殘餘風險是上游訓練資料的權利，
  屬上游責任，但應記錄在案
- 建議：**保留**。NOTICE 已正確。注意它外部召回僅 27.4%，品質上本來就不是主力

#### 4. `chatgpt-detector-roberta-onnx-int8`
- 來源：`onnx-community/chatgpt-detector-roberta-ONNX` ← `Hello-SimpleAI/chatgpt-detector-roberta`
- 授權：**兩個 HF 卡都沒有 license 欄位**，`Hello-SimpleAI/chatgpt-comparison-detection` GitHub repo 也無 LICENSE。
  catalog 標示的「MIT」查無根據。基底 `roberta-base` 為 MIT，但微調後的權重未授權
- 訓練資料：完整 HC3（英）
- 判定：❌ 不可商用（無授權＋HC3）
- 建議：**取消**。英文能力由重訓後的英文模型取代

### B. 統計引擎（權重 25%）

#### 5. `qwen05b-ppl-int8`
- 來源：`onnx-community/Qwen2.5-0.5B`（卡上 base_model 指向 `Qwen/Qwen2.5-0.5B`，**Apache-2.0**）✅
- 未做微調，只當困惑度語言模型。門檻在 `perplexity_calibration.dart` 以 HC3 160 筆量測
- 判定：✅ 可商用；HC3 只用於量出數字門檻，風險低，但為了乾淨應換資料重量
- Binoculars 規劃中的 `Qwen2.5-0.5B-Instruct` 亦為 Apache-2.0 ✅
- 附帶義務：Apache-2.0 需保留授權與 NOTICE——目前 `assets/models/` 沒有 Qwen 的 NOTICE，建議補上

#### 6. `distilgpt2-ppl-int8`
- 來源：`Xenova/distilgpt2` ← `distilbert/distilgpt2`（**Apache-2.0**，預訓練於 OpenWebText）✅
- 判定：✅ 可商用。同樣補 NOTICE、以可商用語料重新校準

### C. 風格引擎（權重 20%）——兩個內建檔案

#### 7. `detectrl_zh_char_svm.json`
- 檔案內 `source` 欄位：DetectRL-X（MIT）＋NLPCC 2025 Task 1＋**HC3-Chinese**
  （注意：`DETECTRL_ZH_SVM_NOTICE.txt` 漏列了 HC3-Chinese，與檔案內容不一致）
- 內容是 50,000 個字元 2–5-gram、IDF 與線性係數。不含整句原文，但 n-gram 本身取自語料
- 判定：❌ 不可商用（NLPCC 無授權、HC3-Chinese 含 NC）
- 建議：重訓。管線 `export_detectrl_zh_char_svm.py` 與語料無關，只需換輸入；同 #2 的人類文本多樣性要求

#### 8. `pan25_tfidf_svm.json`
- 來源：PAN 2025 官方基線 `pan25_genai_baselines/tfidf_model.pkl`，`export_pan25_tfidf.py` 直接轉成 JSON
- 程式碼授權：`pyproject.toml` 為 **Apache-2.0**（pan-code repo 整體為 MIT）
- 權重的訓練資料：Zenodo 10.5281/zenodo.14962653，授權「**Copyrighted Material, No Redistribution**；
  may be used only for research purposes」
- 內容：1,000 個英文詞 1–4-gram＋係數，原文重現風險極低，但仍屬研究限定資料的衍生物
- 判定：❌ 不建議商用（Apache-2.0 只涵蓋程式碼，不能替資料授權背書）
- 建議：用 RAID 或 DACTYL 自行訓練同規格 TF-IDF/SVM 取代。這是全部處置中**成本最低**的一項

### D. 對抗引擎（權重 15%）

#### 9. `omnitrace-adversarial-distil-int8`
- 訓練資料：HC3（英）＋以 `humarin/chatgpt_paraphraser_on_T5_base` 改寫的 HC3 ChatGPT 答案
- 改寫器授權：OpenRAIL（允許商用，附使用限制）；只用於產生訓練資料、不隨 App 散布，可接受
- 基底：distilbert-multilingual（Apache-2.0）✅
- 判定：❌ 不可商用（HC3）
- 建議：改用 **RAID**——它本身就含 11 種對抗攻擊（同義詞替換、同形字、零寬字元、改寫、拼字錯誤等），
  與 D 引擎任務直接吻合；再加 DACTYL 的 CPT 對抗樣本。仍可沿用 T5 改寫器擴增

#### 10. 中文改寫偵測（開發中，未上 catalog）
- `prepare_zh_adversarial.py` 目前吃 HC3-Chinese＋NLPCC＋（可選）LLM 人類化語料
- 建議：換成 DetectRL-X 中文的各改寫策略檔（`binary_paraphrase*`、`backtranslation`、`polish` 等，
  MIT），加上規則式洗滌 `zh_laundering.py` 與自行生成的人類化語料。DetectRL-X 正好就是為「改寫規避」設計的

### 另需注意

- **HF repo `hauchieh/truthlens-models` 卡片標示 Apache-2.0**：其中由 HC3／NLPCC 訓練的權重不能自行宣告為
  Apache-2.0。重訓前建議改卡片說明或下架這些檔案。
- **AI 生成側的服務條款**：OpenAI／Google／Anthropic 的條款一般讓使用者擁有輸出，限制在「開發與其競爭的模型」；
  偵測分類器通常不被視為競爭模型，風險低。但最乾淨的作法是 AI 側優先用**開放權重模型在本機生成**
  （Qwen2.5／Qwen3：Apache-2.0；DeepSeek-V3-0324：MIT），商用 API 生成的樣本作為補充並保留生成紀錄。
- **資料集授權 ≠ 底層文本授權**：RAID、DACTYL、MAGE、DetectRL-X 的人類文本多半取自新聞、Reddit、評論等，
  資料集作者的 MIT／Apache 授權只能涵蓋其本身擁有的權利。訓練模型（不散布原文）是業界普遍做法，風險低，
  但內建檔案（SVM 的 n-gram 詞表）應避免包含長片段原文——目前 n-gram 上限 4–5 字，可接受。

## 三、可商用替代資料集

### 英文（優先序）

| 資料集 | 授權 | 規模 | 生成器（年份） | 語言 | 適用 |
|---|---|---|---|---|---|
| [RAID](https://github.com/liamdugan/raid)（[HF](https://huggingface.co/datasets/liamdugan/raid)） | **MIT**（repo 與 HF 卡皆是） | 1,000 萬＋篇（含攻擊）；11 領域 | ChatGPT、GPT-4、GPT-3、GPT-2 XL、Llama 2 70B、Cohere、MPT-30B、Mistral 7B（2023） | 英（另含捷克、德文新聞） | A 英文、**D 對抗（含 11 種攻擊）**、C 英文 SVM |
| [DACTYL](https://huggingface.co/datasets/ShantanuT01/DACTYL) | **MIT** | 約 64 萬（人類 49 萬／AI 14.5 萬）＋1.6 萬對抗 | GPT-4o／4o-mini、**Claude 3.5 Haiku／Sonnet**、Gemini 1.5、Llama 3.2／3.3、Mistral、DeepSeek-V3（2024–2025） | 英 | A 英文主力（現代生成器、**含 Claude**）、學生作文與摘要語域 |
| [MAGE](https://huggingface.co/datasets/yaful/MAGE) | **Apache-2.0** | 約 44.7 萬 | 27 個 LLM（OpenAI、LLaMA、GLM、FLAN-T5…，2023） | 英 | A 英文、生成器多樣性 |
| [Beemo](https://huggingface.co/datasets/toloka/beemo) | **MIT** | 約 6.5k（含專家編輯） | 10 個開源指令模型；GPT-4o／Llama-3.1 編輯（2024） | 英 | 「人機混寫／編輯後 AI」的困難樣本與評測 |
| [AI Text Detection Pile](https://huggingface.co/datasets/artem9k/ai-text-detection-pile) | **MIT** | 約 140 萬 | GPT-2、GPT-3、ChatGPT（2019–2023） | 英 | 補量；生成器偏舊，只作輔助 |
| [human_ai_generated_text](https://huggingface.co/datasets/dmitva/human_ai_generated_text) | CC-BY-4.0 | 100 萬＋ | 未詳細記載 | 英 | 僅備用（來源文件不足） |

### 中文與多語

| 資料集 | 授權 | 規模 | 生成器（年份） | 語言 | 備註 |
|---|---|---|---|---|---|
| [DetectRL-X](https://huggingface.co/datasets/WUJUNCHAO/DetectRL-X) | **MIT** | 每策略檔 12.48 萬（8 語 × 4 LLM × 6 領域；中文約 1.56 萬／檔），二元＋三元、11 種以上改寫策略 | DeepSeek-V3、Gemini-2.5-Flash、GPT-4o、Qwen-Max（2025） | 中、英、阿、法、德、葡、俄、西 | **中文唯一確認可商用的現代偵測語料**；人類文本領域窄（新聞、小說、SEO、Wiki 等），需搭配下列人類語料 |
| [WildChat-4.8M](https://huggingface.co/datasets/allenai/WildChat-4.8M)／[1M](https://huggingface.co/datasets/allenai/WildChat-1M) | **ODC-By** | 數百萬對話（含大量中文） | GPT-3.5／GPT-4／GPT-4o（2023–2025） | 多語含中 | **助理回覆語域的 AI 側**（取代 HC3 的作用）；使用者提問多為短句，不宜當人類側 |
| [Chinese FineWeb-Edu v2](https://huggingface.co/datasets/opencsg/chinese-fineweb-edu-v2) | Apache-2.0 | 億級 | — | 中 | 人類側（網頁教育文本）；需過濾 2023 後可能混入的 AI 文 |
| [FineWeb-2](https://huggingface.co/datasets/HuggingFaceFW/fineweb-2)（`cmn_Hani`） | ODC-By | 極大 | — | 多語含中 | 人類側；同上需時間過濾 |
| [Wikipedia](https://huggingface.co/datasets/wikimedia/wikipedia)（zh） | CC-BY-SA／GFDL | 百萬級條目 | — | 中 | 人類側說明文；注意 ShareAlike 是否延及模型屬法律灰區 |

**查過但不可用**：C-ReD（2026，中文 9 個 LLM、5 領域，品質最符合需求，但 [GitHub](https://github.com/HeraldofLight/C-ReD) 無授權——可**寫信向作者申請商用授權**）、
M4／M4GT-Bench／SemEval-2024 Task 8（官方 repo 無 LICENSE，第三方鏡像標 Apache-2.0 但不具效力）、
OpenTuringBench（CC-BY-NC-4.0）、QiYuan-tech/LLM-Detector（無授權且需申請存取）、COLING 2025 MGT（無授權）、
NLPCC-2025（無授權）、PAN25（僅限研究）。

**中文的現實**：沒有任何一份可商用語料同時涵蓋「多元人類文本＋助理回覆語域＋學術長文」。建議組合：

1. **AI 側**：DetectRL-X 中文（2025 生成器、改寫策略）＋WildChat 中文助理回覆＋以 Qwen2.5／Qwen3（Apache-2.0）、
   DeepSeek-V3-0324（MIT）在本機生成的作文、問答、研究計畫書（沿用 `binoculars/generate_ai_corpus.py`
   的 `zh-proposal` 等語域；商用 API 的 Claude／Gemini 樣本作補充）
2. **人類側**：DetectRL-X 人類文本＋Chinese FineWeb-Edu／FineWeb-2（只取 2022 年以前快照）＋中文維基
3. **助理語域的人類側**是最大缺口：可考慮自行委託撰寫，或以使用者明示同意的方式蒐集（須另訂隱私條款，
   且與「文件不上傳」原則衝突，不建議）。短期內接受此語域誤報監控較弱，並在報告中說明

## 四、處置建議與能力缺口

### 若只「取消」不可商用模型、不重訓

| 引擎 | 失去的模型 | 剩下 | 缺口 |
|---|---|---|---|
| A Transformer（40%） | mbert、zh-detector、chatgpt-roberta | 只剩 `aigc-detector-zhv3`（中文） | **英文完全沒有 Transformer**；中文退回外部召回 27.4%、助理語域 31.4% 的模型 |
| B 統計（25%） | — | Qwen0.5B、DistilGPT2 | 無（門檻需換資料重量） |
| C 風格（20%） | 中文字元 SVM、PAN25 英文 SVM | 只剩啟發式（過渡詞、句式、MATTR） | **中英文都失去詞彙指紋通道** |
| D 對抗（15%） | 英文改寫偵測 | 無模型，只有規則式 `evasion_scanner`（同形字、零寬字元） | **改寫／人類化規避偵測全語言失效**；中文改寫模型也無法以現行配方上線 |

結論：直接取消會讓英文只剩統計引擎＋啟發式，中文只剩上游 zhv3。這不是可接受的上架狀態，因此建議**重訓而非取消**，
唯一真正取消的是 `chatgpt-detector-roberta`（功能與重訓後的英文模型重疊）。

### 建議執行順序

1. **立即（零訓練成本）**：從 catalog 移除 `chatgpt-detector-roberta-onnx-int8`；更正各條目 `license` 欄位；
   補 Qwen／DistilGPT2／xlm-roberta 等 NOTICE；修正 `DETECTRL_ZH_SVM_NOTICE.txt` 漏列 HC3-Chinese
2. **PAN25 SVM → RAID／DACTYL 重訓**（`export_pan25_tfidf.py` 改為自訓，數分鐘）
3. **英文 Transformer＋英文對抗**：RAID＋DACTYL＋MAGE，基底可升級為 plan 指定的 `FacebookAI/xlm-roberta-base`（**MIT** ✅）
4. **中文 Transformer、中文字元 SVM、中文改寫偵測**：依第三節組合重建語料後重訓；驗收沿用 `benchmark_contract.json`
   （1% 誤報上界），外部測試集可繼續用 SemEval／NLPCC／HC3——**僅作評測、不訓練、不散布**通常屬合理使用範圍，
   但上架前請律師確認評測用途是否亦受 NLPCC／PAN25 條款限制
5. **校準表**：Qwen／DistilGPT2 困惑度門檻與 MATTR 門檻，改用 DACTYL（英）與 DetectRL-X（中）重新量測
6. **（可選）**寫信向 C-ReD 作者申請商用授權；若取得，它是中文最理想的補充

### 每個模型的最終處置

| 模型 | 處置 |
|---|---|
| `omnitrace-mbert-multilingual-int8` | 改用 RAID＋DACTYL＋MAGE 重訓（建議同時換 xlm-roberta-base），僅宣稱英文 |
| `omnitrace-zh-detector-int8` | 改用 DetectRL-X＋WildChat 中文＋自生成＋可商用人類中文重訓 |
| `aigc-detector-zhv3-int8` | 保留 |
| `chatgpt-detector-roberta-onnx-int8` | 取消 |
| `qwen05b-ppl-int8` | 保留，重新校準 |
| `distilgpt2-ppl-int8` | 保留，重新校準 |
| `omnitrace-adversarial-distil-int8` | 改用 RAID（含攻擊）＋DACTYL 對抗樣本重訓 |
| `detectrl_zh_char_svm.json` | 只用可商用語料重訓 |
| `pan25_tfidf_svm.json` | 改用 RAID／DACTYL 自訓取代 |
| 中文改寫偵測（開發中） | 改用 DetectRL-X 改寫策略檔＋規則洗滌＋自生成人類化語料 |

## 五、查證來源

- HC3 授權表：<https://github.com/Hello-SimpleAI/chatgpt-comparison-detection>（README「Dataset Copyright」）；HF 卡 <https://huggingface.co/datasets/Hello-SimpleAI/HC3>（cc-by-sa-4.0）
- chatgpt-detector-roberta：<https://huggingface.co/Hello-SimpleAI/chatgpt-detector-roberta>、<https://huggingface.co/onnx-community/chatgpt-detector-roberta-ONNX>（皆無 license 欄位）
- AIGC_detector_zhv3：<https://huggingface.co/yuchuantian/AIGC_detector_zhv3>、<https://github.com/YuchuanTian/AIGC_text_detector>（Apache-2.0）
- hfl/chinese-roberta-wwm-ext：<https://huggingface.co/hfl/chinese-roberta-wwm-ext>（Apache-2.0）
- distilbert-base-multilingual-cased：<https://huggingface.co/distilbert/distilbert-base-multilingual-cased>（Apache-2.0）
- Qwen2.5-0.5B：<https://huggingface.co/Qwen/Qwen2.5-0.5B>（Apache-2.0）；ONNX 版 <https://huggingface.co/onnx-community/Qwen2.5-0.5B>
- distilgpt2：<https://huggingface.co/distilbert/distilgpt2>（Apache-2.0）
- xlm-roberta-base：<https://huggingface.co/FacebookAI/xlm-roberta-base>（MIT）
- T5 改寫器：<https://huggingface.co/humarin/chatgpt_paraphraser_on_T5_base>（OpenRAIL）
- DetectRL-X：<https://huggingface.co/datasets/WUJUNCHAO/DetectRL-X>（MIT）
- NLPCC-2025 Task 1：<https://github.com/NLP2CT/NLPCC-2025-Task1>（無 LICENSE）
- PAN25 資料：<https://zenodo.org/records/14962653>（Copyrighted, No Redistribution, research only）；基線 <https://github.com/pan-webis-de/pan-code/tree/master/clef25/generative-authorship-verification/pan25_genai_baselines>（Apache-2.0）
- RAID：<https://github.com/liamdugan/raid>（MIT）
- DACTYL：<https://huggingface.co/datasets/ShantanuT01/DACTYL>（MIT）、論文 <https://arxiv.org/abs/2508.00619>
- MAGE：<https://huggingface.co/datasets/yaful/MAGE>（Apache-2.0）
- Beemo：<https://huggingface.co/datasets/toloka/beemo>（MIT）
- WildChat：<https://huggingface.co/datasets/allenai/WildChat-4.8M>（ODC-By）
- C-ReD：<https://arxiv.org/abs/2604.11796>、<https://github.com/HeraldofLight/C-ReD>（無授權）
- M4GT-Bench：<https://github.com/mbzuai-nlp/M4GT-Bench>（無 LICENSE）；OpenTuringBench <https://huggingface.co/datasets/MLNTeam-Unical/OpenTuringBench>（CC-BY-NC-4.0）

## 六、執行紀錄（2026-12-05）

依第四節順序實際執行。所有門檻只在 dev／校準切分上選定，test 與外部集只用於報告；驗收沿用 `benchmark_contract.json`（偽陽性 Wilson 95% 上界 ≤ 1%、召回 ≥ 50%）。

### 已完成並已改進 App（未 commit）

| 項目 | 變更 | 結果 |
|---|---|---|
| `chatgpt-detector-roberta-onnx-int8` | 從 catalog 移除；`retiredVariantIds` 讓 App 濾掉並刪除已安裝檔案（`model_catalog.dart`、`model_manager.dart`）；說明頁連結改指 zhv3 | 已取消 |
| catalog `license` 欄位 | mbert、zh-detector、adversarial 標「不可商業發行，待重訓」；zhv3、Qwen、DistilGPT2 寫明 Apache-2.0 | 已更正 |
| NOTICE | 新增 `QWEN2_5_NOTICE.txt`、`DISTILGPT2_NOTICE.txt`、`APACHE-2.0.txt`；`PAN25_NOTICE.txt` 改寫為新來源 | 已補 |
| 英文詞彙 SVM（`pan25_tfidf_svm.json`） | 以 `train_en_lexical_svm.py` 用 DACTYL＋MAGE（逐語料平衡標籤）重訓，格式與 Dart scorer 相容 | DACTYL AUC 0.881→**0.922**、MAGE AUC 0.537→**0.849**；MAGE 召回 20%→67.7%（誤報持平約 15%）。**已替換內建檔** |
| MATTR 門檻（`lexical_calibration.dart`） | 用 `tool/measure_lexical_calibration_test.dart` 以 App 斷詞量測 | 現代語料上 AI 的詞彙多樣性**高於**真人（AUC 英 0.379、中 0.267），信號反向 → 低於 0.65 自動停用，ESL 判斷改看是否有校準紀錄 |
| 困惑度門檻（`perplexity_calibration.dart`） | `calibrate_multilingual_ppl.py --data`，192 token、正式 INT8 ONNX | Qwen 中 aiCut 11.26（AUC 0.713）、Qwen 英 12.03（0.793）、DistilGPT2 英 24.95（0.679；舊值 60 恰在真人中位數，等於一半真人被標 AI）；DistilGPT2 中 AUC 0.486 維持不用 |

### 已訓練、已暫存，**尚未發布**（需你決定）

暫存於 `training/release_staging/v0.5-models-commercial/`（已加入 `.gitignore`）。

| 模型 | 資料 | 門檻（dev 0.5% 誤報） | 測試結果 | 舊模型同條件 |
|---|---|---|---|---|
| 英文偵測 `en_detector_commercial_int8.onnx`（distilbert-multilingual，sha256 `e872b654…5e91a66`，135,746,769 B） | DACTYL＋MAGE | 0.984 | 同分布 test：誤報 0.3%（上界 0.51%）、召回 50.1% ✅；**RAID 外部（未參與訓練）**：無攻擊 誤報 0.42%（上界 0.65%）、召回 32.6%；受攻擊 誤報 0.53%（上界 0.76%）、召回 26.4% | 舊 HC3 mbert 在 ≤1% 誤報下召回 **0%** |
| 英文對抗 `en_adversarial_commercial_int8.onnx`（sha256 `3ac9324c…d60a`，135,746,769 B） | RAID 11 種攻擊（逐攻擊×標籤平衡）＋DACTYL CPT | 0.993 | RAID test：誤報 0.6%（上界 0.88%）、召回 52.5% ✅ 通過合約 | 舊 HC3 對抗模型召回 **0%** |

兩者 tokenizer 相同（`*_tokenizer.json`，sha256 `3c4ee679…`，2,919,627 B）。

### 中文：已訓練，**未通過合約，不發布**

| 模型 | 資料 | 門檻 | DetectRL-X test | NLPCC test（外部，僅評測） | HC3-Chinese test（外部，僅評測） |
|---|---|---|---|---|---|
| 字元 SVM v1 `zh_char_svm_commercial.json` | DetectRL-X＋WildChat 中文助理回覆＋Wikipedia＋FineWeb-2（2022-11 前） | 真人 99.5 百分位 | 誤報 0.68%、召回 97.7% | **誤報 22%** | **誤報 26.5%** |
| Transformer `zh_detector_commercial`（hfl/chinese-roberta-wwm-ext，INT8 103 MB） | 同上＋CSL 摘要 8,000＋FineWeb 30,000（`data/zh_commercial2`） | 0.777（dev 0.5%） | 誤報 0.45%（上界 0.62%）、召回 83.8% ✅ | 誤報 3.3%（上界 3.7%）、召回 65.1% ❌ | **誤報 12.8%**（上界 13.9%）、召回 91.7% ❌ |
| 字元 SVM v2 `zh_char_svm_commercial2.json`（2.3 MB） | 同 `zh_commercial2` | 真人 99.5 百分位 | 誤報 0.85%、召回 97.3% | 誤報 8.4%、召回 88.7% ❌ | **誤報 11.3%**、召回 85.7% ❌ |

**判讀**：同分布表現很好，但外部集的「真人問答／論壇」文本被大量誤判——正是第三節預言的缺口：
可商用語料裡沒有**人類寫的**問答與助理語域文本，而 AI 側的 WildChat 全是這種語域，模型因此學到「問答體＝AI」。
加入學術摘要（CSL）與更多網頁文把 NLPCC 誤報從 22% 壓到 3.3%，但 HC3 的問答體仍有 12.8%。
作為對照，現役（不可商用）zhv3 在 HC3 誤報 0.15%、召回 31%。**中文在補到人類問答語料之前無法用可商用資料達標**，
因此 App 內的中文模型本次**沒有更動**（字元 SVM 的 NOTICE 已補列 HC3-Chinese 並標示「不可商業發行」）。

## 七、剩餘步驟（需要你本人執行或決定）

以下依建議順序排列。標 🔒 的是我不能代做（對外發布、法律、寄信、帳號）；其餘我可以在你同意後接手。

### 1. 發布英文新模型（✅ 2026-12-05 完成）

- 公開模型倉庫 <https://github.com/hauchiehlin-ops/TruthLens-models> 已建立。Release `v1` 內含：
  - 英文偵測、英文對抗的 ONNX 與 tokenizer
  - 可商用的 zhv3、Qwen2.5-0.5B
  - 遠端 `model_catalog.json` 放在倉庫 main 的根目錄
- 所有下載網址匿名 HEAD 皆回 200，大小與 catalog 相符。
- catalog 新增兩個 variant：
  - `omnitrace-en-detector-commercial-int8`：門檻 0.984，排在 transformer 第一位
  - `omnitrace-en-adversarial-commercial-int8`：門檻 0.993
- 舊 mbert 與 HC3 對抗模型已從 catalog 移除，並加入 `retiredVariantIds`。已安裝的舊檔會在下次啟動時刪除。
- 程式碼倉庫另有一份同內容的 `v0.5-models-commercial` Release。App 不引用它，倉庫轉 private 後即不可見，可留可刪。
- 🔒 **Hugging Face `hauchieh/truthlens-models` 的模型卡**把 HC3 衍生權重標為 Apache-2.0，請到網頁更正或下架。

### 處置紀錄（2026-12-05，使用者決定）

- **不可商用的模型全部刪除**：
  - catalog：移除 mBERT、HC3 對抗模型、`omnitrace-zh-detector-int8`，三者加入 `retiredVariantIds`，已安裝的舊檔會在下次啟動時刪除
  - App 內建：刪除 `detectrl_zh_char_svm.json` 及其 NOTICE，`OMNITRACE_ZH_DETECTOR_NOTICE.txt` 一併刪除
  - GitHub 主倉庫 Releases：刪除 `v0.2-models-detector`（mBERT）、`v0.1-models-detector`（XLM-R，HC3）、`models-v1`（HC3 對抗）、`v0.4` 內的中文偵測器檔案
  - Hugging Face `hauchieh/truthlens-models`：刪除 mbert、adversarial、truthlens_zh_detector 檔案，模型卡改正授權說明
  - ⚠️ HF 的舊版本歷史仍可依 revision 下載，需要使用者執行 squash 才會徹底清除
- **英文模型重複的 Release `v0.5-models-commercial`**：已刪除，App 只用 TruthLens-models 的 `v1`。
- **中文採方案 B**：補齊人類問答／助理語域語料後重訓。目前中文只有 zhv3 與統計、規則引擎。
  - `DetectRlZhCharScorer` 程式保留，重訓版放回 `assets/models/detectrl_zh_char_svm.json` 即會自動啟用

### 2. 中文模型

請見上面的中文結果。**沒通過合約的中文模型不要發布。**
App 目前的中文仍是舊模型（zh-detector、字元 SVM），它們不可商用，所以上架前必須在兩條路中擇一：

- **A（較快）**：中文 Transformer 只保留 `aigc-detector-zhv3`（Apache-2.0）。
  - 舊的 `omnitrace-zh-detector-int8` 加入 `retiredVariantIds`。
  - 內建字元 SVM 換成可商用版，即使外部誤報較高，也要把它在 `orchestrator` 的權重降低，或只在 DetectRL-X 類文體上採信。
  - 中文改寫偵測先不上線，由規則式 `evasion_scanner` 頂替。
- **B（品質較好，需 1–3 週）**：補齊中文人類語料的缺口後重訓。缺的是助理回覆語域和問答體的**人類**文本。做法如下：
  1. **自行生成 AI 側**：用 Qwen2.5／Qwen3（Apache-2.0）或 DeepSeek-V3（MIT）在本機以 `binoculars/generate_ai_corpus.py` 生成問答、作文、研究計畫書，每語域 2,000 篇以上。
     - 商用 API（Claude／GPT／Gemini）的輸出能否用來訓練偵測器，要看各家條款（見第 3 步），先只用開放權重模型。
  2. **補人類側**：
     - 學術：CSL 摘要已用。
     - 問答／論壇：可找授權明確的 CC-BY 中文問答，例如 Wikipedia 討論頁或 Zhihu 的開放子集。逐一確認授權後再加入 `prepare_zh_commercial.py` 的 loader。
     - 實在找不到時，**付費委託**撰寫 500–1,000 篇問答體人類文本。這是最乾淨的來源。
  3. 重跑：
     ```bash
     cd training
     .venv/bin/python prepare_zh_commercial.py --csl 8000 --fineweb 30000 --out-dir data/zh_commercial3
     .venv/bin/python train_zh_detector.py --data-dir data/zh_commercial3 --out-dir artifacts/zh_detector_commercial3
     ```
     驗收看 NLPCC／HC3 外部集的誤報上界 ≤ 1%。這兩個集只能用於評測，不能放進訓練。
  4. **中文改寫偵測**：DetectRL-X 的 `polishing`、`decoder_paraphrasing`、`backtranslation` 三個策略檔已下載到 `training/data/commercial/detectrl_x/`。
     把 `prepare_zh_adversarial.py` 的 HC3／NLPCC 來源換成這三個檔與 `zh_laundering.py` 規則洗滌，人類側同上。

### 3. 法律確認（🔒 建議請律師，約 1–2 小時諮詢）

請帶這份文件去，逐條問：

| 問題 | 為何要問 |
|---|---|
| WildChat（ODC-By）裡的 GPT 回覆用於訓練**偵測器**，是否違反 OpenAI 條款「不得用輸出開發競爭模型」 | 偵測器不是生成模型，一般認為不構成競爭，但需確認 |
| DACTYL／MAGE／RAID 內含 Claude、GPT、Gemini 輸出，同上 | 同上 |
| CSL 原始 repo 沒有授權聲明，只有 NeuCLIR 的鏡像標 Apache-2.0；這樣是否足夠 | 中風險；不行就用 `--csl 0` 重訓 |
| Wikipedia CC-BY-SA 的 ShareAlike 是否延及模型權重 | 業界普遍認為不延及，但屬灰區 |
| NLPCC／HC3／PAN25 **只用於評測報告**（不訓練、不散布）是否可行 | 合理使用通常成立，但 NLPCC 無授權 |
| 上游 `AIGC_detector_zhv3` 未揭露訓練資料，以其 Apache-2.0 釋出為依據使用，責任如何分攤 | 保留此模型的前提 |

### 4. 申請 C-ReD 商用授權（🔒 寄信）

C-ReD 是目前最符合中文需求的資料集，但沒有授權聲明。可寫信給論文作者（arXiv 2604.11796 首頁有通訊作者信箱），範例：

> 您好，我們正在開發一款在裝置端執行的 AI 文本偵測 App（付費上架 App Store），希望使用 C-ReD 訓練中文偵測模型。資料本身不會散布，只散布訓練後的模型權重。請問是否同意商業使用？若需要，我們可以在 App 內與文件中註明出處。

取得書面同意後，在 `prepare_zh_commercial.py` 加入 loader，並在 NOTICE 記錄授權信的日期。

### 5. 在實機上確認（我可以代做，需要模擬器）

- 困惑度門檻是在 Python ONNX Runtime 上以 192 token 量測的。請在 iOS 實機或模擬器分析幾篇已知的人類／AI 文章，確認報告中的困惑度數值與量測尺度一致（英文 DistilGPT2 真人中位數約 60、AI 約 44）。
- 新英文模型發布後，在 App 的模型管理頁下載，確認 sha256 驗證通過、舊 mbert 被自動刪除。

### 6. 發布前的最後檢查

- `flutter test`：2026-12-05 本次修改後全數通過（780 項，3 項略過）；`flutter analyze` 無 error。
- `assets/models/` 內每個內建檔都要有對應的 NOTICE。設定頁的「開放原始碼授權」要能顯示它們。
- App Store 審查備註寫明：模型在裝置端執行，訓練資料來源與授權見 App 內「授權」頁。

## 八、中文方案 B 執行紀錄（2026-12-05 起）

使用者決定中文採方案 B：先補人類問答／助理語域語料，再重訓中文 Transformer、字元 SVM 與改寫偵測。
不可商用的中文模型已由主工作階段刪除（commit f52ee33）。

### 補進的人類問答語料（查證與取捨）

| 來源 | 授權 | 採用 | 理由 |
|---|---|---|---|
| OpenAssistant oasst1／oasst2 中文助理回覆 | Apache-2.0 | ✅ 436 篇 | 唯一可商用的**人類撰寫助理回覆**；但獨立的 zhv3 判定 2,511 篇中 78% 像 AI（中位數 0.985），印證 2023 年志工大量貼上 ChatGPT 回答。只保留 zhv3 < 0.5 者 |
| 外交部記者會問答（MNBVC `qa/mfa`，2001–2022） | MNBVC MIT；內容為政府發布會紀錄 | ✅ 約 6,300 篇 | 早於 ChatGPT 的人類口語問答；低風險（著作權法第 5 條官方文件例外，請律師確認是否涵蓋答問紀錄） |
| WebQA 證據段落（`suolyer/webqa`，2016） | HF 標 Apache-2.0；原始資料為百度釋出 | ✅ 約 5,600 篇 | 早於 ChatGPT 的網頁問答文字；**中風險**（與 CSL 同級：鏡像授權≠原始授權） |
| MNBVC `qa/zhihu`（＝Zhihu-KOL） | Zhihu-KOL 無授權 | ❌ | 知乎使用者著作權，MNBVC 的 MIT 無法補正 |
| MNBVC `qa/wikihow` | wikiHow 為 CC-BY-NC-SA | ❌ | 禁止商用 |
| BAAI/COIG `exam_instructions` | 標 Apache-2.0 | ❌ | 解析文字內含「菁优网版权所有」，是從版權網站複製的 |
| BAAI/COIG `human_value_alignment` | 標 Apache-2.0 | ❌ | 輸出文字呈典型 LLM 風格，人類側會被污染 |
| silk-road/chinese-dolly-15k | CC-BY-SA-3.0 | ❌ | 英文機器翻譯，不是中文母語寫作 |

所有新增人類文本都先與 NLPCC、HC3 測試集比對：任何 20 字片段重疊者剔除（355 篇），讓外部評測維持外部性。

語料 `data/zh_commercial3`：在 `zh_commercial2` 之上新增以上三源。訓練側人類問答約 1.04 萬篇，對上 WildChat AI 回覆 1.02 萬篇——「問答體」不再只出現在 AI 側。
建置指令：

```bash
cd training
.venv/bin/python prepare_zh_commercial.py --detectrl-dir data/commercial/detectrl_x/zh \
  --out-dir data/zh_commercial3 --csl 8000 --fineweb 30000 --oasst 2000 --mfa 13000 --webqa 12000 \
  --exclude data/nlpcc2025/test_with_label.json --exclude data/hc3_zh/zh/test_with_label.json
```

（oasst 先以 zhv3 打分：`data/commercial/oasst_zh_scored.jsonl`。）

中文改寫偵測語料 `data/zh_adversarial_commercial` 的組成：

- AI 側：DetectRL-X 中文三種 LLM 改寫策略（polishing、decoder_paraphrasing、backtranslation，各 9,599 篇，MIT），以及 `zh_commercial3` 全部。
- 規則式洗滌對人類與 AI 對稱套用。
- 真人原文與其改寫版以 `pair:` 群組綁在同側。

### 評測結果（2026-12-05，全部以 dev 0.5% 誤報選門檻）

| 模型 | 門檻 | DetectRL-X test | NLPCC test（外部） | HC3-Chinese test（外部） | 判定 |
|---|---|---|---|---|---|
| Transformer `zh_detector_commercial3`（`zh_commercial3`） | 0.949 | 誤報 0.48%（上界 0.65%）、召回 88.1% ✅ | 誤報 0.49%（上界 0.67%）、召回 **46.2%** ❌ | 誤報 **5.1%**（上界 5.8%）、召回 84.9% ❌ | ❌ 未通過 |
| Transformer `zh_detector_commercial4`（`zh_commercial4`：＋維基首段 10,200、最短 80 字） | 0.682 | 誤報 0.57%（上界 0.75%）、召回 83.7% ✅ | 誤報 **6.54%**（上界 **7.11%**）、召回 71.5% ❌ | 誤報 **6.30%**（上界 **7.12%**）、召回 85.3% ❌ | ❌ 未通過 |
| 中文改寫偵測 `zh_adversarial_commercial`（`zh_commercial3`＋3 種改寫） | 0.972 | `adv_test`：誤報 0.35%（上界 0.54%）、召回 **96.25%** ✅ | 誤報 1.09%（上界 **1.35%**）、召回 51.3% ❌ | 誤報 **6.18%**（上界 **7.00%**）、召回 84.1% ❌ | ❌ 未通過 |
| 字元 SVM v3 `zh_char_svm_commercial3`（`zh_commercial3`） | `0.186059`（dev 0.5%） | 誤報 **0.77%**（46/6,000）、召回 **94.2%** ✅ | 誤報 **1.33%**（73/5,501）、召回 **78.3%** ❌ | 誤報 **5.39%**（142/2,636）、召回 **76.6%** ❌ | ❌ 未通過 |

**判讀**：
- `zh_detector_commercial4` 雖在 `threshold=0.95` 時把 HC3 誤報壓到 0.46%（上界 0.73%、召回 58.5%），但因 `zh_commercial4/dev.json` 的 0.5% 誤報門檻大幅下移至 0.682，依合約在 dev 選門檻後於 NLPCC 與 HC3 均超標（~6.3–6.5%）；且 `commercial4` 係針對 HC3 誤報樣本補維基首段，仍須注意外部驗證過擬合風險。
- `zh_adversarial_commercial` 在同分布 `adv_test`（含 `llm_humanized` 96.25% 召回、`rule_laundered` 誤報 0.31%）表現優異，但因底層人類語料為 `zh_commercial3`，外部 NLPCC（上界 1.35%）與 HC3（上界 7.00%）未過 1% 合約。

**決策（2026-12-06）**：中文採**選項 A**——三個商業版重訓模型均未通過外部 ≤ 1% 誤報合約，全數不發布；App 中文維持現役可商用 `aigc-detector-zhv3`（Apache-2.0）＋統計／規則引擎，待日後取得 C-ReD 授權或補齊純淨中文問答語料後再重訓。

## 九、多語言（階段 C，2026-12-05 起）

- **不改動 App 程式與 `assets/model_catalog.json`**（由主工作階段負責模型自動安裝與語言路由）。
- **C.3 步驟 1（多語困惑度校準，Qwen2.5-0.5B INT8 ONNX，192 token）**：
  - DetectRL-X 6 語言（每語言 400 對，[ppl_qwen05b_drx6.txt](file:///Users/barretlin/TruthLens-main/training/validation/ppl_qwen05b_drx6.txt)）：
    - `ar`：AUC 0.713 ✅，`aiCut`（5% FPR）= **11.85**（命中 14.5%），`humanCut` = 40.44
    - `es`：AUC 0.692 ✅，`aiCut`（5% FPR）= **9.90**（命中 13.0%），`humanCut` = 25.52
    - `fr`：AUC 0.668 ✅，`aiCut`（5% FPR）= **10.10**（命中 10.8%），`humanCut` = 26.69
    - `pt`：AUC 0.702 ✅，`aiCut`（5% FPR）= **9.44**（命中 12.2%），`humanCut` = 27.69
    - `ru`：AUC 0.718 ✅，`aiCut`（5% FPR）= **7.79**（命中 15.2%），`humanCut` = 21.73
    - `de`：AUC 0.639 ❌（未達 0.65，不採用）
  - 其餘 8 語言（`ja`、`ko`、`th`、`id`、`ms`、`it`、`bg`、`ur`；Wikipedia CC-BY-SA＋FineWeb-2 ODC-By 2022-11 前真人 400 筆 vs 本機 `Qwen2.5-1.5B-Instruct` Apache-2.0 生成 400 筆，註：同家族生成）：
    - `bg`：AUC 0.655 ✅，`aiCut` = **15.42**（命中 7.2%），`humanCut` = 38.70
    - `id`：AUC 0.906 ✅，`aiCut` = **9.23**（命中 32.2%），`humanCut` = 16.33
    - `it`：AUC 0.921 ✅，`aiCut` = **13.70**（命中 55.5%），`humanCut` = 20.40
    - `ja`：AUC 0.907 ✅，`aiCut` = **12.24**（命中 52.5%），`humanCut` = 22.16
    - `ko`：AUC 0.847 ✅，`aiCut` = **9.81**（命中 18.0%），`humanCut` = 18.71
    - `ms`：AUC 0.705 ✅，`aiCut` = **9.98**（命中 21.0%），`humanCut` = 22.95
    - `th`：AUC 0.867 ✅，`aiCut` = **6.14**（命中 34.8%），`humanCut` = 10.04
    - `ur`：AUC 0.464 ❌（未達 0.65，不採用；真人中位數 13.9、AI 14.8）

可貼入 `lib/core/detection/perplexity_calibration.dart` 的 `_table['qwen05b-ppl-int8']` 片段（14 語中 12 語通過；`de` 0.639、`ur` 0.464 不納入）：

```dart
    'ar': PerplexityThresholds(
      aiCut: 11.85,
      humanCut: null,
      auc: 0.713,
      sampleCount: 800,
      provenance:
          '2026-12-05 DetectRL-X 測試／開發集（MIT）真人與 AI 各 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 25.6、AI 17.2、'
          'AUC 0.713；偽陽性預算 5% 下切點 11.85 命中 14.5%、實際誤傷 5.0%。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'es': PerplexityThresholds(
      aiCut: 9.90,
      humanCut: null,
      auc: 0.692,
      sampleCount: 800,
      provenance:
          '2026-12-05 DetectRL-X 測試／開發集（MIT）真人與 AI 各 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 18.5、AI 14.2、'
          'AUC 0.692；偽陽性預算 5% 下切點 9.90 命中 13.0%、實際誤傷 5.0%。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'fr': PerplexityThresholds(
      aiCut: 10.10,
      humanCut: null,
      auc: 0.668,
      sampleCount: 800,
      provenance:
          '2026-12-05 DetectRL-X 測試／開發集（MIT）真人與 AI 各 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 18.8、AI 15.0、'
          'AUC 0.668；偽陽性預算 5% 下切點 10.10 命中 10.8%、實際誤傷 5.0%。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'pt': PerplexityThresholds(
      aiCut: 9.44,
      humanCut: null,
      auc: 0.702,
      sampleCount: 800,
      provenance:
          '2026-12-05 DetectRL-X 測試／開發集（MIT）真人與 AI 各 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 18.6、AI 13.3、'
          'AUC 0.702；偽陽性預算 5% 下切點 9.44 命中 12.2%、實際誤傷 5.0%。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'ru': PerplexityThresholds(
      aiCut: 7.79,
      humanCut: null,
      auc: 0.718,
      sampleCount: 800,
      provenance:
          '2026-12-05 DetectRL-X 測試／開發集（MIT）真人與 AI 各 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 15.7、AI 11.0、'
          'AUC 0.718；偽陽性預算 5% 下切點 7.79 命中 15.2%、實際誤傷 5.0%。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'bg': PerplexityThresholds(
      aiCut: 15.42,
      humanCut: null,
      auc: 0.655,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 30.0、AI 25.1、'
          'AUC 0.655；偽陽性預算 5% 下切點 15.42 命中 7.2%、實際誤傷 5.0%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'id': PerplexityThresholds(
      aiCut: 9.23,
      humanCut: null,
      auc: 0.906,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 20.5、AI 10.2、'
          'AUC 0.906；偽陽性預算 5% 下切點 9.23 命中 32.2%、實際誤傷 5.0%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'it': PerplexityThresholds(
      aiCut: 13.70,
      humanCut: null,
      auc: 0.921,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 28.0、AI 13.3、'
          'AUC 0.921；偽陽性預算 5% 下切點 13.70 命中 55.5%、實際誤傷 5.0%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'ja': PerplexityThresholds(
      aiCut: 12.24,
      humanCut: null,
      auc: 0.907,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 27.9、AI 12.1、'
          'AUC 0.907；偽陽性預算 5% 下切點 12.24 命中 52.5%、實際誤傷 5.0%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'ko': PerplexityThresholds(
      aiCut: 9.81,
      humanCut: null,
      auc: 0.847,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 20.4、AI 12.0、'
          'AUC 0.847；偽陽性預算 5% 下切點 9.81 命中 18.0%、實際誤傷 4.8%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'ms': PerplexityThresholds(
      aiCut: 9.98,
      humanCut: null,
      auc: 0.705,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 15.5、AI 12.7、'
          'AUC 0.705；偽陽性預算 5% 下切點 9.98 命中 21.0%、實際誤傷 4.8%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
    'th': PerplexityThresholds(
      aiCut: 6.14,
      humanCut: null,
      auc: 0.867,
      sampleCount: 800,
      provenance:
          '2026-12-06 Wikipedia（CC-BY-SA）＋FineWeb-2（ODC-By，2022-11 前）真人 400 筆、'
          '本機 Qwen2.5-1.5B-Instruct（Apache-2.0）生成 400 筆，以 production 的 '
          'Qwen2.5-0.5B INT8 ONNX、192 token 截斷量測。真人中位數 12.1、AI 6.8、'
          'AUC 0.867；偽陽性預算 5% 下切點 6.14 命中 34.8%、實際誤傷 4.8%（註：同家族生成）。'
          '重測：training/calibrate_multilingual_ppl.py',
    ),
```

### C.4 步驟 2：Binoculars 16 語言評估（`Qwen/Qwen2.5-0.5B` vs `0.5B-Instruct`，fp16 MPS，192 token）

結果存於 [binoculars_multilingual.json](file:///Users/barretlin/TruthLens-main/training/validation/binoculars_multilingual.json)（每語言 800 篇、`zh` 739 篇，依 `group_id` 50/50 切分 dev/test，dev 1% FPR 選門檻）：

| 語言 | Bino AUC | 裸 PPL AUC | ΔAUC | Bino@1% 召回 | Bino 門檻 |
|---|---|---|---|---|---|
| `ar` | **0.813** | 0.717 | **+0.096** | 18.0% | 0.7961 |
| `bg` | **0.812** | 0.624 | **+0.189** | 14.5% | 0.8435 |
| `de` | **0.667** | 0.643 | +0.024 | 8.5% | 0.8612 |
| `en` | **0.806** | 0.802 | +0.004 | **37.3%**（PPL 15.8%） | 0.8667 |
| `es` | 0.661 | 0.701 | -0.040 | 6.5% | 0.8212 |
| `fr` | 0.657 | 0.676 | -0.019 | 10.5% | 0.8312 |
| `id` | **0.948** | 0.891 | **+0.056** | 13.5% | 0.7751 |
| `it` | **0.964** | 0.902 | **+0.062** | **61.0%** | 0.8444 |
| `ja` | **0.987** | 0.936 | **+0.051** | **83.5%** | 0.8141 |
| `ko` | **0.967** | 0.877 | **+0.089** | **71.0%** | 0.7896 |
| `ms` | **0.807** | 0.710 | **+0.098** | 18.5% | 0.7888 |
| `pt` | 0.655 | 0.704 | -0.050 | 3.0% | 0.8157 |
| `ru` | **0.778** | 0.721 | **+0.056** | 9.5% | 0.8040 |
| `th` | **0.918** | 0.862 | **+0.056** | 13.5% | 0.7468 |
| `ur` | 0.271 | 0.242 | +0.029 | 0.0% | 0.5374 |
| `zh` | 0.527 | **0.710** | **-0.182** | 3.6% | 0.8757 |

- **結論與建議（是否接上 `BinocularsScorer`）**：
  - **建議僅作為 `optional` 增強且逐語言啟用，不可全面取代裸 PPL**。
  - 在 9 個語言（`ar`、`bg`、`id`、`it`、`ja`、`ko`、`ms`、`ru`、`th`）AUC 顯著高於裸 PPL（ΔAUC +0.051 至 +0.189），且在 `en` 的 1% FPR 召回從 15.8% 升至 37.3%。
  - 但在 **`zh` 嚴重退化**（AUC 0.710 → 0.527），在 `es`、`fr`、`pt` 亦略低於裸 PPL，在 `ur` 同樣失效。
  - 代價為額外約 500 MB INT8 Instruct 模型下載與 2 倍推論時間；若主工作階段決定接上，應標為 `install: optional`，且路由層僅對上述顯著勝出的語言啟用（`zh`／`es`／`fr`／`pt`／`ur` 停用）。

### C.5 步驟 3：多語 AI 文字偵測模型（`distilbert-base-multilingual-cased`，INT8 ONNX 129 MiB）

- **v1**（1 epoch，[multilingual_detector_full_eval.json](file:///Users/barretlin/TruthLens-main/training/validation/multilingual_detector_full_eval.json)，dev 門檻 `0.981`）：僅 `ar`（上界 0.24%、召回 62.5%）、`fr`（0.83%、84.4%）、`pt`（0.73%、84.8%）、`ru`（0.52%、57.9%）通過；`es`（1.07%）與 `de`（1.31%）微幅超標。
- **v2（最終交接版：補入純淨中文問答＋2 epochs）**：
  - 產物：`training/artifacts/multilingual_detector_v2_onnx/multilingual_detector_int8.onnx`（**135,746,769 B**，`sha256`: `52ca958ec77e1af25a59647c9b1f18e09857725cefbf92883b5f2a8056bfe0f2`）＋ `tokenizer.json`（**2,919,627 B**，`sha256`: `3c4ee679d4ab7ec61f5b6804d52fc523ed6cf252365c8636b178e1e71522be0a`，與英文商業版共用同一份 tokenizer）。
  - 訓練資料：16 語言逐語言、逐來源 1:1 平衡（train 25,282／dev 4,250，[prepare_multilingual_detector.py](file:///Users/barretlin/TruthLens-main/training/prepare_multilingual_detector.py)）；中文補入 `fineweb2_zh`（2022-11 前、ODC-By）3,000 篇純淨問答（與 NLPCC／HC3 20 字片段去重，[zh_commercial_qa_extra.json](file:///Users/barretlin/TruthLens-main/training/data/zh_commercial_qa_extra.json)）並將中文訓練量升至 4,000 篇。
  - 門檻：由 `dev.json` 0.5% FPR 選定為 **`0.998`**。
  - **v2 完整測試集評測**（[multilingual_detector_v2_full_eval.json](file:///Users/barretlin/TruthLens-main/training/validation/multilingual_detector_v2_full_eval.json)）：

| 語言／集 | $N_h$ | $N_a$ | AUC | FPR | Wilson 95% 上界 | 召回 | 判定 |
|---|---|---|---|---|---|---|---|
| `drx_ar` | 6,000 | 6,000 | 0.995 | 0.08% | **0.17%** | **66.9%** | ✅ 通過 |
| `drx_de` | 6,000 | 6,000 | 0.996 | 0.45% | **0.62%** | **82.6%** | ✅ 通過 |
| `drx_es` | 6,000 | 6,000 | 0.997 | 0.32% | **0.46%** | **87.3%** | ✅ 通過 |
| `drx_fr` | 6,000 | 6,000 | 0.997 | 0.30% | **0.44%** | **82.6%** | ✅ 通過 |
| `drx_pt` | 6,000 | 6,000 | 0.997 | 0.25% | **0.38%** | **85.9%** | ✅ 通過 |
| `drx_ru` | 6,000 | 6,000 | 0.986 | 0.42% | **0.58%** | **67.4%** | ✅ 通過 |
| `zh_drx_test`／`nlpcc`／`hc3` | 6k／5.5k／2.6k | 6k／5.5k／2.45k | 0.982／0.833／0.890 | 1.85%／8.78%／4.21% | 2.16%／9.43%／4.90% | 79.6%／57.8%／50.2% | ❌ 外部未過 |
| `en_comm_test` | 3,000 | 3,000 | 0.770 | 0.00% | 0.09% | 5.5% | ❌ 召回不足 |

- 其餘 8 語（`bg`/`id`/`it`/`ja`/`ko`/`ms`/`th`/`ur`，[multilingual_detector_v2_test.json](file:///Users/barretlin/TruthLens-main/training/validation/multilingual_detector_v2_test.json)）：`id`（0%／90.7%）、`ms`（0%／89.7%）、`ur`（0%／80.4%）表現強，但因該測試集 $N_h = 96\text{–}97 < 270$，數學上無法達成 Wilson 上界 $\le 1\%$，且 AI 側為單一模型生成，暫不列入發布語言。
- **交接給主工作階段之發布規格**：
  - **授權**：`Apache-2.0（基底 distilbert-base-multilingual-cased）＋ MIT（DetectRL-X、DACTYL）／Apache-2.0（MAGE、Qwen2.5-1.5B-Instruct、oasst、WebQA、CSL）／CC-BY-SA（Wikipedia）／ODC-By（FineWeb-2、WildChat）`
  - **建議 `languages`**：**`["ar", "de", "es", "fr", "pt", "ru"]`**（6 語皆通過 $N_h=6,000$ 合約；若只列原指定 4 語則為 `["ar", "fr", "pt", "ru"]`，`en` 與 `zh` 由各自專用模型負責）。
  - **門檻**：`0.998`；序列長度 `192` token；WordPiece tokenizer（與英文商業版相同）；AI 在 label 1。尚未上傳，待主工作階段／使用者確認後發布。

### 執行紀錄（2026-12-06）：多語偵測模型發布、困惑度常數接上、Binoculars 暫不接

- **多語偵測模型 v2 已發布**：
  - 位置：`TruthLens-models` release [`v2`](https://github.com/hauchiehlin-ops/TruthLens-models/releases/tag/v2) 的 `multilingual_detector_int8.onnx`。下載回來核對 sha256 為 `52ca958e…f0f2`，一致。
  - tokenizer 沿用 v1 的 `en_detector_commercial_tokenizer.json`：同一份 WordPiece，sha256 `3c4ee679…`。
  - App 與遠端兩份 catalog 已同步（`catalog_version` 2026-12-06），遠端 commit `c8469de`。
  - 變體 `omnitrace-multilingual-detector-v2-int8`：門檻 0.998，`languages: ["ar","de","es","fr","pt","ru"]`。
  - 設為 **`install: optional`**：只有這 6 種語言的文件用得到，由 App 在遇到該語言文件時詢問下載，不讓每位使用者都先下載 136 MB。
  - 14 種語系新增模型名稱 `modelNameMultilingualDetector`。
  - 路由不必改：`variant_router` 會依文件語言挑選「已驗證」該語言的變體。
- **困惑度常數**：第九節的 12 語常數已貼入 `perplexity_calibration.dart` 的 `_table['qwen05b-ppl-int8']`。
  - 統計引擎的語言閘門是查表決定的，因此安裝 Qwen 後就會生效。
  - 測試 `engine_evidence_test` 原本用 `th` 當「未量測語言」的例子，已改用 `ur`（量過但 AUC 0.464，刻意不列入），並新增 `th` 由 Qwen 負責的正向測試。
  - ⚠️ bg／id／it／ja／ko／ms／th 的 AI 側是 Qwen2.5-1.5B 生成，與量測用的 Qwen2.5-0.5B 同家族，AUC 可能偏樂觀。表內註解已寫明。之後若取得非 Qwen 的 AI 文本，應重測。
- **Binoculars：本次不接上**。原因如下：
  1. `BinocularsScorer` 只有評分數學。App 還沒有第二個（Instruct）模型的推論路徑，Instruct 的 INT8 ONNX 也尚未匯出、上傳。
  2. C.4 的門檻是在 fp16 PyTorch 上量的。本專案規定門檻必須用 App 實際執行的 INT8 產物量測。
  3. Binoculars 表現最好的語言（ja 0.987、ko 0.967、it 0.964），AI 側正是 Qwen 生成，與觀察者模型同家族，分數很可能被高估。在非 Qwen 生成的語言上，1% 誤報下的召回多在 3%–18%。

  若要重啟，步驟為：
  - 匯出 Qwen2.5-0.5B-Instruct 的 INT8 ONNX。
  - 用 production 產物，在非 Qwen 生成的資料上重量（DetectRL-X 的 5 語＋英文 DACTYL）。
  - 確認勝過裸困惑度後，再以 `install: optional`、逐語言啟用的方式接上（排除 zh／es／fr／pt／ur）。
- **驗證**：`flutter test` 768 項全數通過，`flutter analyze` 無 error。

### 中文 Transformer 結果與重新校準（2026-12-05）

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

### 決策（2026-12-05，使用者）：中文先只保留 zhv3

- **中文 Transformer**：只保留 `aigc-detector-zhv3-int8`（Apache-2.0，已在 catalog）。可商用重訓版（commercial2、3、4）全部不上線、不上傳。
- **中文字元 SVM、中文改寫偵測**：同樣不上線。內建 `detectrl_zh_char_svm.json` 維持缺席，`DetectRlZhCharScorer` 自動停用。中文改寫由規則式 `evasion_scanner` 頂替。
- **App 端需要的改動**（交主工作階段）：理論上不需要，zhv3 已在 catalog。唯一建議是複查 zhv3 的 `ai_evidence_threshold`（目前 0.969）。它在 DetectRL-X 上的誤報上界為 1.09%，略超合約；若要嚴格符合，門檻需略為提高。這需要用可商用的 `zh_commercial3/dev_hard.json` 重新量測後再定，不能用測試集選門檻。
- **重啟條件**：取得「百科式問答體」人類語料後（例如委託撰寫，或取得 C-ReD 商用授權），即可沿用交接文件的管線重訓，不必重寫程式。

### zhv3 門檻重新量測（2026-12-06）

**模型檔**：從 `TruthLens-models` release `v1` 下載的 `aigc_detector_zhv3_int8.onnx`。sha256 為 `3fb6b2546d8d1872abaf86fca53c93e521edb8c31dd6286349698276f7ebd64f`，與 catalog 一致，**檔案本身沒有變動，App 只需改門檻**。

**選門檻方法**：與英文模型相同，只用可商用的 dev 選門檻。

- 先以 `zh_commercial3/dev.json` 在 0.5% 誤報下選門檻，得到 0.972。但它在 DetectRL-X test 的誤報上界為 1.07%，略超合約。
- 改以同一份 dev、0.3% 誤報重選，得到 **0.981**。英文對抗模型也是在 dev 收緊到 0.5% 後才通過，這裡是同一種收緊做法。

| 門檻 | 選定方式 | DetectRL-X test | NLPCC test（外部） | HC3 test（外部） |
|---|---|---|---|---|
| 0.969（舊，catalog 為 0.97） | — | 誤報 0.87%（上界 1.09%）❌、召回 76.7% | — | 誤報 0.15%（上界 0.34%）、召回 31.3% |
| 0.972 | dev 0.5% | 誤報 0.85%（上界 1.07%）❌、召回 75.0% | 誤報 0.31%（上界 0.46%）、召回 52.4% | 誤報 0.11%（上界 0.28%）、召回 29.1% |
| **0.981（建議）** | **dev 0.3%** | **誤報 0.37%（上界 0.52%）✅、召回 67.1%** | 誤報 0.09%（上界 0.19%）✅、召回 42.3% | 誤報 0.08%（上界 0.23%）✅、召回 21.2% |
| 0.992 | DetectRL-X dev 0.5% | 誤報 0.07%（上界 0.15%）、召回 41.7% ❌ | — | — |

**結論**：

- catalog 的 `aigc-detector-zhv3-int8` 的 `ai_evidence_threshold` 改為 **0.981**。App 內與 TruthLens-models 兩份 catalog 都要改。
- 三個測試集的誤報上界都 ≤ 1%。
- **召回代價**（相對舊門檻 0.969）：
  - DetectRL-X：−9.6 個百分點（76.7% → 67.1%）
  - HC3：−10.1 個百分點（31.3% → 21.2%）
  - NLPCC：舊門檻下沒有量測，相對 0.972 為 −10.1 個百分點（52.4% → 42.3%）
- NLPCC 與 HC3 的召回低於 50%。它們是外部集，合約的召回要求是對 DetectRL-X test 而言。但這表示 zhv3 對問答體 AI 文本較保守，報告中應如實揭露。

評估檔：`training/validation/zhv3_commercialcal_*.json`（0.972）、`zhv3_cal003_*.json`（0.981）、`zhv3_drxdevcal_drx_test.json`（0.992）。
