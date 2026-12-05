/// 詞彙多樣性指標的逐語言校準。
///
/// 為什麼不用原始 TTR：它**強烈受文件長度影響**。同一篇英文論文，
/// 取前 15% 時 TTR 為 0.584、全文時只有 0.405——比值下降與內容無關，
/// 純粹是長文件重複用詞的機會較多。拿固定門檻套用，判定會隨長度漂移。
///
/// 改用 MATTR（固定窗口內的 TTR 平均）後，同一篇論文在四種長度下為
/// 0.683／0.710／0.697／0.686，實質不變。可分性也略升
/// （中文 0.673→0.704、英文 0.839→0.837 持平）。
///
/// 門檻仍需逐語言：中文逐字計詞，英文以空白斷詞，兩者的基準值不同。
/// 原本 `ttr < 0.40` 這條規則對中文真人的誤觸率高達 42.5%，對英文則是 0%
/// ——同一個數字在兩種語言裡意義完全不同。
library;

/// 單一語言的 MATTR 門檻與其實測依據
class LexicalThresholds {
  /// 低於此值視為偏 AI（用詞重複、多樣性不足）
  final double aiCut;

  /// 實測可分性（AUC）
  final double auc;

  /// 校準樣本數（真人 + AI 合計）
  final int sampleCount;

  final String provenance;

  const LexicalThresholds({
    required this.aiCut,
    required this.auc,
    required this.sampleCount,
    required this.provenance,
  });

  /// 低於此可分性不採用
  static const double minimumUsableAuc = 0.65;

  bool get isUsable => auc >= minimumUsableAuc;
}

/// 逐語言的 MATTR 校準表。
///
/// **刻意只有 AI 側，沒有人類側。** 高詞彙多樣性不作為人類撰寫的證據：
/// 實測 2026 世代 LLM 的中文輸出 MATTR 為 0.783–0.802，遠高於真人中位數
/// 0.669——若把高多樣性當成人類證據，等於主動把現代 AI 文本推向人類。
/// 這與困惑度的人類側停用是同一個理由。
const Map<String, LexicalThresholds> _table = {
  // 2026-12-05 以可商用語料重新量測（舊值以 HC3 量出，HC3 不可商業發行，
  // 見 docs/training_data_licensing.md）。結果是「低多樣性＝AI」在現代語料上
  // 方向反轉：AI 的 MATTR 反而高於真人，AUC 低於 0.5。兩個語言都低於
  // minimumUsableAuc，[LexicalCalibration.of] 因此回傳 null，統計引擎不再
  // 採計 MATTR——在 10% 誤報下只抓到 3–5% 的 AI，留著只會誤傷真人。
  // 紀錄保留，供 ESL 偏差修正判斷「此語言的 MATTR 尺度已量測過」。
  // 重測：flutter test tool/measure_lexical_calibration_test.dart
  'zh': LexicalThresholds(
    aiCut: 0.628,
    auc: 0.267,
    sampleCount: 739,
    provenance:
        'DetectRL-X 中文測試集（MIT）＋中文維基／FineWeb-2（2022-11 前）真人、'
        'WildChat 中文助理回覆（ODC-By），以 production 的斷詞程式碼量測：'
        '真人 MATTR 中位 0.717、AI 0.780、AUC 0.267（AI 多樣性較高）。'
        '偽陽性 10% 預算下切點 0.628 只命中 3.5% 的 AI。不採用。'
        '（舊 HC3 量測：AUC 0.704，2022 年 ChatGPT 樣本，已不具代表性。）',
  ),
  'en': LexicalThresholds(
    aiCut: 0.616,
    auc: 0.379,
    sampleCount: 800,
    provenance:
        'DACTYL 測試集（MIT；GPT-4o、Claude 3.5、Gemini 1.5、Llama 3.x、'
        'DeepSeek-V3 等）400＋400 筆，以 production 的斷詞程式碼量測：'
        '真人 MATTR 中位 0.700、AI 0.720、AUC 0.379（AI 多樣性較高）。'
        '偽陽性 10% 預算下切點 0.616 只命中 4.8% 的 AI。不採用。'
        '（舊 HC3 量測：AUC 0.837，2022 年 ChatGPT 樣本，已不具代表性。）',
  ),
};

/// 詞彙多樣性校準表的查詢入口
abstract final class LexicalCalibration {
  /// 取得 [languageCode] 的可用門檻；未校準或可分性不足時回傳 null。
  /// 查不到就不採計此指標——套用別的語言的門檻正是本模組要杜絕的錯誤。
  static LexicalThresholds? of(String languageCode) {
    final entry = _table[languageCode];
    if (entry == null || !entry.isUsable) return null;
    return entry;
  }

  static bool hasRecord(String languageCode) =>
      _table.containsKey(languageCode);

  static Iterable<String> get calibratedLanguages => _table.keys;
}
