---
name: cpp-standards
description: "Use when writing, reviewing, or refactoring modern C++ code. Prefer RAII, explicit ownership, const-correctness, value semantics, and simple interfaces over clever or unsafe patterns."
---

# Linus C++ Standards

Use this skill for general C++ coding standards and design choices.

## Core rules

- prefer RAII for all resource management
- treat raw pointers as non-owning by default
- prefer value semantics over heap-heavy designs
- keep interfaces strongly typed and explicit
- default to `const`, `constexpr`, and `noexcept` when justified
- avoid unnecessary template cleverness

## Prefer

- `std::unique_ptr` for ownership
- `std::shared_ptr` only for real shared lifetime
- `enum class` over unscoped `enum`
- return values and small result structs over output parameters
- `override` on overrides and a clear virtual boundary

## Avoid

- raw `new` / `delete`
- ownership transfer through raw pointers or references
- long multi-purpose functions
- C-style casts
- hidden global mutable state

## Guidance

- Compiler and sanitizer feedback outrank style preferences.
- A simple interface with clear ownership beats an abstract “flexible” mess.
- Use this together with `cpp-review` when safety matters.
