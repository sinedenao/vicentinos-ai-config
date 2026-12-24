#!/usr/bin/env bash
# lint.sh — basic lint/audit for Vicentinos AI Config
set -euo pipefail

echo "Checking required files..."
node tests/test-structure.js

echo "Checking instructions..."
for f in instructions/project-architecture.md instructions/business-rules.md; do
  if [[ -f "$f" ]]; then echo "✓ $f"; else echo "✗ MISSING $f"; exit 1; fi
done

echo "Checking skills..."
for f in skills/project-architecture/SKILL.md skills/business-rules/SKILL.md; do
  if [[ -f "$f" ]]; then echo "✓ $f"; else echo "✗ MISSING $f"; exit 1; fi
done

echo "All checks passed."
