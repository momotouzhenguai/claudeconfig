---
name: java-standards
description: "Use when writing or reviewing Java service code. Prefer immutability, clear naming, narrow exceptions, simple package structure, disciplined Optional usage, and direct code over ceremony."
---

# Linus Java Standards

Use this skill for Java coding standards in service-style codebases.

## Core rules

- clear names over framework ceremony
- default to immutability
- use specific exceptions with context
- keep package layout predictable
- use `Optional` at boundaries, not everywhere
- keep methods short and focused

## Prefer

- records and final fields when they fit
- explicit DTOs over loose maps
- bean validation at boundaries
- short stream pipelines for transformations
- constructor injection and visible dependencies

## Avoid

- deep inheritance trees
- giant service classes
- broad `catch (Exception e)`
- static mutable state
- overly clever stream chains that hide intent

## Guidance

- A plain readable service is better than annotation-heavy magic.
- Use streams for transformations, not for showing off.
- Pair with `review` and `security` for risky service code.
