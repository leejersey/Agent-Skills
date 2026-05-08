#!/usr/bin/env bash
# stop-gate.sh — 阶段门禁
# 在 Task 或 Phase 完成前检查所有条件是否满足
set -euo pipefail

echo "🚧 Running stop-gate checks..."

# 检查是否有未提交的更改
if ! git diff --quiet; then
  echo "❌ BLOCKED: Uncommitted changes detected"
  exit 1
fi

# 检查测试是否通过
if [ -f "package.json" ]; then
  npm test 2>/dev/null || { echo "❌ BLOCKED: Tests failing"; exit 1; }
fi

if [ -f "pyproject.toml" ]; then
  python -m pytest --tb=short 2>/dev/null || { echo "❌ BLOCKED: Tests failing"; exit 1; }
fi

echo "✅ All gates passed"
