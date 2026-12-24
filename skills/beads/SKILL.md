---
name: beads
description: Use when user explicit mentioned `bd`, `beads`, task or epic
---

## Beads issue tracking

Beads is a local issue list tracker. It is **not** configured across all workspaces.
The cli `bd` is managed via mise. If you see any error suggesting beads database
is not setup, or mise saying command not configured/installed in the workspace,
abort and tell the user about the error. Do not try to initialize beads or
install without explicit approval from the user.

## Relation with Jira/linear/GitHub issues

While beads have integration with external issue trackers, we don't use them.
You might see jira tickets getting mentioned in tasks but that's for the user's
own reference.

Do not try to setup jira integration.

## Load in context

Run `bd prime` to load in context. It should give you instruction on how to use
beads as well.

## Hygine

- Claim task when you start working on it
- Close task when it is done
- (Unless otherwise specified in AGENTS.md) Beads issues are local only. Never mention beads ticket ID
  in the codebase.

## Task organization preference

- A top-level epic, and tasks goes under the epic
- Task tree should only be 2 levels unless otherwise instructed: epic -> task
- Use `bd dep` or `--deps` flag in `bd create` for dependency tracking instead of subtask
- Proper issue `--type`: `bug|feature|task|epic|chore|decision`
- For decision: Open = need deciding and it could be a spike, closed = decided with the final decision recorded in the issue
- Read `bd create --help` flags before creating tasks. They got quite a lot of
  flags and fields you can fill in as best as you can.
