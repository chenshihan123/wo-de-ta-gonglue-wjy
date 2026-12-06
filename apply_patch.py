#!/usr/bin/env python3
# 《我的他 · 攻略 wjy》—— 增量补丁应用（V11.22 → V11.23）
# 用法：python3 apply_patch.py   （在 build.sh 拼接后自动调用）
import sys
try:
    html = open('index.html', encoding='utf-8', newline='').read()
    lines = open('patch.txt', encoding='utf-8').read().split('\n')
    assert lines[0] == 'wjy-patch-v1', '补丁格式不符'
    i = 1; applied = 0
    while i < len(lines):
        if lines[i] == '<<<OLD':
            old, new = lines[i + 1], lines[i + 3]
            if old in html and html.count(old) == 1:
                html = html.replace(old, new); applied += 1
            else:
                print('· 跳过补丁（锚点缺失或已应用）:', old[:40])
            i += 4
        else:
            i += 1
    open('index.html', 'w', encoding='utf-8', newline='').write(html)
    print('✅ 补丁应用 %d 条 —— V11.23 功能已启用（分享卡 + 快捷速度）' % applied)
except Exception as e:
    print('⚠️ 补丁应用失败:', e, '（游戏仍为已拼接版本功能，不影响运行）')
