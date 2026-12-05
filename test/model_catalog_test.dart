import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnitrace/core/detection/model_catalog.dart';
import 'package:omnitrace/core/detection/model_catalog_service.dart';

/// 隨 App 打包的 catalog 是模型接線的唯一真相來源，
/// 而接線錯誤會**靜默失效**——模型照樣下載、照樣推論，只是輸出全是垃圾。
///
/// 實際發生過：多語偵測器（distilbert，WordPiece，詞表 119547）被配上
/// RoBERTa 的 byte-level BPE tokenizer，token ID 全對不上，
/// 輸出全擠在 0.5 附近。沒有任何錯誤訊息，只是引擎再也不出聲。
void main() {
  late Map<String, dynamic> catalog;

  setUpAll(() {
    catalog =
        jsonDecode(File('assets/model_catalog.json').readAsStringSync())
            as Map<String, dynamic>;
  });

  List<Map<String, dynamic>> variantsOf(String role) {
    final model = (catalog['models'] as List).firstWhere(
      (m) => (m as Map)['role'] == role,
    );
    return ((model as Map)['variants'] as List).cast<Map<String, dynamic>>();
  }

  test('分類器變體的 tokenizer 型別必須是 buildTokenizer 支援的', () {
    // 只檢查走 buildTokenizer 的分類器角色。statistical 角色由
    // PerplexityScorer 直接使用 BpeTokenizer，不經過該工廠函式，
    // 其 'gpt2-bpe' 標籤是描述性的。
    const classifierRoles = {'transformer', 'adversarial'};
    const supported = {'bert-wordpiece', 'roberta-bpe', 'none'};
    for (final role in classifierRoles) {
      for (final variant in variantsOf(role)) {
        expect(
          supported,
          contains(variant['tokenizer']),
          reason:
              '${variant['id']} 的 tokenizer「${variant['tokenizer']}」不受支援。'
              'buildTokenizer 對未知型別會靜默退回 WordPiece，'
              '詞表對不上也不會報錯。SentencePiece Unigram（XLM-RoBERTa）'
              '需先在 Dart 實作才能使用。',
        );
      }
    }
  });

  test('tokenizer 型別必須與模型底座相符', () {
    // 判斷依據取自變體自身的 source/id 描述，避免模型與 tokenizer 各說各話
    for (final variant in variantsOf('transformer')) {
      final source = '${variant['source']} ${variant['id']}'.toLowerCase();
      final tokenizer = variant['tokenizer'] as String;
      if (source.contains('bert') && !source.contains('roberta')) {
        expect(
          tokenizer,
          'bert-wordpiece',
          reason: '${variant['id']} 是 BERT 系底座，必須用 WordPiece',
        );
      }
      // 名稱含 roberta 不代表用 byte-level BPE。中文 RoBERTa（如
      // hfl/chinese-roberta-wwm-ext）沿用 BERT 的 WordPiece 分詞器與
      // 21128 字表——實測該模型的 tokenizer.json 為
      // model.type=WordPiece、pre_tokenizer=BertPreTokenizer。
      // 因此只對確實使用 BPE 的英文 RoBERTa 系列要求 byte-level BPE。
      final isChineseRoberta =
          source.contains('roberta') &&
          (source.contains('chinese') || source.contains('wwm'));
      if (source.contains('roberta') && !isChineseRoberta) {
        expect(
          tokenizer,
          'roberta-bpe',
          reason: '${variant['id']} 是 RoBERTa 系底座，必須用 byte-level BPE',
        );
      }
      if (isChineseRoberta) {
        expect(
          tokenizer,
          'bert-wordpiece',
          reason: '${variant['id']} 是中文 RoBERTa，分詞器仍是 WordPiece',
        );
      }
    }
  });

  test('模型與其 tokenizer 必須來自同一來源，不得跨模型借用', () {
    // 借用別的模型的 tokenizer＝詞表不同＝token ID 全錯，而且不會報錯
    for (final variant in variantsOf('transformer')) {
      final url = variant['url'] as String?;
      final tokenizerUrl = variant['tokenizer_url'] as String?;
      if (url == null || tokenizerUrl == null) continue;
      expect(
        _repositoryOf(tokenizerUrl),
        _repositoryOf(url),
        reason:
            '${variant['id']} 的模型與 tokenizer 來自不同 repo。'
            '詞表不同會讓 token ID 全部對不上，且不會有任何錯誤訊息。',
      );
    }
  });

  test('可下載的變體都必須標明語言、量化方式與 AI 類別索引', () {
    for (final variant in variantsOf('transformer')) {
      if ((variant['url'] as String?)?.isEmpty ?? true) continue;
      expect(
        variant['languages'],
        isNotEmpty,
        reason: '${variant['id']} 未標明語言',
      );
      expect(variant['quant'], isNotEmpty, reason: '${variant['id']} 未標明量化');
      expect(
        variant['ai_label_index'],
        anyOf(0, 1),
        reason: '${variant['id']} 的 AI 類別索引無效——取錯會讓判定完全顛倒',
      );
      final evidenceThreshold =
          (variant['ai_evidence_threshold'] as num?)?.toDouble() ?? 0.60;
      expect(
        evidenceThreshold,
        inInclusiveRange(0.50, 1.0),
        reason: '${variant['id']} 的 AI 證據門檻必須是可解釋的機率值',
      );
    }
  });

  test('現代中文變體使用獨立校準門檻；英文可商用模型只宣稱英文', () {
    final variants = variantsOf('transformer');
    final modern = variants.firstWhere(
      (v) => v['id'] == 'aigc-detector-zhv3-int8',
    );
    final english = variants.firstWhere(
      (v) => v['id'] == 'omnitrace-en-detector-commercial-int8',
    );

    expect(modern['languages'], contains('zh'));
    // 0.981 只用可商用 dev 選出（誤報 0.3%）；舊值 0.97 在 DetectRL-X test
    // 誤報上界 1.09%，略超 1% 合約。三個外部集誤報上界皆 ≤ 0.52%。
    expect(modern['ai_evidence_threshold'], 0.981);
    expect(english['languages'], ['en']);
    expect(english['ai_evidence_threshold'], 0.984);
  });

  test('以 HC3 訓練的舊變體已退役，不得出現在 catalog', () {
    const retired = [
      'omnitrace-mbert-multilingual-int8',
      'omnitrace-adversarial-distil-int8',
      'chatgpt-detector-roberta-onnx-int8',
    ];
    final ids = [
      for (final role in ['transformer', 'statistical', 'adversarial'])
        for (final v in variantsOf(role)) v['id'],
    ];
    for (final id in retired) {
      expect(ids, isNot(contains(id)));
      expect(retiredVariantIds, contains(id));
    }
  });

  test('多語言變體排在英文專用變體之前（品質優先）', () {
    final variants = variantsOf('transformer');
    final firstMultilingual = variants.indexWhere(
      (v) => (v['languages'] as List).contains('multi'),
    );
    final firstEnglishOnly = variants.indexWhere(
      (v) =>
          (v['languages'] as List).length == 1 &&
          (v['languages'] as List).first == 'en',
    );
    if (firstMultilingual >= 0 && firstEnglishOnly >= 0) {
      expect(
        firstMultilingual,
        lessThan(firstEnglishOnly),
        reason: '純英文模型對中日韓文結構上無效，不該排在多語模型之前',
      );
    }
  });

  test('模型來源不得指向已改為私有或舊專案的下載位置', () {
    for (final model in catalog['models'] as List) {
      for (final v in ((model as Map)['variants'] as List)) {
        final variant = v as Map<String, dynamic>;
        for (final key in ['url', 'tokenizer_url']) {
          final url = variant[key] as String?;
          if (url == null || url.isEmpty) continue;
          final uri = Uri.parse(url);
          expect(
            url,
            isNot(contains('hauchieh/omnitrace-models')),
            reason:
                '${variant['id']} 的 $key 指向目前匿名下載會回 HTTP 401 的私有 HuggingFace repo',
          );
          if (uri.host == 'github.com') {
            expect(
              uri.pathSegments,
              anyOf(contains('TruthLens-models'), contains('TruthLens')),
              reason: '${variant['id']} 的 $key 不得再指向改名前的 OmniTrace release',
            );
          }
        }
      }
    }
  });

  test('遠端 catalog 來源必須指向公開的 TruthLens-models repo', () {
    // 程式碼倉庫 TruthLens 上架後改為 private，raw 檔與 Releases 都會無法匿名讀取。
    expect(ModelCatalogService.remoteUrl, contains('/TruthLens-models/'));
    expect(ModelCatalogService.remoteUrl, isNot(contains('/OmniTrace/')));
  });
}

/// 取出下載網址所屬的 repo 識別（HuggingFace repo 或 GitHub owner/repo）
String _repositoryOf(String url) {
  final uri = Uri.parse(url);
  final segments = uri.pathSegments;
  if (segments.length < 2) return uri.host;
  return '${uri.host}/${segments[0]}/${segments[1]}';
}
