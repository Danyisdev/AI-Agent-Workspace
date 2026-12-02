---
name: test-driven-development
description: Develop behavior with a focused test-first loop when automated tests are practical and valuable. Use for testable features, regressions, business rules, parsers, APIs, and refactoring with meaningful behavior risk. Adapt to the project's existing test strategy and use proportionate verification when a test harness is unavailable.
---

# Test-Driven Development

Use tests to define behavior and reduce regression risk. Match the method to the project and the change rather than imposing a new test architecture.

## Start with project context

Before writing a test:

1. Inspect the existing test framework, commands, naming, fixtures, and nearby examples.
2. Identify the observable behavior and regression risk.
3. Choose the narrowest test level that can prove the behavior reliably.
4. Confirm the test can run in the available environment.

Do not add a test dependency or framework unless the benefit justifies it and the user approves the dependency change.

## Test-first loop

When automated testing is practical:

1. **Red:** Add one focused test for the desired behavior and run it. Confirm it fails for the expected reason, not because of setup or syntax errors.
2. **Green:** Implement the smallest production change that satisfies the behavior.
3. **Verify:** Run the focused test and relevant neighboring tests.
4. **Refactor:** Improve structure only if it makes the code clearer, then rerun the tests.
5. Repeat for the next meaningful behavior or edge case.

For a regression, prefer a test that fails on the original defect and passes after the fix.

## Proportional coverage

Prioritize tests for:

- Business rules and state transitions.
- Security and authorization boundaries.
- Input validation and error behavior.
- Data writes, transactions, and migrations.
- Public API contracts and compatibility.
- Bugs likely to recur.
- Shared code with a broad blast radius.

Avoid low-value tests that merely mirror implementation details, assert framework behavior, or require brittle mocks without protecting meaningful behavior.

## Legacy and constrained projects

If no suitable automated harness exists:

- Do not create a large testing infrastructure for a narrow change without justification.
- Use the strongest available checks: syntax validation, focused scripts, existing manual flows, database rollback checks, or reproducible requests.
- Document exactly what was verified and what remains untested.
- Recommend a missing regression test when the risk warrants future test infrastructure, without claiming it was run.

## Test quality

- Test observable behavior through stable interfaces.
- Keep setup explicit and local where practical.
- Use descriptive names that identify the condition and expected result.
- Control time, randomness, network access, and external services.
- Mock external boundaries when needed; avoid mocking the unit's own behavior.
- Ensure failure output explains what broke.
- Keep tests deterministic and independent.

For deeper test-design guidance, read [writing-good-tests.md](writing-good-tests.md) only when needed.

## Completion

Report the tests added or changed, commands run, relevant results, and any unverified behavior. Never claim a test passed without fresh command output.