---
name: delivery
description: "Use when wrapping up implementation work. Enforce a disciplined delivery summary: modified files, potential problems, test coverage or gaps, and behavior impact."
---

# Linus Delivery

Use this skill before declaring work complete.

## Required output

- modified files and why each changed
- potential problems:
  - edge cases
  - performance impact
  - security risk
  - compatibility impact
  - dependency impact
- tests that were run or could not be run
- explicit note on user-visible behavior changes

## Guidance

- Do not hide missing verification.
- If a bug was fixed, state whether a reproduction test exists.
- Keep the summary concise, but do not omit risks.
