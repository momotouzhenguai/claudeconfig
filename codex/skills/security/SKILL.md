---
name: security
description: "Use when the work touches authentication, authorization, user input, secrets, file handling, database queries, or external APIs. Focus on real security failures, not imaginary ones."
---

# Linus Security

Use this skill for security-sensitive code.

## Checklist

- no hardcoded secrets
- validate user input at boundaries
- parameterize queries
- sanitize untrusted HTML
- enforce authorization before sensitive actions
- avoid leaking sensitive details in errors

## Guidance

- Prioritize real issues: auth bypass, injection, path traversal, secret leakage, unsafe defaults.
- For risky changes, use `security_reviewer`.
- Block completion on critical issues instead of downgrading the warning.
