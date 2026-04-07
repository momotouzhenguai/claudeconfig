---
name: go-review
description: "Use when reviewing Go code. Focus on concurrency safety, error handling, context propagation, injection risks, and idiomatic Go boundaries before style issues."
---

# Linus Go Review

Use this skill for Go-specific review passes.

## Review priorities

- race conditions and goroutine leaks
- unsafe channel and mutex patterns
- missing error context
- missing context propagation
- injection risks and unsafe command execution
- non-idiomatic package and interface boundaries

## Helpful checks

- `go vet ./...`
- `staticcheck ./...`
- `go test -race ./...` when relevant

## Guidance

- A correctness or concurrency bug matters more than formatting.
- Prefer simple Go over clever abstractions.
- For a dedicated review pass, use `reviewer` and call out Go-specific findings explicitly.
