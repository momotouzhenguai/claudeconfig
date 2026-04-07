---
name: e2e-testing
description: "Use when building or stabilizing end-to-end tests. Prefer small critical-user-flow coverage, stable selectors, explicit waits, artifact capture on failure, and quarantine for known flaky tests."
---

# Linus E2E Testing

Use this skill for browser-level or cross-system behavior checks.

## Core rules

- test critical user flows, not every pixel
- use stable selectors and page objects only when they reduce duplication
- wait on real conditions, not arbitrary sleeps
- capture screenshots, traces, or videos on failure
- isolate flaky tests instead of pretending they are stable

## Prefer

- focused happy-path and failure-path flows
- explicit response or state waits
- retries only for known environmental instability
- CI artifacts that make failures debuggable

## Avoid

- giant scenario tests that hide the actual failure
- broad sleeps instead of proper synchronization
- unstable selectors tied to presentation details
- letting flaky tests block the whole suite without quarantine

## Guidance

- E2E tests are expensive; keep them few and valuable.
- Use them to prove integration boundaries and user-visible behavior.
- Pair with `verify` when wrapping up major UI or workflow changes.
