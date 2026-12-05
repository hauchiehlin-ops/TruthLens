/// 混合語言文件的逐段模型路由。
///
/// 整份文件只判一個語言時，中英夾雜的論文（英文摘要＋中文正文）只能整份送進
/// 同一顆模型：純英文偵測器讀中文段落沒有意義，中文偵測器讀英文段落也一樣。
/// 這裡改以段落為單位判斷語言，每個語言段落各自路由到最適用的已安裝變體；
/// 沒有任何適用模型的語言段落不送模型、不計分，並由引擎在報告中註明。
library;

import 'dart:math' as math;

import '../../l10n/generated/app_localizations.dart';
import '../utils/language_id.dart';
import '../utils/text_stats.dart';
import 'chunk_screening.dart';
import 'model_display_names.dart';
import 'model_manager_types.dart';
import 'variant_router.dart';

/// 一組由同一顆變體判讀的區塊。
class SegmentGroup {
  final VariantChoice choice;
  final List<int> chunkIndices;
  final Set<String> languages;

  const SegmentGroup(this.choice, this.chunkIndices, this.languages);

  InstalledModel get variant => choice.variant!;
}

/// 逐段路由計畫。[groups] 至少兩組，或一組加上未涵蓋的段落——
/// 單一變體就能處理整份文件時 [LanguageSegments.plan] 回傳 null，
/// 引擎走原本的整份文件路徑。
class SegmentPlan {
  final List<SegmentGroup> groups;

  /// 沒有適用模型而未送模型的區塊
  final List<int> uncoveredChunks;
  final Set<String> uncoveredLanguages;

  /// 各語言的字元占比（0..1），供報告揭露
  final Map<String, double> languageShares;

  const SegmentPlan({
    required this.groups,
    required this.uncoveredChunks,
    required this.uncoveredLanguages,
    required this.languageShares,
  });

  /// 涵蓋最多區塊的那組，代表這次分析的主要路由
  SegmentGroup get primary => groups.reduce(
    (a, b) => a.chunkIndices.length >= b.chunkIndices.length ? a : b,
  );
}

/// 逐段分類的合併結果，陣列皆與 `text.analysisChunks` 等長。
class SegmentedScreening {
  /// 未涵蓋的區塊為 NaN
  final List<double> chunkScores;
  final List<double> measuredChunkScores;

  /// 每個區塊所用變體的 AI 證據門檻（未涵蓋者為 NaN）
  final List<double> thresholds;
  final int measuredCount;
  final bool screened;

  const SegmentedScreening({
    required this.chunkScores,
    required this.measuredChunkScores,
    required this.thresholds,
    required this.measuredCount,
    required this.screened,
  });

  int get coveredCount => chunkScores.where((s) => !s.isNaN).length;
}

class LanguageSegments {
  /// 段落短於此長度時語言判斷不可靠，沿用文件主要語言。
  static const int minParagraphChars = 40;

  /// 某語言在文件中的字元數少於此值、且占比低於 [minShare] 時，
  /// 不單獨成組（零星引文、專有名詞不值得換一顆模型）。
  static const int minLanguageChars = 300;
  static const double minShare = 0.10;

  /// 每個分析區塊的語言代碼；無法判定時為 null。
  static List<String?> chunkLanguages(PreprocessedText text) {
    final fallback = text.language.isUndetermined ? null : text.language.code;
    final chunks = text.analysisChunks;
    final paragraphOf = text.analysisChunkParagraphIndices;
    final byParagraph = <int, StringBuffer>{};
    for (var i = 0; i < chunks.length; i++) {
      (byParagraph[paragraphOf[i]] ??= StringBuffer())
        ..write(chunks[i])
        ..write(' ');
    }
    final paragraphLanguage = <int, String?>{};
    byParagraph.forEach((paragraph, buffer) {
      final raw = buffer.toString();
      if (raw.trim().length < minParagraphChars) {
        paragraphLanguage[paragraph] = fallback;
        return;
      }
      final detected = detectLanguage(raw);
      paragraphLanguage[paragraph] = detected.isUndetermined
          ? fallback
          : detected.code;
    });
    final raw = [
      for (var i = 0; i < chunks.length; i++) paragraphLanguage[paragraphOf[i]],
    ];

    // 零星語言併回主要語言
    final chars = <String, int>{};
    for (var i = 0; i < chunks.length; i++) {
      final lang = raw[i];
      if (lang != null) chars[lang] = (chars[lang] ?? 0) + chunks[i].length;
    }
    if (chars.isEmpty) return raw;
    final total = chars.values.fold<int>(0, (a, b) => a + b);
    final dominant = chars.entries
        .reduce((a, b) => a.value >= b.value ? a : b)
        .key;
    final minor = {
      for (final e in chars.entries)
        if (e.key != dominant &&
            e.value < minLanguageChars &&
            e.value / total < minShare)
          e.key,
    };
    return [for (final lang in raw) minor.contains(lang) ? dominant : lang];
  }

