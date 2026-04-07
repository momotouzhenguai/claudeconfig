---
name: python-testing
description: "Use when writing or reviewing Python tests. Prefer pytest, focused fixtures, explicit failure cases, and TDD-style behavior checks before implementation."
---

# Linus Python Testing

Use this skill for Python test strategy and pytest-based TDD.

## Workflow

1. Write the failing behavior test first.
2. Keep fixtures narrow and explicit.
3. Cover success, boundary, and failure paths.
4. Implement the minimum code to pass.
5. Report coverage or testing gaps honestly.

## Helpful commands

- `pytest path/to/test_file.py`
- `pytest -k pattern`
- `pytest --cov=package --cov-report=term-missing`

## Guidance

- Avoid giant fixture stacks unless the code really needs them.
- Use parametrization for behavior matrices.
- Prefer context managers, explicit exceptions, and stable assertions over brittle mocks.
