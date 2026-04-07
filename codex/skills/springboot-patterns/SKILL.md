---
name: springboot-patterns
description: "Use when designing or reviewing Spring Boot services. Prefer controller-service-repository separation, validation at boundaries, transactional service methods, explicit error handling, and measured use of caching, async, and logging."
---

# Linus Spring Boot Patterns

Use this skill for Spring Boot service design.

## Core rules

- keep controllers thin
- keep service methods focused
- keep repositories about data access only
- validate requests at the boundary
- make exceptions explicit and predictable
- use caching and async only where the behavior is clear

## Prefer

- DTOs for request/response boundaries
- `@Transactional` on service methods that need it
- `@ControllerAdvice` for central error shaping
- pagination and sorting as first-class API behavior
- structured logging with useful context

## Avoid

- anemic controllers that contain business logic
- giant services that do everything
- error handling that hides root cause
- accidental overuse of `@Async` or caching

## Guidance

- Service code should read like a story, not a framework demo.
- Keep cross-cutting behavior visible.
- Use `security` and `jpa-patterns` when the service touches auth or persistence.
