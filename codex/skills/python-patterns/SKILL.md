---
name: python-patterns
description: "Use when writing or reviewing Python application code. Prefer readability, explicit behavior, focused exceptions, context managers, type hints on public boundaries, and simple Pythonic patterns."
---

# Linus Python Patterns

Use this skill for Python design and implementation choices.

## Core rules

- readable code beats clever code
- explicit behavior beats hidden magic
- use type hints on public boundaries
- use context managers for owned resources
- raise specific exceptions with context
- prefer simple comprehensions and data classes when they clarify intent

## Prefer

- `pathlib`, context managers, and standard library building blocks
- `dataclass` or clear DTO types when structure matters
- EAFP style when it improves clarity
- explicit validation for untrusted input
- f-strings and named constants over ad hoc formatting and magic values

## Avoid

- bare `except:`
- mutable default arguments
- silent failure paths
- `eval` / `exec` unless absolutely unavoidable
- giant fixture-heavy patterns in normal application code

## Guidance

- Public correctness matters more than Pythonic cosmetics.
- Keep modules cohesive and avoid framework-specific leakage into core logic.
- Pair with `python-review` or `python-testing` when needed.
