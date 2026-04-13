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

run_markdownlint() {
  if command -v markdownlint-cli2 >/dev/null 2>&1; then
    markdownlint-cli2 --config "$ML_CONFIG" "${TARGETS[@]}"
  elif command -v markdownlint >/dev/null 2>&1; then
    markdownlint --config "$ML_CONFIG" "${TARGETS[@]}"
  else
    npx --yes markdownlint-cli2 --config "$ML_CONFIG" "${TARGETS[@]}"
  fi
}

run_autocorrect_lint() {
  if command -v autocorrect >/dev/null 2>&1; then
    autocorrect --lint -c "$AC_CONFIG" "$@"
  else
    npx --yes autocorrect-node --lint -c "$AC_CONFIG" "$@"
  fi
}

md_exit=0
run_markdownlint || md_exit=$?

zh_exit=0
if [ "$PROFILE" = "zh" ]; then
  run_autocorrect_lint "$@" || zh_exit=$?
fi

if [ "$md_exit" -ne 0 ] || [ "$zh_exit" -ne 0 ]; then
  exit 1
fi
