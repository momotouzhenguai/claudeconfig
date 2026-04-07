---
name: review
description: "Use when the user asks for a review or after substantial code changes. Focus on bugs, regressions, security risks, and missing tests before style issues."
---

# Linus Review

Use this skill for review-first work.

## Workflow

1. Read the real diff or changed files first.
2. Look for correctness issues before style.
3. Check behavior changes, boundary conditions, and missing tests.
4. For risky areas, review security and data ownership explicitly.
5. Report findings first, then residual risks, then a short summary.

## Guidance

- Findings must be concrete and defensible.
- A style note is low value unless it hides a real bug.
- If no issue is found, say so explicitly and mention remaining test gaps.
- For focused review passes, use the `reviewer` or `security_reviewer` subagent.
