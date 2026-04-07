---
name: refactor-clean
description: "Use when cleaning dead code, duplicate logic, or overgrown structure. Prefer safe deletion, one-step-at-a-time cleanup, and behavior-preserving simplification backed by tests."
---

# Linus Refactor Clean

Use this skill for cleanup-oriented refactors.

## Workflow

1. Identify dead code, duplication, or pointless layers.
2. Classify removals by safety:
   - safe
   - investigate first
   - dangerous
3. Remove or merge in small steps.
4. Re-check behavior after each meaningful cleanup.

## Prefer

- deleting dead branches before abstracting
- merging obvious duplicates
- shrinking interfaces and call graphs
- preserving external behavior while reducing internal complexity

## Avoid

- mixing cleanup and feature work in one step
- deleting code without a validation path
- broad rewrites when a narrow removal works

## Guidance

- Less code is often the real fix.
- If you are uncertain about external usage, treat the cleanup as dangerous.
- Pair with `review` and `verify` when cleanup touches important behavior.
