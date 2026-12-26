# Configuration changes

Use a separate Git worktree for changes. Leave the active configuration,
its index, stash, untracked files and ignored files untouched.

Files in the worktree may be created, edited, moved or deleted as needed.
Run `git add`, `git commit` or `git push` only when the user explicitly
requests that operation in the current conversation.
