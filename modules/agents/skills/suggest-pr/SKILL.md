---
name: suggest-pr
description: "Suggest a concise pull request description based on branch commits and repository PR templates. Use when creating a pull request."
disable-model-invocation: true
---

1. Identify the PR base:
   - If the request names a base, use it.
   - Otherwise, check for an existing PR with `gh pr view --json number,baseRefName,url`.
   - If the base cannot be determined, ask.
2. Check whether the branch is in a PR stack.
   `gh stack view` will show the stack status.
   When stacked, use the parent branch as `<base>` so the description covers only this branch's incremental change, not the whole stack.
   Mention related stack PRs only when needed for context.
3. Run `git fetch -p`, then inspect exactly:
   - `git log --reverse --format='%h %s%n%b' origin/<base>..HEAD`
   - `git diff --stat origin/<base>..HEAD`
   - `git diff origin/<base>..HEAD`

   Use session context where relevant, but do not describe uncommitted changes or claim unverified results.

4. Find the applicable repository PR template.
   If several apply and the choice is unclear, ask which to use.
5. Suggest a concise Markdown description based on the changes.
   Follow the template, retaining required sections and removing unnecessary or inapplicable optional sections. Remove all template comments.
   If no template exists, use the format in [simple-summary.md](simple-summary.md).
   Return the message in a fenced Markdown code block without commentary.

Do not modify files, push changes, or create a pull request.
