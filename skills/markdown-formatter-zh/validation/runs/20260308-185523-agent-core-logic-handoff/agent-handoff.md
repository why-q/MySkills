# Agent Handoff

- Target file: /Users/zmz/Projects/Obsidian-Space/Dustless.land/.agents/skills/markdown-formatter-zh/validation/runs/20260308-185523-agent-core-logic-handoff/fix-input.md
- Source copy: /Users/zmz/Projects/Obsidian-Space/Dustless.land/.agents/skills/markdown-formatter-zh/validation/runs/20260308-185523-agent-core-logic-handoff/source-copy.md
- Goal: make the target file pass `/Users/zmz/Projects/Obsidian-Space/Dustless.land/.agents/skills/markdown-formatter-core/scripts/lint_markdown.sh --profile zh /Users/zmz/Projects/Obsidian-Space/Dustless.land/.agents/skills/markdown-formatter-zh/validation/runs/20260308-185523-agent-core-logic-handoff/fix-input.md`

## Constraints

- Preserve original meaning.
- Apply formatting fixes only.
- Never edit the original source document.
- Edit only the target validation file.
- Keep changes compatible with `markdownlint-cli2` and `autocorrect`.

## Use These Artifacts

- `lint-after.txt`: unresolved issues after programmatic fix
- `fix.diff`: changes made by programmatic fix
- `source-copy.md`: untouched validation source copy
- `fix-input.md`: file that the agent should modify next
