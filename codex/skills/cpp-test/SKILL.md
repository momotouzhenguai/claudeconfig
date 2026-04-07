---
name: cpp-test
description: "Use when implementing or fixing C++ behavior with tests first. Start with the smallest failing GoogleTest or CTest case, then add the minimum implementation and verify with focused builds."
---

# Linus C++ Test

Use this skill for C++ TDD and C++ regression tests.

## Workflow

1. Define the interface or behavior boundary first.
2. Write the smallest failing test.
3. Build only the affected target when possible.
4. Implement the minimum code to make the test pass.
5. Re-run the focused test and only then expand validation.

## Helpful commands

- `cmake --build build --target <target>`
- `ctest --test-dir build --output-on-failure`
- sanitizer builds when available
- coverage tools such as `lcov` when the project supports them

## Guidance

- A regression test is mandatory for bug fixes.
- Prefer narrow tests over giant fixture pyramids.
- Avoid changing build configuration just to make tests appear green.
