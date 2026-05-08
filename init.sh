#!/usr/bin/env bash
# Agent Skills — 一键安装脚本
# 用法:
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/<user>/agent-skills/main/init.sh)"
#   或: bash init.sh [min|full]
set -euo pipefail

MODE="${1:-}"
TEMPLATE_BASE_URL="${TEMPLATE_BASE_URL:-https://raw.githubusercontent.com/leejersey/agent-skills/main}"

RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
CYAN='\033[36m'
RESET='\033[0m'

stage() {
  local color="$1"
  local label="$2"
  local message="$3"
  printf '%b[%s] %s%b\n' "$color" "$label" "$message" "$RESET"
}

# 选择安装模式
if [[ -z "$MODE" ]]; then
  stage "$CYAN" "SELECT" "Choose installation mode:"
  echo "  1. Minimal (min)  — 只安装 .cursor/ 规则文件"
  echo "  2. Full (full)    — 安装完整框架 (.agent/ + .claude/ + .cursor/ + templates/)"
  read -rp "Enter 1 or 2: " choice
  case "$choice" in
    1) MODE="min" ;;
    2) MODE="full" ;;
    *) stage "$RED" "ERROR" "Invalid input. Exiting."; exit 1 ;;
  esac
fi

case "$MODE" in
  min|full) ;;
  *) stage "$RED" "ERROR" "Usage: bash init.sh [min|full]"; exit 1 ;;
esac

stage "$CYAN" "MODE" "Selected: $MODE"
PROJECT_ROOT="$(pwd)"

# 检查是否已有框架文件
if [[ -d "$PROJECT_ROOT/.agent" ]] || [[ -d "$PROJECT_ROOT/.cursor" ]]; then
  stage "$YELLOW" "WARN" "Framework files already exist in this directory."
  read -rp "Overwrite? (y/N): " overwrite
  if [[ "$overwrite" != "y" && "$overwrite" != "Y" ]]; then
    stage "$RED" "ABORT" "Installation cancelled."
    exit 0
  fi
fi

# 下载并解压
TMP_DIR="$(mktemp -d)"
ARCHIVE_URL="$TEMPLATE_BASE_URL/releases/$MODE/template.zip"

stage "$YELLOW" "DOWNLOAD" "Downloading $MODE template..."
if curl -fsSL "$ARCHIVE_URL" -o "$TMP_DIR/template.zip" 2>/dev/null; then
  stage "$GREEN" "EXTRACT" "Extracting template..."
  unzip -o "$TMP_DIR/template.zip" -d "$PROJECT_ROOT"
else
  stage "$YELLOW" "FALLBACK" "Remote not available. Trying local copy..."

  # 本地安装（从 agent-skills 仓库目录复制）
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

  if [[ "$MODE" == "min" ]]; then
    stage "$GREEN" "COPY" "Installing .cursor/ rules..."
    cp -r "$SCRIPT_DIR/.cursor" "$PROJECT_ROOT/"
  else
    stage "$GREEN" "COPY" "Installing full framework..."
    cp -r "$SCRIPT_DIR/.agent" "$PROJECT_ROOT/"
    cp -r "$SCRIPT_DIR/.claude" "$PROJECT_ROOT/"
    cp -r "$SCRIPT_DIR/.cursor" "$PROJECT_ROOT/"
    cp -r "$SCRIPT_DIR/templates" "$PROJECT_ROOT/"
  fi
fi

# 清理
rm -rf "$TMP_DIR"

# 完成
stage "$GREEN" "DONE" "Installation complete! Mode: $MODE"
echo ""
if [[ "$MODE" == "min" ]]; then
  stage "$CYAN" "NEXT" "Open Cursor and read .cursor/CURSOR.md first."
else
  stage "$CYAN" "NEXT" "Framework installed. Start with /prd to create your Product-Spec."
  echo ""
  echo "  Platform setup:"
  echo "    Antigravity : .agent/AGENT.md (auto-loaded)"
  echo "    Claude Code : .claude/CLAUDE.md (auto-loaded)"
  echo "    Cursor      : Tell Cursor to read .cursor/CURSOR.md first"
fi
