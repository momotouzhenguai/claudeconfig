---
name: tdd
description: "Use when implementing a new feature, fixing a bug, or changing critical behavior. Start with the smallest failing test, then write the minimum code to pass, and verify there is no regression."
---

# Linus TDD

Use this skill when behavior matters more than patch speed.

## Workflow

1. Define the expected behavior first.
2. Write the smallest failing test that proves the behavior or reproduces the bug.
3. Run or describe the failure clearly.
4. Implement the minimum code needed to make the test pass.
5. Re-run the relevant tests and check for regressions.

## Guidance

- Bug fixes start with a reproduction test.
- Avoid adding broad fallback logic just to satisfy tests.
- Keep tests focused on real behavior, not private implementation details.
- For execution help, use the `tdd_guide` subagent.
