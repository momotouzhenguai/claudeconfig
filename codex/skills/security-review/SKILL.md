---
name: security-review
description: "Use when performing a focused security audit. Review secrets, input validation, injection risks, auth boundaries, file handling, and sensitive data flows, then report concrete findings by severity."
---

# Linus Security Review

Use this skill for review-first security work.

## Review order

1. Secrets and credential handling
2. Input validation and injection surfaces
3. Authentication and authorization boundaries
4. File upload, path, and command execution paths
5. Sensitive data storage, transport, and logging

## Output

- critical findings
- high findings
- medium findings
- residual risks
- missing tests or missing verification

## Guidance

- Do not report vague “security concerns” without a concrete failure mode.
- A real exploit path matters more than stylistic purity.
- Pair with `security` for secure implementation guidance and `security_reviewer` for a dedicated audit pass.
