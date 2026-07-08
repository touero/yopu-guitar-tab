#!/usr/bin/env bash
# yopu-guitar-tab Universal Installer
# One-click install for all AI agents and platforms
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/touero/yopu-guitar-tab/main/install.sh | bash
#   ./install.sh

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

SKILL_FILE="SKILL.md"
SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_PATH="${SKILL_DIR}/${SKILL_FILE}"
REPO_URL="https://github.com/touero/yopu-guitar-tab"

banner() {
    echo ""
    echo -e "${BLUE}  🎸 ${BOLD}yopu-guitar-tab${NC} ${BLUE}一键安装器${NC}"
    echo -e "  ${CYAN}吉他谱图片 → 有谱么标记语言${NC}"
    echo ""
}

success() { echo -e "  ${GREEN}✓${NC} $1"; }
warn()    { echo -e "  ${YELLOW}⚠${NC} $1"; }
info()    { echo -e "  ${BLUE}→${NC} $1"; }
fail()    { echo -e "  ${RED}✗${NC} $1"; }

# ── Check prerequisites ──────────────────────────────────────────────
check_skill_file() {
    if [ ! -f "$SKILL_PATH" ]; then
        echo -e "${RED}错误: 找不到 ${SKILL_FILE}，请从仓库根目录运行此脚本${NC}"
        exit 1
    fi
}

# ── Install for Claude Code ──────────────────────────────────────────
install_claude_code() {
    if ! command -v claude &> /dev/null; then
        return 1
    fi

    local dest="$HOME/.claude/skills/yopu-guitar-tab.md"
    mkdir -p "$HOME/.claude/skills"

    if [ -f "$dest" ] && cmp -s "$SKILL_PATH" "$dest"; then
        success "Claude Code: 已是最新版本 (${dest})"
    else
        cp "$SKILL_PATH" "$dest"
        success "Claude Code: 已安装 (${dest})"
    fi
    return 0
}

# ── Install for Codex (OpenAI) ───────────────────────────────────────
install_codex() {
    if ! command -v codex &> /dev/null; then
        return 1
    fi

    local dest="$HOME/.codex/skills/yopu-guitar-tab.md"
    mkdir -p "$HOME/.codex/skills"

    if [ -f "$dest" ] && cmp -s "$SKILL_PATH" "$dest"; then
        success "Codex CLI: 已是最新版本 (${dest})"
    else
        cp "$SKILL_PATH" "$dest"
        success "Codex CLI: 已安装 (${dest})"
    fi
    return 0
}

# ── Install for Cursor ───────────────────────────────────────────────
install_cursor() {
    local dest=".cursor/rules/yopu-guitar-tab.md"
    if [ ! -d "$(pwd)/.git" ]; then
        return 1
    fi

    if [ ! -f "$SKILL_PATH" ]; then
        return 1
    fi

    mkdir -p "$(pwd)/.cursor/rules"

    if [ -f "$(pwd)/$dest" ] && cmp -s "$SKILL_PATH" "$(pwd)/$dest"; then
        success "Cursor: 已是最新版本 (${dest})"
    else
        cp "$SKILL_PATH" "$(pwd)/$dest"
        success "Cursor: 已安装 (${dest})"
    fi
    return 0
}

# ── Install for Windsurf ─────────────────────────────────────────────
install_windsurf() {
    local dest=".windsurfrules"
    if [ ! -d "$(pwd)/.git" ]; then
        return 1
    fi

    {
        echo "# yopu-guitar-tab skill — 吉他谱图片转有谱么标记语言"
        echo ""
        cat "$SKILL_PATH"
    } > "$(pwd)/$dest"
    success "Windsurf: 已安装 (${dest})"
    return 0
}

# ── Install for GitHub Copilot ───────────────────────────────────────
install_copilot() {
    local dest=".github/copilot-instructions.md"
    if [ ! -d "$(pwd)/.git" ]; then
        return 1
    fi

    mkdir -p "$(pwd)/.github"

    if [ -f "$(pwd)/$dest" ] && cmp -s "$SKILL_PATH" "$(pwd)/$dest"; then
        success "GitHub Copilot: 已是最新版本 (${dest})"
    else
        cp "$SKILL_PATH" "$(pwd)/$dest"
        success "GitHub Copilot: 已安装 (${dest})"
    fi
    return 0
}

