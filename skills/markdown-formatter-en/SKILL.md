---
name: markdown-formatter-en
description: Format and lint English Markdown documents using standard markdownlint rules and consistent Markdown structure. Use when working on English-only or predominantly English .md files and you want structure/style cleanup without Chinese typography processing.
---

# Markdown Formatter EN

Apply standard Markdown rules for English documents.

## Source Standard

Primary reference:

- `Clippings/Standard Markdown Rules.md`

## Commands

```bash
.agents/skills/markdown-formatter-core/scripts/lint_markdown.sh --profile en <file-or-directory>
.agents/skills/markdown-formatter-core/scripts/fix_markdown.sh --profile en <file-or-directory>
```

## Workflow

1. Run lint with `--profile en`.
1. If auto-fix is requested, run fix with `--profile en`.
1. Re-run lint and report remaining manual fixes.

## Notes

- No CJK spacing/punctuation checks are applied in this skill.
- Uses core markdownlint profile at `.agents/skills/markdown-formatter-core/assets/markdownlint-en.markdownlint.jsonc`.
