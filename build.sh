#!/usr/bin/env bash
# 《我的他 · 攻略 wjy》—— 拼接完整游戏文件
# 用法：bash build.sh  →  生成 index.html
set -e
cd "$(dirname "$0")"
cat parts/game.part*.txt > index.html
echo "✅ 已生成 index.html ($(wc -c < index.html) 字节)"
echo "预期 SHA256: d18885b0a9d98dc06d7fdc2be3aec1bb51d51e9a41cefc4440a05714fc75b5ba"
if command -v sha256sum >/dev/null; then
  ACT=$(sha256sum index.html | cut -d' ' -f1)
  echo "实际 SHA256: $ACT"
  if [ "$ACT" = "d18885b0a9d98dc06d7fdc2be3aec1bb51d51e9a41cefc4440a05714fc75b5ba" ]; then
    echo "🎉 校验通过！双击 index.html 即可开始游玩"
  else
    echo "❌ 校验不符：请确认 parts/ 下 18 个文件完整且为最新版本"
    exit 1
  fi
fi
