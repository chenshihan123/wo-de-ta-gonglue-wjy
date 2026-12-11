#!/usr/bin/env python3
# 《我的他 · 攻略 wjy》—— 增量补丁应用（v1 单行协议 / v2 base64 多行协议）
# 用法：python3 apply_patch.py [patch文件]   （默认 patch.txt）
import sys, base64
try:
    path = sys.argv[1] if len(sys.argv) > 1 else 'patch.txt'
    html = open('index.html', encoding='utf-8', newline='').read()
    lines = open(path, encoding='utf-8').read().split('\n')
    ver = lines[0]
    applied = 0; i = 1
    while i < len(lines):
        old = new = None
        if ver == 'wjy-patch-v1' and lines[i] == '<<<OLD':
            old, new = lines[i + 1], lines[i + 3]
        elif ver == 'wjy-patch-v2' and lines[i] == '<<<OLD_B64':
            old = base64.b64decode(lines[i + 1]).decode('utf-8')
            new = base64.b64decode(lines[i + 3]).decode('utf-8')
        if old is None:
            i += 1; continue
        if old in html and html.count(old) == 1:
            html = html.replace(old, new); applied += 1
        else:
            print('· 跳过补丁（锚点缺失或已应用）:', old[:40].replace('\n', ' '))
        i += 4
    open('index.html', 'w', encoding='utf-8', newline='').write(html)
    print('✅ %s 应用 %d 条' % (path, applied))
except Exception as e:
    print('⚠️ 补丁应用失败:', e, '（不影响已拼接版本运行）')
