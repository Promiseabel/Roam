#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# pre-commit.sh — Run before committing to catch issues early.
#
# Usage:
#   ./scripts/pre-commit.sh
#
# Install as git hook:
#   ln -sf ../../scripts/pre-commit.sh .git/hooks/pre-commit
# ---------------------------------------------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$PROJECT_ROOT"

echo "=== Pre-commit checks ==="
echo ""

# ---------------------------------------------------------------------------
# 1. Run code generation if model files changed
# ---------------------------------------------------------------------------
MODEL_FILES_CHANGED=$(git diff --cached --name-only --diff-filter=ACMR | grep -E '\.dart$' | grep -E 'data/models/|logic/.*_(state|event)\.dart$' || true)

if [[ -n "$MODEL_FILES_CHANGED" ]]; then
  echo "[1/3] Model files changed — running build_runner..."
  dart run build_runner build --delete-conflicting-outputs

  # Check if generated files changed — if so, stage them.
  GENERATED_CHANGES=$(git diff --name-only | grep -E '\.(g|freezed)\.dart$' || true)
  if [[ -n "$GENERATED_CHANGES" ]]; then
    echo "  Staging updated generated files..."
    echo "$GENERATED_CHANGES" | xargs git add
  fi
else
  echo "[1/3] No model files changed — skipping build_runner."
fi

echo ""

# ---------------------------------------------------------------------------
# 2. Run flutter analyze
# ---------------------------------------------------------------------------
echo "[2/3] Running flutter analyze..."
flutter analyze
echo ""

# ---------------------------------------------------------------------------
# 3. Run flutter test
# ---------------------------------------------------------------------------
echo "[3/3] Running flutter test..."
flutter test
echo ""

echo "=== All pre-commit checks passed ==="
