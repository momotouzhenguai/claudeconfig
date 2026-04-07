---
name: go-test
description: "Use when implementing or fixing Go behavior with tests first. Prefer table-driven tests, reproduce bugs before fixing them, and verify coverage with focused Go test runs."
---

# Linus Go Test

Use this skill for Go TDD and Go test design.

## Workflow

1. Define the public behavior first.
2. Write the smallest table-driven test that proves or reproduces it.
3. Run the focused Go test and confirm the failure is real.
4. Implement the smallest fix.
5. Re-run the focused test, then broader Go tests if needed.

## Helpful commands

- `go test ./path/to/package`
- `go test -run TestName ./path/to/package`
- `go test -cover ./path/to/package`
- `go test -race ./...` when concurrency is involved

## Guidance

- Prefer table-driven tests for behavior matrices.
- Bug fixes start with a failing reproduction test.
- Avoid broad refactors while trying to make one failing test pass.
