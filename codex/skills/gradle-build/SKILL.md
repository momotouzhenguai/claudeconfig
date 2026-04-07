---
name: gradle-build
description: "Use when Android, Kotlin, or Gradle-based builds fail. Start from the first real Gradle or compiler error, separate configuration failures from source failures, and fix one root cause at a time."
---

# Linus Gradle Build

Use this skill when a Gradle project stops building.

## Workflow

1. Identify whether the failure is:
   - Gradle configuration
   - dependency resolution
   - Kotlin/Java compilation
   - generated code or plugin output
2. Run the smallest relevant task first.
3. Fix one root cause at a time.
4. Re-run the same task before expanding scope.

## Prefer

- module-scoped compile tasks
- explicit version alignment
- clear dependency ownership
- separate generated-code problems from handwritten source problems

## Avoid

- full clean rebuilds as the first move
- random dependency upgrades as a “fix”
- changing module structure just to get green output

## Guidance

- Build failures usually have one upstream cause and many downstream errors.
- Fix the first real error, not the loudest error.
- Pair with `build-fix` when the issue is generic rather than Gradle-specific.
