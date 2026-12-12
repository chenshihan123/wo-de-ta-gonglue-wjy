#!/usr/bin/env bash
# 《我的他 · 攻略 wjy》—— 一键构建完整游戏（拼接 + 补丁链）
# 用法：bash build.sh   →  生成 index.html（V11.27）
set -e
cd "$(dirname "$0")"
cat parts/game.part*.txt > index.html
echo "✅ 已拼接基线 ($(wc -c < index.html) 字节)"
for p in patch.txt patch2.txt patch3.txt patch4.txt patch5.txt patch6.txt; do
  if [ -f "$p" ]; then python3 apply_patch.py "$p" || true; fi
done
echo "预期 SHA256 (V11.27): 4b569ae35c286c971f0f25e75f23373ef401e45d99298d777786e38d2f12f60c"
if command -v sha256sum >/dev/null; then echo "实际 SHA256: $(sha256sum index.html | cut -d' ' -f1)"; fi
