---
name: jpa-patterns
description: "Use when designing or reviewing JPA/Hibernate data access. Prefer lean entities, deliberate relationships, fetch planning, projection-based reads, transaction boundaries, and migration-safe schema changes."
---

# Linus JPA Patterns

Use this skill for JPA and Hibernate modeling.

## Core rules

- keep entities small and behavior-light
- prefer lazy loading by default
- fetch explicitly when the query needs it
- use projections for read-heavy paths
- keep transactions short and clear
- create indexes for actual query shapes

## Prefer

- `JOIN FETCH` or projection queries for read paths
- `@Transactional(readOnly = true)` for pure reads
- batched writes when bulk inserts or updates are needed
- Flyway or Liquibase for schema evolution
- Testcontainers or realistic integration tests for persistence behavior

## Avoid

- `EAGER` as a default
- `select *` thinking
- long transactions that mix unrelated work
- letting ORM magic hide performance costs

## Guidance

- N+1 is a design smell, not an optimization footnote.
- Schema and query design belong together.
- Use `database-migrations` when schema changes are involved.
