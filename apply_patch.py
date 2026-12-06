#!/usr/bin/env python3
# 《我的他 · 攻略 wjy》—— 增量补丁应用（自动发现 patch*.txt，按文件名顺序依次应用）
# 用法：python3 apply_patch.py   （在 build.sh 拼接后自动调用）
import glob
try:
    html = open('index.html', encoding='utf-8', newline='').read()
    files = sorted(glob.glob('patch*.txt'))
    if not files:
        print('· 未找到补丁文件（patch*.txt），跳过')
        raise SystemExit
    total = 0
    for pf in files:
        lines = open(pf, encoding='utf-8').read().split('\n')
        if not lines or lines[0] != 'wjy-patch-v1':
            print('· 跳过格式不符:', pf)
            continue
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
        total += applied
        print('· ' + pf + '：应用 ' + str(applied) + ' 条')
    open('index.html', 'w', encoding='utf-8', newline='').write(html)
    print('✅ 补丁共应用 ' + str(total) + ' 条 —— 最新版本功能已启用')
except Exception as e:
    print('⚠️ 补丁应用失败:', e, '（游戏仍为已拼接版本功能，不影响运行）')
