import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';

import 'bpe_tokenizer.dart';

/// 以 distilgpt2（causal LM）計算文本困惑度（統計引擎 B 的真指標）。
/// 困惑度低 = 文本高度可預測 = 偏 AI；高 = 偏人類。
class PerplexityScorer {
  final OrtSession _session;
  final BpeTokenizer _tokenizer;
  final int maxLen;

  PerplexityScorer._(this._session, this._tokenizer, this.maxLen);

  static final OnnxRuntime _ort = OnnxRuntime();

  static Future<PerplexityScorer> load({
    required String modelPath,
    required String tokenizerJsonPath,
    int maxLen = 192,
    // 目前只跑不含 KV cache 的模型；保留參數以相容 catalog 欄位。
    String? runtimeJson,
  }) async {
    final session = await _ort.createSession(modelPath);
    final tokenizer = BpeTokenizer.fromTokenizerJson(
      await File(tokenizerJsonPath).readAsString(),
    );
    return PerplexityScorer._(session, tokenizer, maxLen);
  }

  /// 計算困惑度；文本過短回傳 null。
  Future<double?> perplexity(String text) async {
    final ids = _tokenizer.encodeRaw(text, maxLen: maxLen);
    if (ids.length < 2) return null;

    final shape = [1, ids.length];
    final inputIds = await OrtValue.fromList(Int64List.fromList(ids), shape);
    final mask = await OrtValue.fromList(
      Int64List.fromList(List.filled(ids.length, 1)),
      shape,
    );
    Map<String, OrtValue>? outputs;
    try {
      outputs = await _session.run({
        'input_ids': inputIds,
        'attention_mask': mask,
      });
      // logits 形狀 [1, seq, vocab]，攤平後逐列計算 logsumexp。
      final logitsValue = outputs.containsKey('logits')
          ? outputs['logits']!
          : outputs.values.first;
      final flat = await logitsValue.asFlattenedList();
      final vocab = flat.length ~/ ids.length;
      var nll = 0.0;
      var n = 0;
      for (var i = 0; i < ids.length - 1; i++) {
        final base = i * vocab;
        var maxv = double.negativeInfinity;
        for (var v = 0; v < vocab; v++) {
          final x = (flat[base + v] as num).toDouble();
          if (x > maxv) maxv = x;
        }
        var sum = 0.0;
        for (var v = 0; v < vocab; v++) {
          sum += math.exp((flat[base + v] as num).toDouble() - maxv);
        }
        final logsumexp = maxv + math.log(sum);
        nll += logsumexp - (flat[base + ids[i + 1]] as num).toDouble();
        n++;
      }
      return math.exp(nll / n);
    } finally {
      for (final o in outputs?.values ?? const <OrtValue>[]) {
        await o.dispose();
      }
      await inputIds.dispose();
      await mask.dispose();
    }
  }

  void dispose() => _session.close();
}
