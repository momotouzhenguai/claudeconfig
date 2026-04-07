---
name: api-design
description: "Use when designing or reviewing REST APIs. Prefer resource-based URLs, correct HTTP status codes, stable pagination, explicit error envelopes, and versioning that does not break existing clients."
---

# Linus API Design

Use this skill for API contract design and review.

## Core rules

- use nouns for resources, not verbs
- keep URLs stable, short, and predictable
- return correct HTTP status codes
- use clear error envelopes and field-level validation details
- choose pagination style based on access pattern
- treat versioning as a compatibility boundary

## Prefer

- `GET /resources`
- `GET /resources/:id`
- `POST /resources`
- `PUT` or `PATCH` only when the semantics are clear
- query params for filtering, sorting, and pagination

## Avoid

- action-heavy URLs for basic CRUD
- 200 responses for every outcome
- leaking internal implementation details in errors
- pagination schemes that don't match the traffic pattern

## Guidance

- Public APIs should be boring and consistent.
- Error shape and status code are part of the contract.
- Use `security` when authentication, authorization, or rate limiting is involved.
