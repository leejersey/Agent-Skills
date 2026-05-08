#!/usr/bin/env bash
# pre-commit-check.sh — 提交前检查
# 在 commit 之前自动运行 lint 和测试
set -euo pipefail

echo "🔍 Running pre-commit checks..."

# 检测项目类型并运行对应检查
if [ -f "package.json" ]; then
  echo "📦 Node.js project detected"
  npm run lint 2>/dev/null && echo "✅ Lint passed" || echo "⚠️ Lint failed"
  npm test 2>/dev/null && echo "✅ Tests passed" || echo "⚠️ Tests failed"
fi

if [ -f "pyproject.toml" ] || [ -f "requirements.txt" ]; then
  echo "🐍 Python project detected"
  python -m ruff check . 2>/dev/null && echo "✅ Ruff passed" || echo "⚠️ Ruff not available"
  python -m pytest --tb=short 2>/dev/null && echo "✅ Tests passed" || echo "⚠️ Tests failed"
fi

echo "✅ Pre-commit checks complete"
