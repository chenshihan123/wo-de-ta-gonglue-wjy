#!/usr/bin/env bash
# 《我的他 · 攻略 wjy》—— 一键构建完整游戏（拼接 + 补丁链）
# 用法：bash build.sh   →  生成 index.html（V11.30）
set -e
cd "$(dirname "$0")"
cat parts/game.part*.txt > index.html
echo "✅ 已拼接基线 ($(wc -c < index.html) 字节)"
for p in patch.txt patch2.txt patch3.txt patch4.txt patch5.txt patch6.txt patch7.txt patch8.txt patch9.txt patch10.txt; do
  if [ -f "$p" ]; then python3 apply_patch.py "$p" || true; fi
done
echo "预期 SHA256 (V11.30): 02d12c83ca7cf56c78d7626e205a6db40cef7b75d852ac31b0e085a08bd83b62"
if command -v sha256sum >/dev/null; then echo "实际 SHA256: $(sha256sum index.html | cut -d' ' -f1)"; fi
