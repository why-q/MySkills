#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $(basename "$0") <source-file> [case-name]" >&2
  exit 1
fi

SOURCE_FILE="$1"
if [ ! -f "$SOURCE_FILE" ]; then
  echo "Source file not found: $SOURCE_FILE" >&2
  exit 1
fi

if [ "$#" -eq 2 ]; then
  CASE_NAME="$2"
else
  BASENAME="$(basename "$SOURCE_FILE")"
  CASE_NAME="${BASENAME%.md}"
fi

sanitize_name() {
  echo "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//; s/-{2,}/-/g'
}

SAFE_CASE="$(sanitize_name "$CASE_NAME")"
if [ -z "$SAFE_CASE" ]; then
  SAFE_CASE="case"
fi

TIMESTAMP="$(date +"%Y%m%d-%H%M%S")"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
RUN_DIR="$ROOT_DIR/.agents/skills/markdown-formatter-zh/validation/runs/${TIMESTAMP}-${SAFE_CASE}"
mkdir -p "$RUN_DIR"

SOURCE_COPY="$RUN_DIR/source-copy.md"
LINT_INPUT="$RUN_DIR/lint-input.md"
FIX_INPUT="$RUN_DIR/fix-input.md"

cp "$SOURCE_FILE" "$SOURCE_COPY"
cp "$SOURCE_FILE" "$LINT_INPUT"
cp "$SOURCE_FILE" "$FIX_INPUT"

LINT_CMD="$ROOT_DIR/.agents/skills/markdown-formatter-core/scripts/lint_markdown.sh"
FIX_CMD="$ROOT_DIR/.agents/skills/markdown-formatter-core/scripts/fix_markdown.sh"

set +e
"$LINT_CMD" --profile zh "$LINT_INPUT" > "$RUN_DIR/lint-before.txt" 2>&1
LINT_BEFORE_EXIT=$?

"$FIX_CMD" --profile zh "$FIX_INPUT" > "$RUN_DIR/fix.txt" 2>&1
FIX_EXIT=$?

"$LINT_CMD" --profile zh "$FIX_INPUT" > "$RUN_DIR/lint-after.txt" 2>&1
LINT_AFTER_EXIT=$?
set -e

diff -u "$SOURCE_COPY" "$FIX_INPUT" > "$RUN_DIR/fix.diff" || true

HANDOFF_REQUIRED=0

if [ "$LINT_AFTER_EXIT" -ne 0 ]; then
  HANDOFF_REQUIRED=1

  cat > "$RUN_DIR/agent-handoff.md" <<HANDOFF
# Agent Handoff

- Target file: $FIX_INPUT
- Source copy: $SOURCE_COPY
- Goal: make the target file pass \`$LINT_CMD --profile zh $FIX_INPUT\`

## Constraints

- Preserve original meaning.
- Apply formatting fixes only.
- Never edit the original source document.
- Edit only the target validation file.
- Keep changes compatible with \`markdownlint-cli2\` and \`autocorrect\`.

## Use These Artifacts

- \`lint-after.txt\`: unresolved issues after programmatic fix
- \`fix.diff\`: changes made by programmatic fix
- \`source-copy.md\`: untouched validation source copy
- \`fix-input.md\`: file that the agent should modify next
HANDOFF
fi

cat > "$RUN_DIR/summary.md" <<SUMMARY
# Validation Summary

- Source original: $SOURCE_FILE
- Case name: $CASE_NAME
- Run directory: $RUN_DIR
- Lint before exit code: $LINT_BEFORE_EXIT
- Fix exit code: $FIX_EXIT
- Lint after exit code: $LINT_AFTER_EXIT
- Agent handoff required: $HANDOFF_REQUIRED

## Artifacts

- source-copy.md
- lint-input.md
- fix-input.md
- lint-before.txt
- fix.txt
- lint-after.txt
- fix.diff
- agent-handoff.md (if agent handoff required)
SUMMARY

echo "$RUN_DIR"
