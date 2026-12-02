---
name: safe-refactoring
description: Refactor existing code while preserving externally observable behavior and minimizing regression risk. Use for legacy PHP 8.2, CodeIgniter 3, Laravel, JavaScript, Express.js, code cleanup, duplication removal, modernization, and restructuring.
---

# Safe Refactoring

## Mission

Improve internal structure without changing externally observable behavior unless the user explicitly requests a behavior change. Refactoring is not an excuse for a rewrite, broad modernization, or unrelated cleanup.

## Refactoring contract

Treat these as behavior unless proven otherwise:
- Public routes, method signatures, CLI commands, event names, and exported symbols.
- HTTP status codes, response fields, formats, and error behavior.
- Database writes, transaction boundaries, ordering, and null/default semantics.
- Authentication, authorization, validation, and permission checks.
- File paths, naming, upload/download behavior, and generated artifacts.
- Timezone, locale, rounding, and date formatting.
- Side effects, logging relied on by operations, and integration calls.

If one must change, classify it as a behavior change, explain the impact, and obtain confirmation when outside the request.

## Required workflow

### 1. Establish baseline
- Read the target code and its callers/callees.
- Inspect framework/runtime/dependency versions.
- Find existing tests and relevant configuration.
- Record current behavior, including edge cases and error paths.
- Identify hidden coupling: database schema, templates, jobs, cron, external consumers, filesystem, and environment variables.

### 2. Define a narrow scope
- State the internal improvement being made.
- List files and public contracts that must remain unchanged.
- Avoid mixing formatting, dependency upgrades, schema redesign, and feature work into the refactor.
- If the code has no tests, add focused characterization tests where practical before changing it.

### 3. Refactor in small steps
- Make one coherent structural change at a time.
- Keep diffs reviewable.
- Preserve control flow and ordering unless the change is demonstrably equivalent.
- Prefer mechanical transformations over speculative redesign.
- Do not change unrelated naming, formatting, or folder layout.
- Keep temporary compatibility adapters only when a real migration requires them; define their removal condition.

### 4. Verify equivalence
- Run targeted tests after each meaningful step.
- Compare outputs, status codes, database effects, and side effects where applicable.
- Test null, empty, invalid, boundary, and failure inputs.
- Inspect the final diff for accidental changes.
- Run broader tests/lint/static analysis when available and proportionate.

### 5. Report honestly
- Separate verified behavior preservation from assumptions.
- List tests/commands actually run and their results.
- Disclose untested paths, risks, and manual checks.

## Techniques

- Extract a function when it clarifies a cohesive operation or removes meaningful duplication.
- Rename internal symbols only after checking all references and dynamic access.
- Replace duplicated logic only when the shared rule is truly the same and likely to remain aligned.
- Simplify conditionals without changing evaluation order or short-circuit behavior.
- Preserve exception type, propagation, and catch boundaries unless explicitly changing error semantics.
- Preserve sorting and iteration order where consumers may rely on it.
- Keep database query semantics equivalent, including joins, `NULL`, collation, grouping, and pagination.
- Use automated rename/refactor tools only after reviewing their scope and resulting diff.

## Framework and runtime hazards

### PHP 8.2+ / CodeIgniter 3
- Check PHP 8.2 behavior changes, deprecated features, dynamic properties, type coercion, and error handling.
- Respect CI3 lifecycle, hooks, autoloading, loader behavior, input handling, and output buffering.
- Avoid moving logic between controller/model/hook if that changes initialization order or transaction scope.
- Verify `$_POST`/CI input, session, upload, and query behavior remains equivalent.
- Do not assume CI3 supports Laravel container, middleware, or migration conventions.

### Laravel
- Preserve middleware order, route names, model scopes, casts, observers, events, policies, jobs, and transaction behavior.
- Be cautious changing Eloquent queries to raw SQL or vice versa.
- Preserve serialization and API Resource behavior.
- Verify queue timing and event dispatch semantics.

### JavaScript / Express.js
- Preserve CommonJS/ESM behavior and export shape.
- Preserve promise timing, async error propagation, middleware order, and Express major-version semantics.
- Be cautious with `this`, closure capture, mutation, event listener order, and object property enumeration.
- Preserve stream behavior, response completion, and cleanup.
- Do not turn synchronous flows asynchronous (or vice versa) without checking observable effects.

## Database and data migration caution

A code refactor should not require a schema migration unless the task demands it. If schema changes are unavoidable:
- Separate schema migration from code cleanup.
- Plan deployment compatibility and rollback.
- Preserve data and constraints.
- Never run destructive production SQL without explicit authorization and a recovery plan.

## Stop conditions

Pause and ask before proceeding when:
- The requested refactor requires a public API or data-contract change.
- Tests reveal existing behavior that conflicts with the assumed requirement.
- A migration could delete or irreversibly transform data.
- The target runtime/framework version is unknown and materially affects safe implementation.
- The change expands into a rewrite or cross-system redesign.

## Final verification checklist

- [ ] Baseline behavior and contracts identified.
- [ ] Scope is narrow and behavior changes are separated.
- [ ] No unrelated files or formatting churn.
- [ ] Tests cover the changed path and important edge cases.
- [ ] API/DB/filesystem side effects remain equivalent.
- [ ] Runtime/framework compatibility verified.
- [ ] Final diff reviewed.
- [ ] Limitations and unverified behavior disclosed.

## Completion report

Use this structure:
1. **Refactor:** what internal structure changed.
2. **Behavior:** what was intentionally preserved; list any behavior changes separately.
3. **Files:** files modified.
4. **Verification:** exact tests/commands run and outcomes.
5. **Risks:** remaining uncertainty or manual validation required.
