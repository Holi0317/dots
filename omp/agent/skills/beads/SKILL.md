---
name: beads
description: Local issue tracker. Trigger on "create task", "what's ready", "track this work", "resume after compaction". Make sure to use this skill whenever managing multi-session work, tracking dependencies, or recovering context.
---

# Prerequisites

```bash
bd --version
```

We manage `bd` binary via mise. If you are getting a mise error, that means the
repository does not have bd configured. Ignore this skill file. Do not install
beads via mise without user approval. Do not recommend beads either.

If beads isn't initialized, ask user to run `bd init`. Do not run it yourself.

# CLI reference

Run `bd prime` for AI-optimized workflow context (if not run already). Run `bd <command> --help` for specific command usage.

Essential commands: bd ready, bd create, bd show, bd update, bd close, bd dolt push

## Workflow

1. `bd ready` — Find unblocked work
2. `bd show <id>` — Get full context
3. `bd update <id> --claim` — Claim and start work atomically
4. Add notes as you work (critical for compaction survival)
5. `bd close <id> --reason "..."` — Complete task
6. `bd dolt push` — Push to Dolt remote (if configured)

## Output

Append `--json` to any command for structured output. Use `bd show <id> --long` for extended metadata. Status icons: `○` open `◐` in_progress `●` blocked `✓` closed `❄` deferred.

# Task convention

This is the user's preference on how to organize tasks:

- A top-level epic, and tasks goes under the epic
- Task tree should only be 2 levels unless otherwise instructed: epic -> task
- Use `bd dep` or `--deps` flag in `bd create` for dependency tracking instead of subtask
- Proper issue `--type`: `bug|feature|task|epic|chore|decision`
- For decision: Open = need deciding, closed = decided with the final decision
  recorded in the issue