  /// 依段落語言分組並各自路由。單一變體就能處理整份文件時回傳 null。
  ///
  /// [route] 依語言代碼回傳該引擎在已安裝變體中的選擇。
  static SegmentPlan? plan(
    PreprocessedText text,
    VariantChoice Function(String? language) route,
  ) {
    if (text.analysisChunks.isEmpty) return null;
    final langs = chunkLanguages(text);
    final distinct = langs.toSet();
    if (distinct.length < 2) return null;

    final chars = <String, int>{};
    var total = 0;
    for (var i = 0; i < langs.length; i++) {
      final n = text.analysisChunks[i].length;
      total += n;
      final lang = langs[i];
      if (lang != null) chars[lang] = (chars[lang] ?? 0) + n;
    }

    final choices = {for (final lang in distinct) lang: route(lang)};
    final groups =
        <String, ({VariantChoice choice, List<int> idx, Set<String> langs})>{};
    final uncovered = <int>[];
    final uncoveredLanguages = <String>{};
    for (var i = 0; i < langs.length; i++) {
      final choice = choices[langs[i]]!;
      final variant = choice.variant;
      if (variant == null || choice.fit == LanguageFit.unsupported) {
        uncovered.add(i);
        if (langs[i] != null) uncoveredLanguages.add(langs[i]!);
        continue;
      }
      final g = groups[variant.variantId] ??= (
        choice: choice,
        idx: <int>[],
        langs: <String>{},
      );
      g.idx.add(i);
      if (langs[i] != null) g.langs.add(langs[i]!);
    }
    // 全部同一顆、且沒有被排除的段落：整份文件路徑已足夠
    if (groups.length < 2 && uncovered.isEmpty) return null;
    // 完全沒有適用模型：交回整份文件路徑，由它照舊標示「不支援此語言」
    if (groups.isEmpty) return null;

    return SegmentPlan(
      groups: [
        for (final g in groups.values) SegmentGroup(g.choice, g.idx, g.langs),
      ],
      uncoveredChunks: uncovered,
      uncoveredLanguages: uncoveredLanguages,
      languageShares: {
        for (final e in chars.entries) e.key: total == 0 ? 0 : e.value / total,
      },
    );
  }

  /// 依計畫逐組分類並合併回整份文件的區塊順序。
  ///
  /// [classifierFor] 載入該組變體並回傳分類函式；回傳 null 表示載入失敗，
  /// 該組區塊視同未涵蓋。
  static Future<SegmentedScreening> classify({
    required PreprocessedText text,
    required SegmentPlan plan,
    required Future<ChunkClassifier?> Function(SegmentGroup group)
    classifierFor,
    required double Function(SegmentGroup group) thresholdFor,
    bool fastScreening = true,
    void Function(double progress)? onProgress,
  }) async {
    final n = text.analysisChunks.length;
    final scores = List<double>.filled(n, double.nan);
    final measured = List<double>.filled(n, double.nan);
    final thresholds = List<double>.filled(n, double.nan);
    var measuredCount = 0;
    var screened = false;
    final totalChunks = math.max(
      1,
      plan.groups.fold<int>(0, (s, g) => s + g.chunkIndices.length),
    );
    var done = 0;
    for (final group in plan.groups) {
      final classifier = await classifierFor(group);
      if (classifier == null) {
        done += group.chunkIndices.length;
        continue;
      }
      final threshold = thresholdFor(group);
      final result = await ChunkScreening.classify(
        chunks: [for (final i in group.chunkIndices) text.analysisChunks[i]],
        paragraphIndices: [
          for (final i in group.chunkIndices)
            text.analysisChunkParagraphIndices[i],
        ],
        classifier: classifier,
        suspicionThreshold: ChunkScreening.suspicionThresholdFor(threshold),
        enabled: fastScreening,
        onProgress: (p) => onProgress?.call(
          (done + p.clamp(0.0, 1.0) * group.chunkIndices.length) / totalChunks,
        ),
      );
      for (var k = 0; k < group.chunkIndices.length; k++) {
        final i = group.chunkIndices[k];
        scores[i] = result.chunkScores[k];
        measured[i] = result.measuredChunkScores[k];
        thresholds[i] = threshold;
      }
      measuredCount += result.measuredCount;
      screened = screened || result.screened;
      done += group.chunkIndices.length;
    }
    return SegmentedScreening(
      chunkScores: scores,
      measuredChunkScores: measured,
      thresholds: thresholds,
      measuredCount: measuredCount,
      screened: screened,
    );
  }

