#!/usr/bin/env bash
set -euo pipefail

FIX=0
if [ "${1:-}" = "--fix" ]; then
  FIX=1
  shift
fi

if [ "$#" -gt 0 ]; then
  TARGETS=("$@")
else
  TARGETS=(
    ".agents/skills/markdown-formatter-core/SKILL.md"
    ".agents/skills/markdown-formatter-en/SKILL.md"
    ".agents/skills/markdown-formatter-zh/SKILL.md"
  )
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$FIX" -eq 1 ]; then
  "$SCRIPT_DIR/fix_markdown.sh" --profile en "${TARGETS[@]}"
else
  "$SCRIPT_DIR/lint_markdown.sh" --profile en "${TARGETS[@]}"
fi
