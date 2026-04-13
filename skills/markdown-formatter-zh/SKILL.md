---
name: markdown-formatter-zh
description: Format and lint Chinese or mixed Chinese-English Markdown documents using standard markdownlint rules plus Chinese typography checks (CJK spacing, punctuation context, and full-width digit normalization). Use when cleaning .md files that contain Chinese text or mixed-language content.
---

# Markdown Formatter ZH

Apply Markdown structure rules and Chinese typography rules for Chinese/mixed-language documents.

## Source Standards

Primary references:

- `Clippings/Chinese Markdown Style Guide.md`
- `Clippings/Standard Markdown Rules.md`

## Commands

```bash
.agents/skills/markdown-formatter-core/scripts/lint_markdown.sh --profile zh <file-or-directory>
.agents/skills/markdown-formatter-core/scripts/fix_markdown.sh --profile zh <file-or-directory>
```

## Workflow

1. Run lint with `--profile zh`.
1. If auto-fix is requested, run `fix_markdown.sh --profile zh` to apply markdownlint + autocorrect fixes.
1. Re-run lint and report remaining manual fixes.

## Notes

- Includes `autocorrect` checks/fixes for Chinese and mixed-language text.
- Uses core markdownlint profile at `.agents/skills/markdown-formatter-core/assets/markdownlint-zh.markdownlint.jsonc`.
- Uses autocorrect config at `.agents/skills/markdown-formatter-core/assets/autocorrect.zh.yml`.
