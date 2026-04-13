#!/usr/bin/env bash
set -euo pipefail

PROFILE="zh"

if [ "${1:-}" = "--profile" ]; then
  if [ "$#" -lt 3 ]; then
    echo "Usage: $(basename "$0") [--profile en|zh] <file-or-directory> [more paths...]" >&2
    exit 1
  fi
  PROFILE="$2"
  shift 2
fi

if [ "$#" -lt 1 ]; then
  echo "Usage: $(basename "$0") [--profile en|zh] <file-or-directory> [more paths...]" >&2
  exit 1
fi

if [ "$PROFILE" != "en" ] && [ "$PROFILE" != "zh" ]; then
  echo "Invalid profile: $PROFILE (use en or zh)" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ML_CONFIG="$SCRIPT_DIR/../assets/markdownlint-$PROFILE.markdownlint.jsonc"
AC_CONFIG="$SCRIPT_DIR/../assets/autocorrect.zh.yml"

build_targets() {
  local p
  for p in "$@"; do
    if [ -d "$p" ]; then
      printf '%s\n' "$p/**/*.md"
      printf '%s\n' "$p/**/*.markdown"
    else
      printf '%s\n' "$p"
    fi
  done
}

TARGETS=()
while IFS= read -r target; do
  TARGETS+=("$target")
done < <(build_targets "$@")

run_markdownlint_fix() {
  if command -v markdownlint-cli2 >/dev/null 2>&1; then
    markdownlint-cli2 --fix --config "$ML_CONFIG" "${TARGETS[@]}"
  elif command -v markdownlint >/dev/null 2>&1; then
    markdownlint --fix --config "$ML_CONFIG" "${TARGETS[@]}"
  else
    npx --yes markdownlint-cli2 --fix --config "$ML_CONFIG" "${TARGETS[@]}"
  fi
}

run_autocorrect_fix() {
  if command -v autocorrect >/dev/null 2>&1; then
    autocorrect --fix -c "$AC_CONFIG" "$@"
  else
    npx --yes autocorrect-node --fix -c "$AC_CONFIG" "$@"
  fi
}

run_markdownlint_fix || true

if [ "$PROFILE" = "zh" ]; then
  run_autocorrect_fix "$@" || true
fi

set +e
"$SCRIPT_DIR/lint_markdown.sh" --profile "$PROFILE" "$@"
lint_exit=$?
set -e

if [ "$PROFILE" = "zh" ] && [ "$lint_exit" -ne 0 ]; then
  cat >&2 <<'EOF'
zh profile note:
- AutoCorrect fixed deterministic CJK issues.
- Remaining issues require manual edits to the Markdown content.
- After manual edits, run lint_markdown.sh --profile zh again.
EOF
fi

exit "$lint_exit"
