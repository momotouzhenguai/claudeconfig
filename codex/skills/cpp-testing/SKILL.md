---
name: cpp-testing
description: "Use when designing or maintaining broader C++ test infrastructure. Prefer focused GoogleTest coverage, deterministic fixtures, sanitizer-backed debugging, clear CTest integration, and narrow failure isolation."
---

# Linus C++ Testing

Use this skill for C++ test strategy and infrastructure.

## Core rules

- keep tests deterministic and isolated
- make fixture setup explicit
- use mocks for interaction boundaries, not everything
- wire tests cleanly into CMake and CTest
- use sanitizers when the failure smells like memory or race trouble

## Prefer

- focused unit and integration boundaries
- target-scoped test builds
- filtered reruns for failures
- coverage only when the toolchain supports it cleanly

## Avoid

- giant shared fixtures with hidden state
- test suites that require special manual sequencing
- masking flaky behavior instead of isolating it
- global compile flags that distort the whole build for one test need

## Guidance

- `cpp-test` is for the local TDD loop.
- This skill is for larger C++ test design, debugging, and upkeep.
