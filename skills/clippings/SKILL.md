---
name: clippings
description: Save web articles to your Obsidian vault as clipped notes. Use when you want to save a web page for later reading, research, or reference. The clip will be saved to the Clippings folder with proper metadata.
---

# Clippings

Save web articles to your Obsidian vault as clipped notes.

## Workflow

### Step 1. Fetch content

Fetch content in clean markdown format by `defuddle`.

### Step 2. Create note

Save the clipped content to `Clippings/` directory with the following front-matter format:

```markdown
---
title: "<article title>"
source: "<original url>"
author:
  - <author name, contact (Optional)>
published:
created: <YYYY-MM-DD>
description: "<article description>"
tags:
  - "clippings"
  - "other_tags"
---
```

Use the sanitized article title as the filename:
- Replace special characters with underscores (`_`), except spaces.
- If the title is too long (over 50 characters) or cannot be fetched, rename it to a shorter alternative.

Tag rules:
- All tags must be lowercase.
- If a tag contains multiple words, join them using underscores (`_`).
- You can generate up to two additional tags based on the core content.

### Step 3. Check the note

Check if the document complies with Obsidian's Markdown formatting and delete unnecessary empty lines and any redundant elements.

### Step 4. Output

Specify the storage path for the article and provide me with a summary of the content that is no longer than 500 words.
