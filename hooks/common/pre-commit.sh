#!/usr/bin/env bash
# Pre‑commit hook – block commits that contain .env, SQLite, private keys, etc.
set -e

PROJECT_ROOT="$(git rev-parse --show-toplevel)"
STAGED="$(git diff --cached --name-only)"

# Block .env files
if echo "$STAGED" | grep -E '\.env' | grep -v '\.env.example$'; then
  echo "❌ Commit blocked: .env files are not allowed (except .env.example)."
  exit 1
fi

# Block SQLite databases
if echo "$STAGED" | grep -iE '\.sqlite' | grep -iE '\.db$'; then
  echo "❌ Commit blocked: SQLite database files are not allowed."
  exit 1
fi

# Block private keys, PEM/PKCS12
if echo "$STAGED" | grep -iE '_(RSA|DSA|EC|PKCS|PEM)'; then
  echo "❌ Commit blocked: Private key or certificate files are not allowed."
  exit 1
fi

echo "✅ Pre‑commit checks passed."
exit 0