---
description: Generate a concise git commit message for session changes
---

Review all the changes made during this session by running:
1. `git status` to see modified/new files
2. `git diff` to see the actual changes

Then generate a single short sentence (max 72 characters) that describes the changes. The message should:
- Start with a verb in imperative mood (Add, Update, Fix, Remove, etc.)
- Be concise and descriptive
- Capture the main purpose of the changes

Output only the commit message, nothing else.