# ── Install for Continue.dev ─────────────────────────────────────────
install_continue() {
    local config="$HOME/.continue/config.json"
    if [ ! -f "$config" ]; then
        return 1
    fi

    warn "Continue.dev: 检测到配置文件，请手动将 SKILL.md 内容添加到 config.json 的 systemMessage 字段"
    return 0
}

# ── Install for Aider ────────────────────────────────────────────────
install_aider() {
    local config="$HOME/.aider.conf.yml"
    if [ ! -f "$config" ]; then
        return 1
    fi

    if grep -q "yopu-guitar-tab" "$config" 2>/dev/null; then
        success "Aider: 已配置"
    else
        warn "Aider: 检测到配置文件。将以下内容添加到 $config:"
        echo ""
        echo "  editor:"
        echo "    system-prompt-file: ${SKILL_PATH}"
        echo ""
    fi
    return 0
}

# ── Prompt for web platforms ─────────────────────────────────────────
print_web_instructions() {
    echo ""
    echo -e "${BOLD}── Web Chat 平台 —— 复制 System Prompt${NC}"
    echo ""

    local web_platforms=(
        "ChatGPT:https://chat.openai.com → 创建 GPT → Instructions 粘贴"
        "Claude.ai:https://claude.ai → Project Instructions 粘贴"
        "Gemini:https://gemini.google.com → 创建 Gem → Instructions 粘贴"
        "Kimi:https://kimi.moonshot.cn → 对话开头粘贴"
        "DeepSeek:https://chat.deepseek.com → 对话开头粘贴"
        "通义千问:https://tongyi.aliyun.com → 对话开头粘贴"
        "豆包:https://www.doubao.com → 对话开头粘贴"
    )

    for p in "${web_platforms[@]}"; do
        local name="${p%%:*}"
        local rest="${p#*:}"
        echo -e "  ${CYAN}${name}${NC} → ${rest}"
    done

    echo ""
    echo -e "  ${BOLD}System Prompt 文件位置:${NC} ${SKILL_PATH}"
    echo -e "  ${BOLD}在线查看:${NC} ${REPO_URL}/blob/main/SKILL.md"
}

# ── Generate bookmarklet ─────────────────────────────────────────────
gen_bookmarklet() {
    echo ""
    echo -e "${BOLD}── 书签小工具 (Bookmarklet)${NC}"
    echo ""
    echo "  将以下链接拖到浏览器书签栏，点击即可一键复制 System Prompt:"
    echo ""

    local raw_url="${REPO_URL}/raw/main/SKILL.md"
    local js
    js="javascript:(function(){fetch('${raw_url}').then(r=>r.text()).then(t=>{navigator.clipboard.writeText(t).then(function(){alert('System Prompt 已复制到剪贴板! 请粘贴到 AI 的 Instructions 中。')})}).catch(function(){alert('获取失败，请手动复制: ${raw_url}')})})();"

    echo -e "  ${GREEN}→${NC} <a href=\"${js}\">🎸 有谱么转换</a>"
    echo "    (右键此链接 → 复制链接 → 粘贴到书签栏 URL → 之后在任意页面点击书签即可)"
    echo ""
}

# ── Main ──────────────────────────────────────────────────────────────
main() {
    banner

    check_skill_file

    local count=0

    echo -e "${BOLD}检测本地 AI 工具...${NC}"
    echo ""

    install_claude_code && count=$((count + 1)) || true
    install_codex && count=$((count + 1)) || true
    install_cursor && count=$((count + 1)) || true
    install_windsurf && count=$((count + 1)) || true
    install_copilot && count=$((count + 1)) || true
    install_continue && count=$((count + 1)) || true
    install_aider && count=$((count + 1)) || true

    if [ "$count" -eq 0 ]; then
        echo -e "  ${YELLOW}未检测到已安装的本地 AI 工具。${NC}"
        echo "  支持的本地工具: Claude Code, Codex CLI, Cursor, Windsurf, GitHub Copilot, Continue.dev, Aider"
    else
        echo ""
        success "共为 ${count} 个工具完成了安装/更新"
    fi

    print_web_instructions
    gen_bookmarklet

    echo -e "${BOLD}── 快速验证${NC}"
    echo ""
    echo "  上传一张吉他谱图片到你的 AI 工具，发送:"
    echo -e "  ${GREEN}\"请将这张吉他谱转换为有谱么格式\"${NC}"
    echo ""

    echo -e "${BOLD}更多信息:${NC} ${REPO_URL}"
    echo ""
}

main
