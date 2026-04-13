# Markdown Formatter ZH Validation Process

This process validates the `markdown-formatter-zh` workflow on a copied Markdown case file.

## Principles

- Never edit the original source document.
- Always copy source into the validation workspace first.
- Keep lint/fix outputs as artifacts for traceability.

## Steps

1. Copy source file into a run folder.
1. Run lint on a lint-only copy.
1. Run fix on a separate fix copy.
1. Re-run lint after fix on the fixed copy.
1. If lint still fails, generate a handoff artifact for the agent.
1. Let the agent inspect the artifacts and decide how to modify the fixed copy.
1. Save command outputs and exit codes.
1. Save diff between source copy and fixed copy.

## Runner

Use:

```bash
.agents/skills/markdown-formatter-zh/scripts/run_validation_case.sh <source-file> [case-name]
```

The runner writes artifacts to:

- `.agents/skills/markdown-formatter-zh/validation/runs/<timestamp>-<case-name>/`
