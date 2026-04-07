---
name: go-testing
description: "Use when designing or improving Go tests beyond one small case. Prefer table-driven tests, subtests, focused benchmarks, fuzzing for input boundaries, and clear coverage targets."
---

# Linus Go Testing

Use this skill for broader Go test strategy.

## Core rules

- use table-driven tests for behavior matrices
- use subtests to keep related cases grouped
- benchmark only where performance matters
- fuzz inputs where parsers or validators are fragile
- keep assertions direct and readable

## Prefer

- `t.Run(...)` for named cases
- `t.Helper()` and `t.Cleanup()` in shared helpers
- `go test -cover` for coverage checks
- `go test -race` for concurrent code

## Avoid

- giant monolithic tests
- hidden shared mutable state between tests
- benchmarks without a real optimization question
- fuzzing without a clear input surface

## Guidance

- `go-test` is for the small TDD loop.
- This skill is for broader Go test design and maintenance.
