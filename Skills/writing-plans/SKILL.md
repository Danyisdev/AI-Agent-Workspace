---
name: writing-plans
description: Create an implementation plan for a multi-step, cross-cutting, risky, or explicitly requested change. Use after requirements are sufficiently clear and before implementation when sequencing, interfaces, migrations, or verification need to be recorded. Skip formal plans for small, direct tasks.
---

# Writing Plans

Produce a concise implementation plan that another developer can execute without rediscovering important decisions.

## Decide whether a plan is needed

Write a formal plan when the user requests one or when the work involves several dependent components, compatibility concerns, data migration, staged rollout, substantial risk, or coordination across contributors.

For a small and direct change, keep the plan in the conversation as a short checklist and proceed. Do not create documentation merely to satisfy this skill.

## Gather context

Before planning:

1. Read applicable project instructions and documentation.
2. Inspect the relevant implementation, tests, configuration, and dependency versions.
3. Identify existing patterns and reusable components.
4. Resolve decisions that would materially change scope or behavior.
5. Record assumptions that cannot be verified.

## Plan content

A useful plan includes:

- Goal and observable outcome.
- Scope and explicit non-goals when ambiguity exists.
- Affected files or components, using confirmed paths.
- Ordered implementation steps with dependencies between them.
- Public interfaces, schemas, routes, or contracts that change.
- Backward-compatibility and migration considerations.
- Security, error-handling, and rollback concerns where relevant.
- Focused test and verification commands.
- Remaining risks or decisions.

Do not include full function bodies or speculative abstractions. Include signatures, data shapes, or examples only when they settle an otherwise ambiguous contract.

## Task structure

Each task should state:

1. **Outcome:** the behavior or artifact produced.
2. **Location:** the confirmed files or modules involved.
3. **Implementation:** the decisions the implementer must follow.
4. **Verification:** the test or command and what success means.

Keep tightly coupled changes together. Split tasks when they can be implemented or verified independently.

## Plan location

Use the project's existing planning or documentation convention. If none exists and the user requested a saved plan, choose a simple descriptive Markdown path and state it. Do not assume a tool-specific planning directory, worktree workflow, subagent system, or mandatory execution method.

## Self-review

Before presenting the plan, verify:

- Every requirement maps to a task.
- File paths and named interfaces exist or are explicitly marked as new.
- Steps are ordered and do not depend on undeclared work.
- Tests cover the important failure modes and contracts.
- The plan preserves existing architecture unless a justified change is explicit.
- The plan is shorter than the implementation detail it coordinates.

Report unresolved questions plainly. If the plan is ready and implementation was requested, proceed unless the user asked for plan-only work or an unresolved high-impact decision requires confirmation.