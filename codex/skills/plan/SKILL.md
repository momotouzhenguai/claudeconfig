---
name: plan
description: "Use when the task is complex, touches multiple files, includes architecture tradeoffs, or the requirement is ambiguous. Restate the requirement first, analyze data structures, special cases, complexity, breakage risk, and practicality, then produce a phased plan and wait for approval before implementation."
---

# Linus Plan

Use this skill before implementation when the task is non-trivial.

## Workflow

1. Restate the requirement in simpler words.
2. Analyze only the relevant dimensions:
   - data structure
   - special cases
   - complexity
   - breakage risk
   - practicality
3. Give one conclusion only:
   - worth doing
   - not worth doing
   - need more information
4. If it is worth doing, produce a phased plan with clear dependencies.
5. Wait for approval before code changes.

## Guidance

- Prefer cleaner data boundaries over more conditionals.
- Call out fake requirements and imaginary edge cases.
- If a change would alter user-visible behavior, make that explicit.
- For large tasks, recommend using the `planner` or `architect` subagent.
