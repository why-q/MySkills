---
name: markdown-formatter-core
description: Shared implementation layer for markdown formatting skills, including lint/fix scripts and markdownlint profiles. Use when maintaining formatter infrastructure or updating reusable formatting logic consumed by language-specific markdown formatter skills.
---

# Markdown Formatter Core

Provide shared scripts and configs for language-specific formatter skills.

## Scope

This skill is infrastructure-focused. It is not the primary end-user entry point.

Use this skill to:

- Update shared markdownlint profiles.
- Improve shared lint/fix scripts.
- Add deterministic formatting checks used across formatter skills.

## Linter Stack

- `markdownlint-cli2`: core Markdown structure and syntax checks.
- `autocorrect` (`zh` profile): deterministic CJK spacing/punctuation checks and fixes.

## Profiles

- `en`: Markdown structure/style checks only.
- `zh`: Markdown structure/style checks plus CJK-specific checks/fixes.

## Shared Commands

```bash
# Lint
scripts/lint_markdown.sh --profile en path/to/file.md
scripts/lint_markdown.sh --profile zh path/to/file.md

# Fix
scripts/fix_markdown.sh --profile en path/to/file.md
scripts/fix_markdown.sh --profile zh path/to/file.md

# Lint skill docs quickly
scripts/lint_skill_docs.sh
scripts/lint_skill_docs.sh --fix
```

For `zh`, `fix_markdown.sh` runs markdownlint + autocorrect fixes first, then re-lints.

## Assets

- `assets/markdownlint-en.markdownlint.jsonc`
- `assets/markdownlint-zh.markdownlint.jsonc`
- `assets/autocorrect.zh.yml`

## Safety

- Keep semantic content unchanged.
- Use autocorrect for deterministic Chinese fixes first.
- Keep profile defaults stable unless explicitly requested.
