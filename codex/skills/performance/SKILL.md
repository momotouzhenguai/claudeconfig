---
name: performance
description: "Use when performance matters or when code shows obvious waste. Focus on measured or defensible hotspots such as repeated IO, N+1 queries, unnecessary copies, cache misses, and unbounded scans."
---

# Linus Performance

Use this skill when optimization is justified by evidence.

## Workflow

1. Identify the likely hotspot.
2. Separate real cost from guesswork.
3. Remove wasted work before adding complexity.
4. Re-measure or re-check the affected path.

## Guidance

- Common problems: repeated queries, repeated computation, wide scans, excessive allocations, missing pagination.
- Do not optimize speculative code paths.
- Use `performance_optimizer` when a focused analysis pass is useful.
