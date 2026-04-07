---
name: docker-patterns
description: "Use when designing Dockerfiles or Compose setups. Prefer dev/prod separation, minimal images, non-root execution, explicit network boundaries, volume strategy clarity, and sane local developer workflows."
---

# Linus Docker Patterns

Use this skill for Docker and Compose design.

## Core rules

- separate dev and production stages
- keep production images small and boring
- run as non-root
- keep secrets out of layers
- expose only what is needed
- make local development convenient without polluting production

## Prefer

- multi-stage builds
- named volumes for persistent data
- bind mounts only for development
- health checks for service readiness
- explicit network segmentation when services differ in trust

## Avoid

- `latest` tags
- long-lived containers with hidden state
- publishing internal services unnecessarily
- overloading one Compose file with every environment

## Guidance

- Dockerfiles should be easy to read and hard to misuse.
- Compose should make the common developer path simple.
- Use `security` for secrets, privileges, and exposed surfaces.
