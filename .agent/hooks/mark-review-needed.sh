#!/usr/bin/env bash
# mark-review-needed.sh — 标记待审查
set -euo pipefail

TASK_NAME="${1:-unnamed-task}"
echo "📋 Marking task '$TASK_NAME' for review"
echo "- [ ] Review: $TASK_NAME — $(date '+%Y-%m-%d %H:%M')" >> .review-queue.md
echo "✅ Added to review queue"
