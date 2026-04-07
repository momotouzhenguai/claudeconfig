---
name: checkpoint
description: "Use when a task is risky or long-running and you need a restore point. Create a clear checkpoint with git state and a short note so the work can be resumed or compared later."
---

# Linus Checkpoint

Use this skill before risky edits, before large refactors, or after a meaningful milestone.

## Workflow

1. Record current git state.
2. Create a checkpoint note with a short name and intent.
3. If needed, compare current state against the checkpoint.

## Guidance

- Prefer reversible checkpoints: a lightweight commit, branch, or stash, depending on context.
- Keep the checkpoint note outside Claude-specific paths.
- Include: name, timestamp, git SHA, and what changed after the checkpoint.
