import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnitrace/core/detection/engines/transformer_engine.dart';
import 'package:omnitrace/core/detection/language_segments.dart';
import 'package:omnitrace/core/detection/model_manager.dart';
import 'package:omnitrace/core/utils/text_stats.dart';
import 'package:omnitrace/l10n/generated/app_localizations.dart';

Map<String, dynamic> _variant(String id, List<String> languages) => {
  'role': 'transformer',
  'variant_id': id,
  'file_name': '$id.onnx',
  'tokenizer_file_name': '$id.json',
  'tokenizer': 'roberta-bpe',
  'ai_label_index': 1,
  'version': '1.0',
  'size_bytes': 3,
  'languages': languages,
  'ai_evidence_threshold': id == 'zh-det' ? 0.9 : 0.6,
};

Future<ModelManager> _manager(Directory dir) async {
  final installed = {
    'en-det': _variant('en-det', ['en']),
    'zh-det': _variant('zh-det', ['zh']),
  };
  for (final id in installed.keys) {
    File('${dir.path}/$id.onnx').writeAsBytesSync([1, 2, 3]);
    File('${dir.path}/$id.json').writeAsStringSync('{}');
  }
  File('${dir.path}/installed.json').writeAsStringSync(
    jsonEncode({
      'transformer': {'active': 'en-det', 'installed': installed},
    }),
  );
  final mm = ModelManager(modelsDir: dir);
  await mm.refreshInstallStates();
  return mm;
}

const _en =
    'The lowest stability boundary on the flow of concentric rotating '
    'cylinders was examined across a range of radius ratios, and the results '
    'are compared with the predictions that follow from the linear theory of '
    'the problem as it is usually stated in the literature.';

const _zh =
    '本研究採用泰勒庫埃特流場作為實驗載體，透過改變內外圓筒的轉速比，'
    '觀察環狀渦漩在臨界雷諾數附近的形態轉換過程與穩定性邊界的變化情形，'
    '並比較線性理論的預測與實驗量測之間的差異，討論可能的誤差來源。';

const _ja =
    'この研究では、同心円筒間の流れにおける安定性の境界について、'
    'さまざまな半径比で実験を行い、線形理論による予測と比較しました。'
    'その結果、臨界レイノルズ数の付近で渦の形が変わることがわかりました。';

String _doc(List<String> paragraphs) => paragraphs.join('\n\n');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l10n = lookupAppLocalizations(const Locale('en'));
  late Directory tmp;
  setUp(() => tmp = Directory.systemTemp.createTempSync('segments_'));
  tearDown(() => tmp.existsSync() ? tmp.deleteSync(recursive: true) : null);

  test('中英混合文件：各語言段落各自路由到對應模型；無適用模型的日文段落不送模型', () async {
    final engine = TransformerEngine(modelManager: await _manager(tmp));
    final text = PreprocessedText.from(
      _doc([_en, _en, _zh, _zh, _ja, _ja, _ja, _en]),
    );

    final plan = LanguageSegments.plan(text, (lang) => engine.routeFor(lang))!;

    final byVariant = {
      for (final g in plan.groups) g.variant.variantId: g.languages,
    };
    expect(byVariant, {
      'en-det': {'en'},
      'zh-det': {'zh'},
    });
    expect(plan.uncoveredLanguages, {'ja'});
    expect(plan.uncoveredChunks, isNotEmpty);

    final notes = LanguageSegments.notes(plan, text, l10n);
    expect(notes.where((n) => n.contains('were read by')), hasLength(2));
    expect(notes.last, contains('no suitable model'));
  });

  test('單一語言文件不分段，走整份文件路徑', () async {
    final engine = TransformerEngine(modelManager: await _manager(tmp));
    final text = PreprocessedText.from(_doc([_en, _en, _en]));
    expect(LanguageSegments.plan(text, (l) => engine.routeFor(l)), isNull);
  });

  test('零星的外語引文不單獨換模型', () async {
    final engine = TransformerEngine(modelManager: await _manager(tmp));
    final text = PreprocessedText.from(
      _doc([for (var i = 0; i < 12; i++) _en, _zh]),
    );
    expect(LanguageSegments.plan(text, (l) => engine.routeFor(l)), isNull);
  });

  test('逐組分類後依原順序合併，各區塊用各自變體的門檻統計', () async {
    final engine = TransformerEngine(modelManager: await _manager(tmp));
    final text = PreprocessedText.from(
      _doc([_en, _en, _zh, _zh, _ja, _ja, _ja]),
    );
    final plan = LanguageSegments.plan(text, (lang) => engine.routeFor(lang))!;

    // 英文模型一律給 0.7（跨過 0.6），中文模型一律給 0.8（未跨過 0.9）
    final screening = await LanguageSegments.classify(
      text: text,
      plan: plan,
      classifierFor: (g) async =>
          (chunks, {onProgress}) async => List.filled(
            chunks.length,
            g.variant.variantId == 'en-det' ? 0.7 : 0.8,
          ),
      thresholdFor: (g) => g.variant.aiEvidenceThreshold,
    );

    for (final i in plan.uncoveredChunks) {
      expect(screening.chunkScores[i], isNaN);
    }
    final stats = LanguageSegments.stats(text, screening);
    final enChunks = plan.groups
        .firstWhere((g) => g.variant.variantId == 'en-det')
        .chunkIndices
        .length;
    expect(stats.chunkScores.length, screening.coveredCount);
    expect(stats.strongChunkCount, enChunks);

    final p = TransformerEngine.documentProbabilityPerChunk(
      stats.chunkScores,
      stats.thresholds,
    );
    expect(p, greaterThan(0.5));
  });
}
