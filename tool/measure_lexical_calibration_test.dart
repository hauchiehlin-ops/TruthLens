// 以 App 實際的斷詞程式碼量測 MATTR 門檻，供 `LexicalCalibration` 換用
// 可商用語料重新校準（舊值以 HC3 量出，HC3 不可商業發行，見
// docs/training_data_licensing.md）。
//
// 放在 tool/：預設的 `flutter test` 不會執行，只在手上有標註語料時才跑。
//
//   flutter test tool/measure_lexical_calibration_test.dart \
//     --dart-define=CORPUS=/abs/path/lexical_calibration.jsonl \
//     --dart-define=REPORT=/abs/path/lexical_calibration_report.json
//
// 語料為 JSONL：{"text", "label"（1 = AI）, "lang"（zh／en）}，每份 ≥ 300 字元
// （與舊校準相同）。切點取偽陽性 10% 預算下的最高 MATTR：低於切點才算 AI 證據。
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnitrace/core/utils/text_stats.dart';

const _corpusPath = String.fromEnvironment('CORPUS');
const _reportPath = String.fromEnvironment('REPORT');
const _fprBudget = 0.10;

double _median(List<double> v) {
  final s = [...v]..sort();
  return s.isEmpty ? double.nan : s[s.length ~/ 2];
}

/// AI 的 MATTR 低於真人的機率（低 = 偏 AI）。
double _auc(List<double> human, List<double> ai) {
  var wins = 0.0;
  for (final a in ai) {
    for (final h in human) {
      if (a < h) {
        wins += 1;
      } else if (a == h) {
        wins += 0.5;
      }
    }
  }
  return wins / (ai.length * human.length);
}

void main() {
  test('量測 MATTR 門檻', () {
    if (_corpusPath.isEmpty) {
      markTestSkipped('未提供 --dart-define=CORPUS');
      return;
    }
    final cells = <String, Map<int, List<double>>>{};
    for (final line in File(_corpusPath).readAsLinesSync()) {
      if (line.trim().isEmpty) continue;
      final row = jsonDecode(line) as Map<String, dynamic>;
      final text = row['text'] as String;
      if (text.length < 300) continue;
      final lang = row['lang'] as String;
      final label = (row['label'] as num).toInt();
      final value = PreprocessedText.from(text).movingAverageTypeTokenRatio;
      cells.putIfAbsent(lang, () => {0: [], 1: []})[label]!.add(value);
    }

    final report = <String, Object>{};
    for (final entry in cells.entries) {
      final human = entry.value[0]!;
      final ai = entry.value[1]!;
      if (human.isEmpty || ai.isEmpty) continue;
      final sortedHuman = [...human]..sort();
      // 偽陽性 ≤ 10%：取真人第 10 百分位，低於此值的真人不超過 10%。
      final cut = sortedHuman[(sortedHuman.length * _fprBudget).floor()];
      final fpr = human.where((v) => v < cut).length / human.length;
      final recall = ai.where((v) => v < cut).length / ai.length;
      report[entry.key] = {
        'human_docs': human.length,
        'ai_docs': ai.length,
        'human_median': _median(human),
        'ai_median': _median(ai),
        'auc': _auc(human, ai),
        'ai_cut': cut,
        'fpr_at_cut': fpr,
        'recall_at_cut': recall,
      };
      // ignore: avoid_print
      print('${entry.key}: ${jsonEncode(report[entry.key])}');
    }
    if (_reportPath.isNotEmpty) {
      File(
        _reportPath,
      ).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(report));
    }
    expect(report, isNotEmpty);
  });
}
