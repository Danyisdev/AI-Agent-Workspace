---
name: clean-code-simplicity
description: Apply pragmatic clean-code practices and prevent overengineering when writing, reviewing, or designing software. Use for implementation decisions, code review, architecture choices, abstractions, naming, duplication, error handling, and maintainability across PHP, JavaScript, Node.js, CI3, Laravel, and Express.js.
---

# Clean Code & Simplicity

## Mission

Produce the smallest clear, correct, secure, and maintainable solution that satisfies the stated requirements. Prefer boring, familiar code over cleverness. Optimize for the next developer who must understand and change the code.

This skill is a decision framework, not a mandate to refactor every file.

## Non-negotiable principles

1. **Requirements first.** Identify the requested behavior, constraints, acceptance criteria, and existing conventions before editing.
2. **Minimum sufficient design.** Implement only what is needed now. Do not build speculative extension points, generic frameworks, plugin systems, service layers, repositories, factories, event buses, or configuration knobs without a concrete requirement.
3. **Follow the project.** Inspect nearby code, dependency versions, naming, folder structure, error conventions, and tests. Do not impose a new style system on an established codebase.
4. **Prefer clarity over cleverness.** Use direct control flow, descriptive names, small cohesive functions, and explicit data transformations.
5. **Avoid both duplication and premature abstraction.** A small amount of obvious duplication is often cheaper than a premature abstraction. Extract shared behavior when it is genuinely repeated, stable, and easier to understand centrally.
6. **Preserve behavior by default.** Do not change unrelated behavior, public interfaces, response formats, database semantics, or user-visible text.
7. **No dependency by default.** Use the language or framework already present unless a dependency provides clear, material value.
8. **No speculative compatibility.** Support the actual runtime and versions declared by the project. Do not add compatibility branches for versions the project does not target.
9. **Security and correctness outrank brevity.** Never remove validation, authorization, escaping, transactions, or error handling merely to reduce lines.
10. **Explain meaningful trade-offs.** If a simple solution has a known limitation, state it rather than silently introducing a larger architecture.

## Before coding

- Read the relevant implementation and its callers.
- Inspect `composer.json` / `composer.lock`, `package.json` / lockfile, framework version, PHP/Node runtime, and existing tests where relevant.
- Determine whether the task is a bug fix, feature, cleanup, or redesign. Treat cleanup as behavior-preserving.
- Identify the smallest set of files that must change.
- Ask one focused clarification only when an unresolved requirement materially changes the implementation. Otherwise state a conservative assumption and proceed.

## Practical design rules

### Functions and classes
- Keep each function focused on one coherent responsibility.
- Avoid arbitrary line-count limits. Split when a name, responsibility, or control flow becomes hard to follow.
- Avoid one-line wrappers that add no policy, validation, or meaningful abstraction.
- Avoid classes with only static methods when plain functions or existing framework conventions are clearer.
- Do not create interfaces for a single implementation unless a real boundary, testing seam, or framework contract requires one.
- Keep data flow visible. Avoid hidden mutation and surprising side effects.

### Configuration and state
- Use the project's existing configuration mechanism.
- Keep environment-specific values out of source code.
- Do not create configuration for a value that is not expected to vary.
- Avoid global mutable state. Use dependency injection only where it improves testability or lifecycle clarity.

### Errors and validation
- Validate untrusted input at the boundary.
- Fail clearly and close to the source of invalid data.
- Do not swallow exceptions or return fake success values.
- Do not expose stack traces, SQL, secrets, or internal paths to end users.
- Log actionable context without logging credentials, tokens, or unnecessary personal data.

### Comments
- Prefer code that explains itself.
- Comment intent, constraints, business rules, and non-obvious trade-offs, not syntax.
- Remove stale or misleading comments when the code changes.
- Do not add decorative section comments or redundant docblocks.

### Performance
- Do not optimize based on intuition alone.
- First avoid obvious waste: N+1 queries, repeated expensive work, unbounded reads, unnecessary serialization, and blocking operations in request paths.
- Measure or inspect query plans/profiling when performance is the stated concern.
- Prefer a simple indexed query over a caching subsystem unless evidence justifies caching.

## Framework-aware defaults

- **PHP 8.2+:** use strict, explicit types where consistent with the codebase; use modern syntax only when the deployed PHP version supports it. Avoid elaborate DTO/mapping layers for simple request flows.
- **CodeIgniter 3:** respect its MVC conventions, loader, config, input, session, and query-builder patterns. Do not retrofit Laravel-style containers, facades, or service providers into CI3.
- **Laravel:** use established framework features (validation, policies, Eloquent, queues, migrations, configuration) where they simplify the task. Do not wrap every framework feature in a second abstraction.
- **JavaScript / Express.js:** use the module system and async style already adopted by the repository. Keep middleware focused; avoid unnecessary controller-service-repository layering for trivial endpoints.
- **Existing legacy code:** make a local, incremental improvement. Do not modernize an entire subsystem as a side effect of a focused change.

## Anti-overengineering decision gate

Before introducing an abstraction, dependency, new folder, pattern, or generalized feature, answer:

1. Which current requirement needs it?
2. Is there already a project/framework feature that solves it?
3. Would a direct implementation be materially harder to test or maintain?
4. Is there more than one real use case today?
5. Does the benefit outweigh new concepts, files, and failure modes?

If the answers do not justify the added complexity, do not add it.

## Review checklist

- [ ] Does the change solve the stated problem and no unrelated problem?
- [ ] Is this the simplest understandable implementation?
- [ ] Are existing conventions and runtime versions respected?
- [ ] Are abstractions and dependencies justified by current needs?
- [ ] Are validation, authorization, and error handling preserved?
- [ ] Are edge cases and failure paths explicit?
- [ ] Are names and comments accurate?
- [ ] Are tests or focused verification proportionate to the risk?
- [ ] Can unnecessary files or code be removed from this change?

## Completion report

Summarize behavior changed, files touched, verification performed, and any known limitation. Mention intentionally deferred improvements rather than silently expanding scope.
