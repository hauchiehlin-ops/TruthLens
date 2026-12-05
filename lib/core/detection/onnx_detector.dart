import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';

import 'adaptive_sentence_batcher.dart';
import 'text_tokenizer.dart';

/// 以 ONNX Runtime 執行 Transformer 分類器的端上推論。
/// 底層為各平台原生 ONNX Runtime（flutter_onnxruntime，ORT 1.28），支援 iOS/iPadOS/macOS/Android/Windows。
///
/// 流程：文字 → tokenizer 編碼（WordPiece / BPE）→ ONNX 推論 → softmax → AI 機率。
class OnnxDetector {
  final OrtSession _session;
  final TextTokenizer _tokenizer;
  final int maxLen;
  final int aiLabelIndex; // 輸出中對應「AI」的類別索引（依模型 id2label）
  // Keep the same one-sentence semantics as the web runtime so an identical
  // model stack does not drift across platforms.
  final AdaptiveSentenceBatcher _batcher = AdaptiveSentenceBatcher(
    initialBatchSize: kDeterministicOnnxSentenceBatchSize,
  );

  OnnxDetector._(
    this._session,
    this._tokenizer,
    this.maxLen,
    this.aiLabelIndex,
  );

  static final OnnxRuntime _ort = OnnxRuntime();

  /// 載入模型與對應 tokenizer。
  /// [tokenizerType]：bert-wordpiece / roberta-bpe。tokenizerJson 為 HuggingFace tokenizer.json。
  /// [aiLabelIndex]：輸出兩類中哪一個代表 AI（distilbert=1、roberta-openai-detector=0）。
  static Future<OnnxDetector> load({
    required String modelPath,
    required String tokenizerJsonPath,
    String tokenizerType = 'bert-wordpiece',
    int aiLabelIndex = 1,
    int maxLen = 192,
  }) async {
    final modelName = modelPath.split(Platform.pathSeparator).last;
    debugPrint('[OnnxDetector] 載入模型: $modelName');
    final OrtSession session;
    try {
      session = await _ort.createSession(modelPath);
    } catch (e) {
      debugPrint('[OnnxDetector] ❌ 模型載入失敗: $modelName — $e');
      rethrow;
    }

    final String tokenizerJson =
        (tokenizerType == 'none' || tokenizerJsonPath.isEmpty)
        ? '{}'
        : await File(tokenizerJsonPath).readAsString();
    final tokenizer = buildTokenizer(tokenizerType, tokenizerJson);
    return OnnxDetector._(session, tokenizer, maxLen, aiLabelIndex);
  }

  /// 對單句推論，回傳 AI 機率（0..1）。
  Future<double> classify(String text) async {
    return (await _classifyBatch([text])).first;
  }

  /// 推論在外掛的原生背景執行緒執行（iOS/macOS 背景 task queue、Android
  /// 背景執行緒、Windows worker thread），不佔用 UI 執行緒。
  Future<List<double>> _classifyBatch(List<String> texts) async {
    final batch = encodeTextBatch(_tokenizer, texts, maxLen: maxLen);
    final shape = [batch.batchSize, batch.sequenceLength];
    final inputIds = await OrtValue.fromList(
      Int64List.fromList(batch.flatInputIds),
      shape,
    );
    final attentionMask = await OrtValue.fromList(
      Int64List.fromList(batch.flatAttentionMasks),
      shape,
    );
    Map<String, OrtValue>? outputs;
    try {
      outputs = await _session.run({
        'input_ids': inputIds,
        'attention_mask': attentionMask,
      });
      // 輸出名稱因模型而異（logits / output）：取第一個輸出。形狀 [batch, 2]。
      final first = outputs.containsKey('logits')
          ? outputs['logits']!
          : outputs.values.first;
      final flat = await first.asFlattenedList();
      if (flat.length != batch.batchSize * 2) {
        throw StateError(
          'Expected ${batch.batchSize}x2 logits, received ${flat.length}.',
        );
      }
      return [
        for (var i = 0; i < batch.batchSize; i++)
          _softmax([
            (flat[i * 2] as num).toDouble(),
            (flat[i * 2 + 1] as num).toDouble(),
          ])[aiLabelIndex],
      ];
    } finally {
      for (final output in outputs?.values ?? const <OrtValue>[]) {
        await output.dispose();
      }
      await inputIds.dispose();
      await attentionMask.dispose();
    }
  }

  /// 逐句推論，回傳每句 AI 機率；重複內容由記憶體快取直接回傳。
  Future<List<double>> classifySentences(
    List<String> sentences, {
    void Function(double progress)? onProgress,
  }) async {
    return _batcher.classify(sentences, _classifyBatch, onProgress: onProgress);
  }

  static List<double> _softmax(List<double> x) {
    final maxX = x.reduce(math.max);
    final exps = x.map((v) => math.exp(v - maxX)).toList();
    final sum = exps.reduce((a, b) => a + b);
    return exps.map((e) => e / sum).toList();
  }

  void dispose() => _session.close();
}
