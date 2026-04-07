---
name: python-review
description: "Use when reviewing Python code. Focus on unsafe deserialization, eval/exec misuse, SQL or command injection, exception handling, type clarity, and Pythonic resource management."
---

# Linus Python Review

Use this skill for Python-specific review passes.

## Review priorities

- unsafe `eval` or `exec`
- unsafe YAML or pickle loading
- SQL and shell injection risks
- broad or silent exception handling
- mutable default arguments
- missing context managers for resources
- weak or missing type information on public boundaries

## Helpful checks

- `ruff check .`
- `mypy .`
- `bandit -r .`
- `pytest` or focused tests when relevant

## Guidance

- Hidden runtime bugs matter more than formatting.
- Public behavior and data safety matter more than “Pythonic” cosmetics.
- If framework-specific review is needed, call out Django/FastAPI/Flask concerns explicitly.
