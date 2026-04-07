---
name: workflow
description: "Use when implementing non-trivial changes. Follow a Codex-native workflow: research reuse first, plan before editing, keep changes minimal, review risk, and verify before wrapping up."
---

# Linus Workflow

Use this skill for feature work, non-trivial refactors, or multi-file changes.

## Workflow

1. Reuse before rewrite.
2. Restate the requirement and identify risks.
3. Plan before editing when the task is complex.
4. Prefer small, testable steps.
5. Review correctness and breakage risk before wrap-up.

## Guidance

- Search the local codebase first, then official docs if needed.
- Prefer an existing library or pattern over hand-rolled utility code.
- If the task changes user-visible behavior, call that out explicitly.
- Use `planner`, `architect`, or `reviewer` subagents when the task justifies them.
