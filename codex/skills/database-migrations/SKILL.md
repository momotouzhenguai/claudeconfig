---
name: database-migrations
description: "Use when designing or reviewing schema migrations. Prefer forward-only, reversible-by-follow-up, zero-downtime migrations with explicit backfills, concurrent indexing, and production-safe rollout steps."
---

# Linus Database Migrations

Use this skill for migration planning and review.

## Core rules

- every schema change needs a migration
- never edit already-deployed migrations
- separate schema changes from data backfills
- assume production scale, not toy data
- prefer forward-only rollout with follow-up cleanup migrations

## Prefer

- expand-contract migration sequences
- nullable or defaulted columns first
- concurrent or online index creation
- batch backfills with progress tracking
- explicit rollback or recovery notes

## Avoid

- long table locks
- mixing DDL and DML unless there is a strong reason
- production reliance on auto-DDL
- destructive schema edits without a rollout plan

## Guidance

- Migration safety is more important than convenience.
- Use the tool-specific workflow only as a thin wrapper around the safety rules.
- Pair with `backend-patterns` when migration changes affect data access paths.
