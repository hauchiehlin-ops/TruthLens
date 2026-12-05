#!/bin/zsh
cd /Users/barretlin/TruthLens-main/training
while kill -0 10859 2>/dev/null; do sleep 20; done
.venv/bin/python -u train_zh_detector.py --data-dir data/zh_commercial4 --out-dir artifacts/zh_detector_commercial4 --max-train 40000 --max-eval 4000 > artifacts/zh_detector_commercial4.log 2>&1
echo "transformer exit"; grep -o '"eval_[a-z]*": [0-9.]*' artifacts/zh_detector_commercial4.log | tail -5
O=artifacts/zh_detector_commercial4_onnx
.venv/bin/python export_hf_sequence_classifier.py artifacts/zh_detector_commercial4 $O/zh_detector_int8.onnx 2>&1 | tail -1
rm -f /Users/barretlin/TruthLens-main/training/artifacts/zh_detector_commercial4_onnx/*_fp32.onnx
for c in drx_test:data/commercial/detectrl_x/zh/test_with_label.json nlpcc_test:data/nlpcc2025/test_with_label.json hc3_test:data/hc3_zh/zh/test_with_label.json; do
  id=${c%%:*}; f=${c#*:}
  .venv/bin/python evaluate_external_zh_transformer.py --model $O/zh_detector_int8.onnx --tokenizer $O/tokenizer.json --calibration-corpus data/zh_commercial4/dev.json --target-fpr 0.005 --corpus $f --corpus-id $id --json-out validation/zh_detector_commercial4_$id.json > /dev/null 2>&1
  python3 -I -c "import json;d=json.load(open('validation/zh_detector_commercial4_$id.json'));print('$id',{k:d[k] for k in ('operating_point','human_documents','fpr','fpr_upper_95','recall')})"
done
