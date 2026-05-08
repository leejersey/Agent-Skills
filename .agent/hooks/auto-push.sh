#!/usr/bin/env bash
# auto-push.sh — 自动推送到远程
set -euo pipefail

BRANCH=$(git branch --show-current)
echo "🚀 Pushing branch: $BRANCH"
git push origin "$BRANCH"
echo "✅ Push complete"
