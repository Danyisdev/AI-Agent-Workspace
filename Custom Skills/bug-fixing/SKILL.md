---
name: bug-fixing
description: Diagnose and fix existing software defects with minimal changes. Use when investigating exceptions, incorrect behavior, API errors, database problems, or frontend bugs.
---

# Bug Fixing

## Objective

Find the root cause and implement the smallest reliable fix.

## Procedure

1. Reproduce or understand the reported problem.
2. Inspect the error message, logs, stack trace, and relevant code.
3. Trace the execution path.
4. Identify the actual root cause.
5. Inspect similar implementations.
6. Determine the smallest affected code changes.
7. Implement the fix.
8. Run relevant tests or verification.

## Rules

- Fix the root cause, not just the visible symptom.
- Do not rewrite working modules.
- Do not refactor unrelated code.
- Do not add abstractions for isolated problems.
- Do not change public API contracts unnecessarily.
- Do not suppress errors just to make the error disappear.
- Preserve existing behavior outside the bug scope.

## Completion Report

Provide:
- Root cause.
- Files modified.
- What changed.
- Verification performed.
- Remaining risks or limitations.