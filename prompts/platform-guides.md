# 各平台安装指南

核心文件 `SKILL.md` 为纯文本 System Prompt，适用于所有支持自定义 Instructions 的 AI 平台。

---

## 🤖 AI Agent（本地 CLI 工具）

### 一键安装

运行安装脚本，自动检测并为所有已安装的 AI 工具配置好 Skill：

```bash
curl -fsSL https://raw.githubusercontent.com/touero/yopu-guitar-tab/main/install.sh | bash
```

脚本支持的本地工具：
- **Claude Code** → `~/.claude/skills/yopu-guitar-tab.md`
- **Codex CLI** → `~/.codex/skills/yopu-guitar-tab.md`
- **Cursor** → `.cursor/rules/yopu-guitar-tab.md`
- **Windsurf** → `.windsurfrules`
- **GitHub Copilot** → `.github/copilot-instructions.md`
- **Continue.dev** → 提示配置方法
- **Aider** → 提示配置方法

---

## 🌐 Web AI 对话平台

### 通用方法

1. 打开 [SKILL.md](../SKILL.md)
2. 全文复制
3. 粘贴到 AI 平台的 Instructions / System Prompt 中

---

### ChatGPT

**方法一：创建 GPT（推荐）**
1. [chat.openai.com](https://chat.openai.com) → Explore GPTs → Create
2. 切换到 **Configure** 标签
3. **Instructions** → 粘贴 SKILL.md 全文
4. **Name** → 填「有谱么吉他谱转换」
5. **Save** → 之后上传图片即可

**方法二：对话开头粘贴**
```
请按以下指令工作：

[粘贴 SKILL.md 全文]

请将这张吉他谱图片转换为有谱么格式。
```

---

### Claude.ai

**方法一：Project Instructions（推荐）**
1. [claude.ai](https://claude.ai) → Create Project
2. **Project Instructions** → 粘贴 SKILL.md 全文
3. 该 Project 下所有对话自动生效

**方法二：对话开头粘贴**
与 ChatGPT 方法二相同。

---

### Gemini

**Gemini Gems（推荐）**
1. [gemini.google.com](https://gemini.google.com) → Gems → Create a gem
2. **Instructions** → 粘贴 SKILL.md 全文
3. 保存后通过该 Gem 上传图片

---

### Kimi (Moonshot)

1. [kimi.moonshot.cn](https://kimi.moonshot.cn)
2. 对话开头粘贴 SKILL.md 全文
3. 上传图片发送

---

### DeepSeek

1. [chat.deepseek.com](https://chat.deepseek.com)
2. 对话开头粘贴 SKILL.md 全文
3. 上传图片发送

---

### 通义千问

1. [tongyi.aliyun.com](https://tongyi.aliyun.com)
2. 对话开头粘贴 SKILL.md 全文
3. 上传图片发送

---

### 豆包

1. [www.doubao.com](https://www.doubao.com)
2. 对话开头粘贴 SKILL.md 全文
3. 上传图片发送

---

### 元宝

1. [yuanbao.tencent.com](https://yuanbao.tencent.com)
2. 对话开头粘贴 SKILL.md 全文
3. 上传图片发送

---

## 💻 IDE 集成

### Cursor

运行 `./install.sh` 自动安装，或手动：

```bash
cp SKILL.md .cursor/rules/yopu-guitar-tab.md
```

### Windsurf

运行 `./install.sh` 自动安装，或手动：

```bash
cat SKILL.md >> .windsurfrules
```

### GitHub Copilot

运行 `./install.sh` 自动安装，或手动：

```bash
cp SKILL.md .github/copilot-instructions.md
```

### Continue.dev

在 `~/.continue/config.json` 的 `systemMessage` 字段中添加 SKILL.md 内容。

### Aider

在 `~/.aider.conf.yml` 中添加：
```yaml
editor:
  system-prompt-file: /path/to/SKILL.md
```

---

## 🔌 API 调用（开发者）

### OpenAI Python SDK

```python
import openai
import base64

with open("SKILL.md", "r", encoding="utf-8") as f:
    system_prompt = f.read()

with open("guitar_tab.png", "rb") as f:
    image_data = base64.b64encode(f.read()).decode()

client = openai.OpenAI()
response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": system_prompt},
        {
            "role": "user",
            "content": [
                {"type": "image_url", "image_url": {"url": f"data:image/png;base64,{image_data}"}},
                {"type": "text", "text": "请将这张吉他谱转换为有谱么格式"}
            ]
        }
    ]
)
print(response.choices[0].message.content)
```

### Anthropic Python SDK

```python
import anthropic
import base64

with open("SKILL.md", "r", encoding="utf-8") as f:
    system_prompt = f.read()

with open("guitar_tab.png", "rb") as f:
    image_data = base64.b64encode(f.read()).decode()

client = anthropic.Anthropic()
message = client.messages.create(
    model="claude-sonnet-4-5",
    max_tokens=4096,
    system=system_prompt,
    messages=[
        {
            "role": "user",
            "content": [
                {"type": "image", "source": {"type": "base64", "media_type": "image/png", "data": image_data}},
                {"type": "text", "text": "请将这张吉他谱转换为有谱么格式"}
            ]
        }
    ]
)
print(message.content[0].text)
```

### Google Gemini API

```python
import google.generativeai as genai

with open("SKILL.md", "r", encoding="utf-8") as f:
    system_prompt = f.read()

model = genai.GenerativeModel(
    model_name="gemini-2.5-flash",
    system_instruction=system_prompt
)

import PIL.Image
image = PIL.Image.open("guitar_tab.png")

response = model.generate_content(["请将这张吉他谱转换为有谱么格式", image])
print(response.text)
```

---

## 💡 使用建议

- **图片质量**：尽量使用高分辨率截图，模糊图片会导致识别偏差
- **分段上传**：长谱建议按小节分段截图，每次 4-8 小节
- **校对输出**：转换后粘贴到 [yopu.co](https://yopu.co) 编辑器中预览
- **反馈修正**：有错直接告诉 AI 哪里不对，AI 会根据反馈修正
