# 🎸 yopu-guitar-tab

> 将吉他谱图片自动转换为 [有谱么](https://yopu.co) 标记语言的 AI Prompt 工具集, 快速创建保存你的吉他谱
> - [有谱么标记语法文档](https://yopu.co/help#tab)
> - [节奏型语法文档](https://yopu.co/help#rhythm)

[![Platform](https://img.shields.io/badge/Platform-yopu.co-orange)](https://yopu.co)
[![Works With](https://img.shields.io/badge/Works%20With-ChatGPT%20%7C%20Claude%20%7C%20Gemini%20%7C%20Kimi-blueviolet)](prompts/platform-guides.md)
[![Language](https://img.shields.io/badge/Language-中文-red)](README.md)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## ✨ 功能介绍

上传吉他谱图片，AI 自动输出能直接粘贴进有谱么编辑器的标记语言文本。

| 功能 | 说明 |
|------|------|
| 🎵 **六线谱 Tab 转换** | 识别品位数字、空弦、制音扫弦、滑音、打弦 |
| 🥁 **节奏型标记转换** | 识别下刷 / 上刷 / 切音 / 制音 / 琶音等符号 |
| 🎼 **和弦行自动生成** | 输出 `@` 和弦标注行，与谱面列对齐 |
| ⏱️ **时值行自动生成** | 输出 `%` 时值行，区分八分 / 十六分音符 |
| 🔗 **特殊技巧识别** | hammer-on、pull-off、滑音、延音等 |

**支持的 AI 平台：** ChatGPT · Claude · Gemini · Kimi · 任何支持 System Prompt 的 AI

---

## 📦 快速开始

### 三步完成设置

**第一步：** 复制 [`prompts/system-prompt.md`](prompts/system-prompt.md) 的全部内容

**第二步：** 粘贴到你使用的 AI 平台的 System Prompt / Instructions 中

**第三步：** 上传吉他谱图片，发送"请转换为有谱么格式"

各平台的详细设置方式见 → [平台使用指南](prompts/platform-guides.md)

---

## 🚀 各平台快速入口

| 平台 | 设置方式 | 推荐度 |
|------|----------|--------|
| **ChatGPT** | 创建 GPT → Instructions 粘贴 | ⭐⭐⭐ 一次设置永久可用 |
| **Claude** | Project Instructions 粘贴 | ⭐⭐⭐ 一次设置永久可用 |
| **Claude** | 安装 `.skill` 文件 | ⭐⭐⭐ 自动触发最方便 |
| **Gemini** | 创建 Gem → Instructions 粘贴 | ⭐⭐⭐ 一次设置永久可用 |
| **任意平台** | 对话开头手动粘贴 | ⭐⭐ 临时使用 |
| **API 调用** | `system` 字段传入 | ⭐⭐⭐ 开发者集成 |

详细步骤见 [prompts/platform-guides.md](prompts/platform-guides.md)

---

## 📁 项目结构

```
yopu-guitar-tab/
│
├── prompts/
│   ├── system-prompt.md        # ⭐ 核心文件：AI System Prompt（所有平台通用）
│   └── platform-guides.md      # 各平台详细安装使用说明（含 API 代码示例）
│
├── references/
│   └── syntax.md               # 有谱么完整标记语法速查表
│
├── examples/
│   ├── rhythm-basic.md         # 节奏型转换示例（5种常见节奏型）
│   ├── tab-simple.md           # 简单 Tab 示例（单弦旋律、滑音、制音）
│   └── tab-full.md             # 完整弹唱谱示例（含 @ 和弦、% 时值、分段解读）
│
├── README.md                   # 本文件
└── LICENSE                     # MIT License
```

### 核心文件说明

| 文件 | 用途 | 使用者 |
|------|------|--------|
| `prompts/system-prompt.md` | AI 转换指令，粘贴为 System Prompt | 所有用户 |
| `prompts/platform-guides.md` | 各平台配置方法 + API 代码 | 新用户 / 开发者 |
| `references/syntax.md` | 有谱么语法完整参考 | 想深入了解语法的用户 |
| `examples/` | 典型转换输入输出案例 | 验证效果 / 参考格式 |

---

## 🎯 输出格式预览

**节奏型输出示例：**
```
d (d u) (o u) (d u)
```

**六线谱 Tab 输出示例：**
```
@ C                                    Fsus2
|-----------3--3--3--xd-xu-xd-xu-1-|-xd-xu-0~1----------|
|x----------xd-xu-xd-xd-xu-xd-xu-x-|-xd-xu-x------------|
|-----------------------------------|---------0--2--------|
|-----------------------------------|--------------------|
|x----------------------------------|-x------------------|
|-----------------------------------|--------------------|
% - == == - - - == == == == -         == == - - == ==
```

输出可直接复制粘贴进 [yopu.co](https://yopu.co) 编辑器渲染。

---

## 🐛 已知限制

- 图片分辨率过低时品位数字可能识别偏差，建议上传清晰截图
- 复杂多声部指弹谱建议人工核对
- 暂不支持五线谱转换

如果输出有误，直接告诉 AI 哪里不对，AI 会根据反馈修正。

---

## 🤝 参与贡献

欢迎提交 Issue 或 PR：

- 🐛 转换错误 → [提交 Bug](https://github.com/touero/yopu-guitar-tab/issues/new)
- 💡 语法补充 → PR 到 `references/syntax.md`
- 📖 新增示例 → PR 到 `examples/` 目录
- 🌐 新平台适配 → PR 到 `prompts/platform-guides.md`

---

## 📄 License

[MIT](./LICENSE)

---
