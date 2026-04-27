# 各平台使用指南

本 Prompt 为纯文本，适用于所有支持自定义 System Prompt 的 AI 平台。

---

## ChatGPT

### 方法一：创建 GPT（推荐，一次设置永久可用）

1. 打开 [chat.openai.com](https://chat.openai.com)
2. 左侧点击 **Explore GPTs** → **Create**
3. 切换到 **Configure** 标签页
4. 在 **Instructions** 框中粘贴 `prompts/system-prompt.md` 的全部内容
5. 点击 **Save** → **Confirm**
6. 之后直接打开这个 GPT 上传图片即可

### 方法二：每次对话手动粘贴

在对话开头发送：
```
请按以下指令工作：

[粘贴 system-prompt.md 全部内容]
```
然后上传图片。

---

## Claude (claude.ai)

### 方法一：安装 `.skill` 文件（推荐）

从 [Releases](../../releases) 下载 `yopu-guitar-tab.skill`，在 **Settings → Skills** 中安装。安装后自动触发，无需手动粘贴。

### 方法二：Project Instructions

1. 创建一个新的 **Project**
2. 在 **Project Instructions** 中粘贴 `prompts/system-prompt.md` 全部内容
3. 在该 Project 下的所有对话都会自动应用

### 方法三：每次对话手动粘贴

与 ChatGPT 方法二相同，对话开头粘贴 system prompt 内容。

---

## Gemini (Google)

### Gemini Advanced / Gems

1. 打开 [gemini.google.com](https://gemini.google.com)
2. 点击 **Gems** → **Create a gem**
3. 在 **Instructions** 中粘贴 `prompts/system-prompt.md` 全部内容
4. 保存后通过该 Gem 上传图片

### 普通对话

对话开头粘贴 system prompt，然后上传图片。

---

## Kimi (Moonshot)

1. 打开 [kimi.moonshot.cn](https://kimi.moonshot.cn)
2. 对话开头粘贴 system prompt 全部内容
3. 上传图片并发送

---

## API 调用（开发者）

适用于 OpenAI API、Anthropic API、Google Gemini API 等：

```python
# OpenAI Python SDK 示例
import openai
import base64

with open("system-prompt.md", "r", encoding="utf-8") as f:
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
                {
                    "type": "image_url",
                    "image_url": {
                        "url": f"data:image/png;base64,{image_data}"
                    }
                },
                {"type": "text", "text": "请将这张吉他谱转换为有谱么格式"}
            ]
        }
    ]
)
print(response.choices[0].message.content)
```

```python
# Anthropic Python SDK 示例
import anthropic
import base64

with open("system-prompt.md", "r", encoding="utf-8") as f:
    system_prompt = f.read()

with open("guitar_tab.png", "rb") as f:
    image_data = base64.b64encode(f.read()).decode()

client = anthropic.Anthropic()
message = client.messages.create(
    model="claude-opus-4-5",
    max_tokens=4096,
    system=system_prompt,
    messages=[
        {
            "role": "user",
            "content": [
                {
                    "type": "image",
                    "source": {
                        "type": "base64",
                        "media_type": "image/png",
                        "data": image_data
                    }
                },
                {"type": "text", "text": "请将这张吉他谱转换为有谱么格式"}
            ]
        }
    ]
)
print(message.content[0].text)
```

---

## 使用建议

- **图片质量**：尽量上传清晰的高分辨率截图，模糊图片会导致识别偏差
- **分段上传**：较长的谱子建议按小节分段截图上传，每次 4-8 小节
- **校对输出**：AI 转换后建议粘贴到有谱么编辑器预览，对比原图检查
- **反馈修正**：如有错误直接告诉 AI 哪里不对，AI 会根据反馈修正
