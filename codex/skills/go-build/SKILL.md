---
name: go-build
description: "Use when Go code fails to build, vet, or lint. Diagnose the real error first, fix one root cause at a time, and re-run the smallest relevant Go validation after each change."
---

# Linus Go Build

Use this skill when Go changes stop compiling cleanly.

## Workflow

1. Start with the real failing command:
   - `go build ./...`
   - `go vet ./...`
   - `staticcheck ./...` or `golangci-lint run` if available
2. Group errors by file and dependency order.
3. Fix one root cause at a time.
4. Re-run the smallest relevant command after each fix.

## Common Go build failures

- undefined identifiers
- type mismatches
- missing return paths
- interface implementation mismatches
- import cycles
- module dependency drift

## Guidance

- Prioritize compile errors before lint noise.
- Do not hide failures with broad refactors.
- If the problem is mostly generic build breakage, `build_fixer` is still valid.
