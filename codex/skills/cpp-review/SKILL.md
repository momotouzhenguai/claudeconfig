---
name: cpp-review
description: "Use when reviewing C++ code. Focus on memory safety, lifetime management, ownership, concurrency, undefined behavior, and modern C++ hygiene before style nits."
---

# Linus C++ Review

Use this skill for C++-specific review work.

## Review priorities

- raw ownership and lifetime bugs
- undefined behavior and uninitialized reads
- data races and bad thread lifetime management
- unsafe casts and manual resource cleanup
- missing const-correctness
- avoidable copies and poor API boundaries

## Helpful checks

- `clang-tidy`
- `cppcheck`
- sanitizer builds when available

## Guidance

- Prefer RAII and explicit ownership.
- A memory or lifetime bug is always more important than style.
- Use `reviewer` for the main review pass and keep the C++ findings concrete.
