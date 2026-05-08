#!/usr/bin/env bash
# check-evolution.sh — 检查是否有待处理的进化建议
set -euo pipefail

echo "🧬 Checking evolution suggestions..."

if [ -f "feedback/EVOLUTION.md" ]; then
  PENDING=$(grep -c "^- \[ \]" feedback/EVOLUTION.md 2>/dev/null || echo "0")
  echo "📊 Pending evolution items: $PENDING"
  if [ "$PENDING" -gt 0 ]; then
    echo "⚠️ There are pending evolution items to process"
    grep "^- \[ \]" feedback/EVOLUTION.md
  fi
else
  echo "ℹ️ No evolution file found"
fi