  /// 各組的語言適用度取最差者——只要有一個占比不小的語言段落未驗證，
  /// 整體就不能說「已驗證」。占比低於 20% 的組不拉低整體。
  static LanguageFit combinedFit(SegmentPlan plan) {
    final total = plan.groups.fold<int>(0, (s, g) => s + g.chunkIndices.length);
    var worst = LanguageFit.validated;
    for (final g in plan.groups) {
      if (total > 0 && g.chunkIndices.length / total < 0.2) continue;
      if (g.choice.fit.index > worst.index) worst = g.choice.fit;
    }
    return worst;
  }

  /// 區塊數加權的驗證比例（0..1）
  static double validatedShare(SegmentPlan plan) {
    final total = plan.groups.fold<int>(0, (s, g) => s + g.chunkIndices.length);
    if (total == 0) return 0;
    final validated = plan.groups
        .where((g) => g.choice.isValidated)
        .fold<int>(0, (s, g) => s + g.chunkIndices.length);
    return validated / total;
  }

  /// 報告用說明：每組由哪顆模型判讀、占全文多少；未涵蓋的語言段落另行註明。
  static List<String> notes(
    SegmentPlan plan,
    PreprocessedText text,
    AppLocalizations l10n,
  ) {
    final total = text.analysisChunks.fold<int>(0, (s, c) => s + c.length);
    String langs(Iterable<String> codes) =>
        codes.map((c) => localizedLanguageName(c, l10n)).join('／');
    return [
      for (final g in plan.groups)
        l10n.engineSegmentRouted(
          langs(g.languages.isEmpty ? const ['und'] : g.languages),
          total == 0
              ? 0
              : (g.chunkIndices.fold<int>(
                          0,
                          (s, i) => s + text.analysisChunks[i].length,
                        ) *
                        100 /
                        total)
                    .round(),
          localizedModelName(g.variant.variantId, g.variant.name, l10n),
        ),
      if (plan.uncoveredChunks.isNotEmpty)
        l10n.engineSegmentUncovered(
          langs(
            plan.uncoveredLanguages.isEmpty
                ? const ['und']
                : plan.uncoveredLanguages,
          ),
          plan.uncoveredChunks.length,
        ),
    ];
  }

  /// 依每區塊各自的門檻統計強訊號，略過未涵蓋（NaN）的區塊與句子。
  static SegmentStats stats(PreprocessedText text, SegmentedScreening s) {
    final scores = <double>[];
    final thresholds = <double>[];
    for (var i = 0; i < s.chunkScores.length; i++) {
      if (s.chunkScores[i].isNaN) continue;
      scores.add(s.chunkScores[i]);
      thresholds.add(s.thresholds[i]);
    }
    final perSentence = text.expandChunkScoresToSentences(
      s.measuredChunkScores,
    );
    final sentenceThresholds = text.expandChunkScoresToSentences(s.thresholds);
    var scored = 0;
    var strongSentences = 0;
    for (var i = 0; i < perSentence.length; i++) {
      if (perSentence[i].isNaN) continue;
      scored++;
      if (!sentenceThresholds[i].isNaN &&
          perSentence[i] >= sentenceThresholds[i]) {
        strongSentences++;
      }
    }
    var strongChunks = 0;
    for (var i = 0; i < scores.length; i++) {
      if (scores[i] >= thresholds[i]) strongChunks++;
    }
    return SegmentStats(
      chunkScores: scores,
      thresholds: thresholds,
      perSentence: perSentence,
      scoredSentenceCount: scored,
      strongSentenceCount: strongSentences,
      strongChunkCount: strongChunks,
    );
  }
}

/// [LanguageSegments.stats] 的結果；[chunkScores]／[thresholds] 只含已涵蓋的區塊。
class SegmentStats {
  final List<double> chunkScores;
  final List<double> thresholds;
  final List<double> perSentence;
  final int scoredSentenceCount;
  final int strongSentenceCount;
  final int strongChunkCount;

  const SegmentStats({
    required this.chunkScores,
    required this.thresholds,
    required this.perSentence,
    required this.scoredSentenceCount,
    required this.strongSentenceCount,
    required this.strongChunkCount,
  });

  double get average => chunkScores.isEmpty
      ? 0
      : chunkScores.reduce((a, b) => a + b) / chunkScores.length;

  double get strongChunkRatio =>
      chunkScores.isEmpty ? 0 : strongChunkCount / chunkScores.length;

  double get strongSentenceRatio =>
      scoredSentenceCount == 0 ? 0 : strongSentenceCount / scoredSentenceCount;
}
