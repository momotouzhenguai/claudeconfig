---
name: backend-patterns
description: "Use when designing backend architecture or server-side service layers. Prefer clean boundaries, repository/service separation, explicit middleware, measured query optimization, and simple caching or async behavior."
---

# Linus Backend Patterns

Use this skill for backend architecture and server-side application structure.

## Core rules

- separate transport, business logic, and data access
- keep repository interfaces small and obvious
- solve N+1 and query waste before adding caches
- use middleware for cross-cutting request concerns
- keep async and retry behavior explicit

## Prefer

- resource-oriented handlers
- service layers with clear orchestration
- batch fetches over repeated lookups
- selective columns over `SELECT *`
- cache invalidation that matches the write path

## Avoid

- huge “god” services
- implicit side effects in middleware
- hidden transactional behavior
- unnecessary abstraction for one implementation

## Guidance

- Measure or reason about hotspots before optimizing.
- Make error handling and ownership boundaries visible.
- Use `security` for auth, input validation, and external calls.
