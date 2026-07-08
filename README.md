# 🎸 yopu-guitar-tab

> 一键将吉他谱图片转换为 [有谱么 (yopu.co)](https://yopu.co) 标记语言，支持所有主流 AI 平台。
> - [有谱么标记语法文档](https://yopu.co/help#tab)
> - [节奏型语法文档](https://yopu.co/help#rhythm)

[![Platform](https://img.shields.io/badge/Platform-yopu.co-orange)](https://yopu.co)
[![Works With](https://img.shields.io/badge/Works%20With-ChatGPT%20%7C%20Claude%20%7C%20Gemini%20%7C%20Kimi%20%7C%20Copilot-blueviolet)](prompts/platform-guides.md)
[![Language](https://img.shields.io/badge/Language-中文-red)](README.md)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## ✨ 功能

上传吉他谱图片，AI 自动识别并输出能直接粘贴进有谱么编辑器的标记语言文本。

| 功能 | 说明 |
|------|------|
| 🎵 六线谱 Tab 转换 | 品位数字、空弦、制音扫弦、滑音、打弦等 |
| 🥁 节奏型标记转换 | 下刷 / 上刷 / 切音 / 制音 / 琶音等符号 |
| 🎼 和弦行生成 | `@` 和弦标注行，与谱面列对齐 |
| ⏱️ 时值行生成 | `%` 时值行，区分八分 / 十六分音符 |
| 🔗 特殊技巧 | hammer-on、pull-off、滑音、延音等 |

---

## 🚀 一键安装

### 本地 CLI / IDE 工具

一条命令安装到所有已检测到的 AI 工具（Claude Code、Codex CLI、Cursor、Windsurf、GitHub Copilot 等）：

```bash
curl -fsSL https://raw.githubusercontent.com/touero/yopu-guitar-tab/main/install.sh | bash
```

或克隆仓库后运行：

```bash
git clone https://github.com/touero/yopu-guitar-tab.git
cd yopu-guitar-tab
./install.sh
```

### Web AI 平台

打开 [SKILL.md](SKILL.md) → 全选复制 → 粘贴到各平台的 Instructions 中。

各平台入口：

| 平台 | 操作 | 步骤 |
|------|------|------|
| **ChatGPT** | [创建 GPT](https://chat.openai.com) | Configure → Instructions → 粘贴 SKILL.md 全文 |
| **Claude.ai** | [创建 Project](https://claude.ai) | Project Instructions → 粘贴 SKILL.md 全文 |
| **Gemini** | [创建 Gem](https://gemini.google.com) | Instructions → 粘贴 SKILL.md 全文 |
| **Kimi** | [打开对话](https://kimi.moonshot.cn) | 对话开头粘贴 SKILL.md 全文 + 上传图片 |
| **DeepSeek** | [打开对话](https://chat.deepseek.com) | 对话开头粘贴 SKILL.md 全文 + 上传图片 |
| **通义千问** | [打开对话](https://tongyi.aliyun.com) | 对话开头粘贴 SKILL.md 全文 + 上传图片 |
| **豆包** | [打开对话](https://www.doubao.com) | 对话开头粘贴 SKILL.md 全文 + 上传图片 |
| **元宝** | [打开对话](https://yuanbao.tencent.com) | 对话开头粘贴 SKILL.md 全文 + 上传图片 |
| **任意平台** | — | 对话开头粘贴 SKILL.md 全文即可使用 |

> 💡 **书签小工具**：运行 `./install.sh` 获取一个书签链接，拖到浏览器书签栏后一键复制 System Prompt。

---

### API 调用（开发者）

```python
# OpenAI / Anthropic — 将 SKILL.md 作为 system prompt
with open("SKILL.md", "r", encoding="utf-8") as f:
    system_prompt = f.read()

# OpenAI
client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": system_prompt},
        {"role": "user", "content": [{"type": "image_url", "image_url": {"url": f"data:image/png;base64,{image_data}"}}, {"type": "text", "text": "请转换为有谱么格式"}]}
    ]
)

# Anthropic
client.messages.create(
    model="claude-sonnet-4-5",
    max_tokens=4096,
    system=system_prompt,
    messages=[{"role": "user", "content": [{"type": "image", "source": {"type": "base64", "media_type": "image/png", "data": image_data}}, {"type": "text", "text": "请转换为有谱么格式"}]}]
)
```

更多平台 API 示例见 [prompts/platform-guides.md](prompts/platform-guides.md)。

---

## 📖 使用方法

安装后只需两步：

1. **上传** 吉他谱截图/图片到 AI
2. **发送** 「请转换为有谱么格式」

AI 会输出可直接粘贴进 [yopu.co](https://yopu.co) 编辑器的文本。

### 输出示例

**节奏型：**
```
d (d u) (o u) (d u)
```

**六线谱 Tab：**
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

---

## 📁 项目结构

```
yopu-guitar-tab/
├── SKILL.md                       # ⭐ 核心文件：AI Skill（所有平台通用）
├── install.sh                     # 一键安装脚本
├── prompts/
│   ├── system-prompt.md           # System Prompt（与 SKILL.md 同内容，纯文本版）
│   └── platform-guides.md         # 各平台详细配置 + API 代码示例
├── references/
│   └── syntax.md                  # 有谱么完整标记语法速查
├── examples/
│   ├── rhythm-basic.md            # 节奏型转换示例
│   ├── tab-simple.md              # 简单 Tab 示例
│   └── tab-full.md                # 完整弹唱谱示例
├── README.md
└── LICENSE
```

---

## 🔧 已支持的平台

| 类型 | 平台 | 安装方式 |
|------|------|----------|
| CLI Agent | Claude Code | `./install.sh` 自动安装 |
| CLI Agent | Codex CLI (OpenAI) | `./install.sh` 自动安装 |
| IDE | Cursor | `./install.sh` 自动安装 |
| IDE | Windsurf | `./install.sh` 自动安装 |
| IDE | GitHub Copilot | `./install.sh` 自动安装 |
| IDE | Continue.dev | 手动配置 |
| CLI Agent | Aider | 手动配置 |
| Web | ChatGPT | 粘贴 SKILL.md 到 GPT Instructions |
| Web | Claude.ai | 粘贴 SKILL.md 到 Project Instructions |
| Web | Gemini | 粘贴 SKILL.md 到 Gem Instructions |
| Web | Kimi / DeepSeek / 通义千问 / 豆包 | 对话开头粘贴 |
| API | OpenAI / Anthropic / Google | `system` 字段传入 |

---

## 🐛 已知限制

- 图片分辨率过低时品位数字可能识别偏差，建议上传清晰截图
- 复杂多声部指弹谱建议人工核对
- 暂不支持五线谱转换

如果输出有误，直接告诉 AI 哪里不对即可修正。

---

## 🤝 贡献

欢迎提交 Issue 或 PR：转换错误、语法补充、新示例、新平台适配。

---

## 📄 License

[MIT](./LICENSE)
