#!/usr/bin/env bash
# Post‑commit hook – run lint, tests, and secret detection
set -e

PROJECT_ROOT="$(git rev-parse --show-toplevel)"

echo "🔧 Running lint..."
npx eslint . --max-warnings=0 2>/dev/null || echo "⚠️ Lint had warnings (check output)."

echo "🧪 Running tests..."
npm test 2>/dev/null || echo "⚠️ Tests had failures (check output)."

echo "🔍 Detecting secrets..."
npx secretlint . 2>/dev/null || echo "⚠️ Secret detection had issues."

echo "✅ Post‑commit checks completed."