#!/usr/bin/env bash
# detect-feedback-signal.sh — 检测反馈信号
# 扫描最近的对话或日志中是否有反馈关键词
set -euo pipefail

echo "📡 Scanning for feedback signals..."

FEEDBACK_KEYWORDS="痛点|不好用|太慢|总是出错|反复|重复|繁琐|改进|建议"

if [ -f "feedback/FEEDBACK-LOG.md" ]; then
  RECENT=$(tail -20 feedback/FEEDBACK-LOG.md)
  echo "$RECENT" | grep -E "$FEEDBACK_KEYWORDS" && echo "⚠️ Feedback signal detected" || echo "✅ No new signals"
else
  echo "ℹ️ No feedback log found"
fi
