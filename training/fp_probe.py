import json, sys, numpy as np, onnxruntime as ort
from tokenizers import Tokenizer
model, tokp, corpus, thr = sys.argv[1], sys.argv[2], sys.argv[3], float(sys.argv[4])
tok = Tokenizer.from_file(tokp); tok.enable_truncation(max_length=192); tok.enable_padding()
s = ort.InferenceSession(model, providers=['CPUExecutionProvider'])
rows = [r for r in json.load(open(corpus)) if r['label'] == 0]
out = []
for i in range(0, len(rows), 32):
    b = rows[i:i+32]; enc = tok.encode_batch([r['text'] for r in b])
    feed = {'input_ids': np.array([e.ids for e in enc], dtype=np.int64), 'attention_mask': np.array([e.attention_mask for e in enc], dtype=np.int64)}
    lg = s.run(None, feed)[0]; p = np.exp(lg - lg.max(1, keepdims=True)); p = p[:, 1] / p.sum(1)
    out += [(float(x), r['text']) for x, r in zip(p, b)]
fp = sorted([o for o in out if o[0] >= thr], reverse=True)
print(len(fp), 'of', len(out))
import random; random.seed(0)
for sc, t in random.sample(fp, min(12, len(fp))): print(round(sc, 3), '|', t[:160].replace('\n', ' ')); print()
