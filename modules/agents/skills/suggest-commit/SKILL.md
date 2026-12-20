---
name: suggest-commit
description: "Suggest a commit message based on the current Git index and session context. Use when making a commit."
disable-model-invocation: true
---

1. Inspect the current index with `git diff --cached --stat` and `git diff --cached`.
   If nothing is staged, state so and stop.
2. Use the session context to explain the intent behind staged changes.
   Treat the index as authoritative; exclude unstaged work and unsupported claims.
3. Check `git log -10 --format='%B---' --no-merges` for repository message conventions, if history exists.
4. Suggest one concise, imperative subject matching the format and style of previous commit messages including punctuation and capitalization.
   Describe the impact of the changes instead of restating the diff.
   Add a short body only when needed to explain why.
   Return the message in a fenced Markdown code block without commentary.

Do not modify files, stage changes, or create a commit.
