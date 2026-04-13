# Rule Matrix

Use this matrix to classify findings and choose an action path.

| Rule ID | Source | What to check | Severity | Auto-fix | Fix path |
| --- | --- | --- | --- | --- | --- |
| MD001 | markdownlint | Heading levels increase by one | Blocking | No | Manual |
| MD003 | markdownlint | Single heading style in document | Advisory | No | Manual |
| MD004/MD007 | markdownlint | Unordered list marker and indentation consistency | Blocking | Partial | markdownlint |
| MD009/MD010/MD012 | markdownlint | Trailing spaces, tabs, repeated blank lines | Blocking | Yes | markdownlint |
| MD022/MD023 | markdownlint | Heading blank lines and start-of-line placement | Blocking | Partial | markdownlint/manual |
| MD024/MD025 | markdownlint | Duplicate headings / multiple top-level headings | Blocking | No | Manual |
| MD029/MD030 | markdownlint | Ordered-list prefix and marker spacing | Advisory | Partial | markdownlint/manual |
| MD031/MD032 | markdownlint | Blank lines around code fences and lists | Blocking | Partial | markdownlint |
| MD034 | markdownlint | Bare URLs | Advisory | No | Manual |
| MD040/MD046/MD047 | markdownlint | Fenced code language, code style, final newline | Blocking | Partial | markdownlint/manual |
| ZH-TITLE-LEVEL | Chinese guide | Title hierarchy and anti-skip rule | Blocking | No | Manual |
| ZH-CJK-SPACING | Chinese guide | CJK-Latin and CJK-digit spacing | Blocking | Yes | autocorrect |
| ZH-NUM-HALFWIDTH | Chinese guide | Full-width digits in text | Blocking | Yes | autocorrect |
| ZH-PUNCT-CONTEXT | Chinese guide | Punctuation width in Chinese context | Advisory | No | Manual |
| ZH-PARA-BLANKLINE | Chinese guide | Paragraph separation with blank lines | Advisory | Partial | markdownlint/manual |
| ZH-SOURCE-ATTR | Chinese guide | Source attribution for quote/image reuse | Advisory | No | Manual |

## Recommended Defaults

- Treat structural Markdown and CJK spacing as blocking.
- Treat prose quality and citation style as advisory unless your team policy says otherwise.
- Prefer autocorrect for deterministic Chinese fixes.
