# 我的他 · 攻略 wjy 💗

单文件 HTML 视觉小说 / 恋爱攻略游戏 —— 无需安装、无服务器、无依赖。

> 由于单文件体积较大（约 360KB），游戏本体以 **18 个分块文件**存放在 `parts/` 目录中。
> **一键还原**：下载仓库后运行 `build.sh`（macOS/Linux）或 `build.ps1`（Windows），
> 自动拼接生成 `index.html` 并做 SHA-256 完整性校验。

> 「我的他」是一个关于陪伴、误解、错过与重逢的故事：从初三教室到异地高中，再到七年后的终章。

## 🧪 测试

```bash
node tests/verify_endings.js   # 全结局 BFS 穷举：可达性 / 幽灵 id / 动作映射审计
node tests/verify_choices.js   # 全选项审计：字段完整性 / flag 引用 / 动作触发覆盖
```

## 📦 历史版本归档

V11.12 → V11.22 共 11 个历史版本完整包已归档在 [`releases/`](releases/) 目录（每个为 zip，含 index.html 与修复说明，下载解压即可游玩对应版本）。版本变化见 [CHANGELOG.md](CHANGELOG.md)。

## ✨ 特性

- 📖 **三周目剧情**：攻略篇 → 高中篇（异地的我们）→ 终章篇（余生启程），章节数 10/8/6
- 🎯 **38 个结局**：普通结局 + 隐藏刀锋结局 + 每周目 TRUE 大结局（BFS 穷举验证全部可达）
- 🏆 **32 枚成就**、📷 24 格回忆册、📖 结局图鉴（可回顾）
- 🎨 **立绘系统**：自定义头像上传、情绪反应动效、视频 cut-in、**10 种动作**（点头/雀跃/摇头/低落/害羞/震惊/心动/轻摇/律动/躲闪，剧情自动触发 + 设置页试玩面板 + 结局页动作徽标/重播 + 图鉴动作角标）
- 🧭 **结局收集向导**：图鉴未解锁结局显示模糊提示（只给方向不泄露数值），special 结局标注「错过事件不可达成」
- 📱 **手机自适应**：480px/380px 双断点（卡片内边距、图鉴/回忆册/成就单列、触控目标增大、立绘竖屏收敛、弹窗 88dvh 上限含 vh 回退、safe-area 全适配）
- ⌨️ **全键盘可玩**：空格/回车推进 · 1-9 快捷选项 · L 剧情回顾 · A 自动播放 · R 回溯 · Esc 关弹窗（游戏内标题屏附完整「⌨️ 操作指令」卡）
- 💾 **存档码迁移**：进度+立绘+设置一键打包，换设备无缝续玩
- 🛡️ **五层存档保护**：FNV-1a + SHA-256 双钢印、四快照链、IndexedDB 镜像、代数一致性门禁、篡改自愈
- 📱 响应式 + 深色模式跟随系统 + reduced-motion 降级

## 🚀 构建 & 运行

```bash
# 1. 克隆仓库
git clone https://github.com/chenshihan123/wo-de-ta-gonglue-wjy.git
cd wo-de-ta-gonglue-wjy

# 2. 一键拼接（自动 SHA-256 校验）
bash build.sh          # macOS / Linux
# 或
powershell -ExecutionPolicy Bypass -File build.ps1   # Windows

# 3. 双击 index.html 开始游玩
# 或
python3 -m http.server 8000   # 浏览器打开 http://localhost:8000
```

**完整性校验值**：`SHA256 = d18885b0a9d98dc06d7fdc2be3aec1bb51d51e9a41cefc4440a05714fc75b5ba`

## 🎮 快速上手

1. 输入你的名字，开始一周目攻略篇
2. 每章的选择影响 心动/默契/热血/毒舌/仇恨 五维数值
3. 集齐一周目 17 格结局图鉴 → 解锁 🌟 大结局 → 开启二周目
4. 通关三周目 → 💒 终章 TRUE「一生的答案·余生」

## 📁 仓库结构

```
parts/          游戏分块 ×18（game.part01-18.txt，拼接后为完整 index.html）
build.sh        macOS/Linux 一键拼接脚本（含校验）
build.ps1       Windows 一键拼接脚本（含校验）
SHA256S.txt     分块文件校验清单
CHANGELOG.md    版本历史（V11.5 → V11.22）
LICENSE         MIT
```

## 🛡️ 安全设计（彩蛋级的存档保卫战）

- **S1-S16**：存档钢印 / CSP / 体积门禁 / 名字过滤 / 限速升级 / 快照校验和轮转 / 代数门禁 / 篡改洗白防护
- 所有保护均为本地行为，不收集任何数据、无网络请求（视频资源内嵌 base64）

## 📄 许可

MIT License — 仅供学习与个人娱乐，剧情人物纯属虚构。
