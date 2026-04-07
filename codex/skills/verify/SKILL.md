---
name: verify
description: "Use before completion or handoff. Verify the smallest relevant build, lint, type, test, and diff checks that prove the change is correct, then report what was and was not verified."
---

# Linus Verify

Use this skill before declaring work complete.

## Verification order

1. Run the smallest relevant validation first.
2. Expand only if confidence is still low.
3. Stop and report if a blocking failure appears.

## Report

- what was run
- what passed
- what failed
- what could not be run
- remaining risk

## Guidance

- For test-related work, run the relevant tests proactively.
- For non-test work in interactive mode, avoid broad expensive checks unless needed.
- Do not hide missing verification.
