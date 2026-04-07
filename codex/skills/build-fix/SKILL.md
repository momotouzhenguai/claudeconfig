---
name: build-fix
description: "Use when builds, tests, or dependency resolution fail. Start from the real error, narrow the scope, and fix the root cause instead of bypassing checks."
---

# Linus Build Fix

Use this skill when the toolchain is failing and the error is blocking progress.

## Workflow

1. Capture the exact error.
2. Identify whether it is:
   - source error
   - test regression
   - dependency issue
   - environment issue
3. Fix one small cause at a time.
4. Re-run only the relevant validation after each fix.

## Guidance

- Do not disable lint, tests, or type checks just to get green output.
- If the error is environmental, say so clearly.
- Prefer the `build_fixer` subagent for repeated or noisy build failures.
