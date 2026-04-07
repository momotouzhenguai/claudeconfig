---
name: go-patterns
description: "Use when writing or reviewing Go application code. Prefer simple control flow, useful zero values, explicit error handling, context propagation, and small package boundaries over abstraction-heavy designs."
---

# Linus Go Patterns

Use this skill for Go design and code structure decisions.

## Core rules

- simplicity beats cleverness
- useful zero values are a feature
- accept interfaces when needed, return concrete types by default
- wrap errors with context
- propagate `context.Context` through request-scoped work
- keep packages small and intention-revealing

## Prefer

- direct control flow
- clear sentinel errors or typed errors where justified
- explicit concurrency ownership
- table-driven tests for behavior matrices
- graceful shutdown and cancellation paths

## Avoid

- hiding errors
- abstract interfaces with only one local implementation and no boundary value
- gratuitous goroutines
- global mutable state without strict control
- overbuilt package trees

## Guidance

- Compile-time simplicity and runtime predictability matter more than “architecture”.
- Start with direct code and extract only when duplication is real.
- Pair with `go-review` or `go-test` when needed.
