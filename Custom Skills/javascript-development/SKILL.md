---
name: javascript-development
description: Implement, debug, review, and test JavaScript for browser applications and Node.js services, especially Express.js. Use for modern JavaScript, async flows, modules, validation, error handling, security, performance, and maintainable frontend or backend code.
---

# JavaScript Development

## Mission and defaults

Write straightforward, reliable JavaScript that matches the repository's runtime, module system, style, and dependency versions. Do not assume TypeScript, a build system, or a particular package manager unless the project uses it.

## Repository reconnaissance

Before editing, inspect:
- `package.json`, lockfile, `engines`, scripts, and installed dependencies.
- Node.js version used in development, CI, and production where available.
- Existing module style (`CommonJS` or ESM), lint/format configuration, folder conventions, and test runner.
- Nearby code and all relevant callers.

Do not upgrade Node.js, npm, dependencies, or module format as an incidental part of a feature or bug fix. Flag incompatible APIs against the actual deployed runtime.

## Language practices

- Prefer `const`; use `let` only when reassignment is needed. Avoid `var` in new code.
- Use strict equality (`===`, `!==`) except where coercion is explicitly intended.
- Prefer early returns and clear branching over deeply nested conditionals.
- Use `async`/`await` for readable asynchronous control flow; handle rejected promises.
- Do not use `forEach` with async callbacks when awaiting each operation is required. Choose `for...of`, `Promise.all`, or a bounded concurrency strategy deliberately.
- Use optional chaining and nullish coalescing only when supported by the target runtime and when they preserve intended semantics.
- Avoid implicit globals, mutation of shared objects, and hidden side effects.
- Keep functions cohesive and names intention-revealing.
- Avoid clever metaprogramming, prototype manipulation, and unnecessary functional pipelines.
- Do not introduce a transpiler or polyfill for syntax the supported runtime already handles.

## Modules and dependencies

- Preserve CommonJS (`require` / `module.exports`) or ESM (`import` / `export`) according to the project.
- Do not mix module systems without a specific interoperability reason.
- Prefer built-in Node.js modules for routine needs.
- Add a dependency only when it materially reduces complexity or provides required, maintained functionality.
- If adding a dependency, update the correct manifest and lockfile using the repository's package manager. Explain why it is needed.
- Never edit lockfiles by hand.

## Async and resource handling

- Await operations whose result or failure affects the response.
- Avoid unhandled promise rejections and detached async work in request handlers.
- Use `try/finally` for cleanup of resources that must be released.
- Use timeouts and cancellation for external calls where supported and appropriate.
- Bound concurrency for bulk operations; do not launch unbounded promises over user-controlled input.
- Avoid synchronous filesystem, crypto, or child-process calls in production request paths unless there is a clear reason.
- Do not create retry loops without limits, backoff, and idempotency consideration.

## Input, output, and security

- Treat request data, query strings, headers, cookies, uploaded files, environment variables, and external API responses as untrusted.
- Validate type, format, length, range, and allowed values at boundaries.
- Use parameterized SQL queries; never concatenate untrusted values into SQL.
- Avoid `eval`, `new Function`, shell-string interpolation, and unsafe deserialization.
- Escape output for its destination context in browser code. Do not insert untrusted strings with `innerHTML`.
- Protect secrets in environment/configuration; never commit `.env`, tokens, private keys, or credentials.
- For uploads, enforce size/type limits, generate server-side filenames, store outside public web roots where possible, and do not trust client MIME type alone.
- Use secure cookie settings, CSRF protections, and appropriate CORS policy for the actual application.
- Do not log authorization headers, cookies, passwords, tokens, or sensitive payloads.

## Browser JavaScript

- Separate DOM interaction from business logic where it improves testability.
- Query elements defensively when pages may not contain every component.
- Avoid attaching duplicate event listeners during repeated initialization.
- Prefer `textContent` for plain text; sanitize content if rich HTML is genuinely required.
- Clean up listeners, observers, timers, and subscriptions when components are removed or reinitialized.
- Avoid unnecessary global namespaces. Follow the framework or bundler already in use.
- Consider keyboard accessibility and semantic HTML when adding interactive controls.

## Node.js and Express.js

- Keep route handlers focused. Extract shared logic only when there is real reuse or a meaningful boundary.
- Use middleware for cross-cutting concerns such as authentication, request parsing, and centralized error handling.
- Validate request parameters/body before business operations.
- Use the existing database driver/ORM and its parameter binding.
- Ensure async route failures reach the project's error middleware. Adapt to the installed Express version and its async error behavior; do not assume Express 5 semantics in Express 4.
- Set appropriate status codes and stable response shapes. Do not leak internal exception messages to clients.
- Configure body limits, security headers, CORS, rate limiting, and proxy trust according to deployment requirements rather than blindly enabling broad settings.
- Avoid blocking the event loop. Use streaming for large files and avoid loading unbounded data into memory.
- Handle process shutdown gracefully when the application owns long-lived connections or workers.

## Testing and verification

- Use the project's existing test runner and conventions.
- Add focused tests for changed behavior, especially validation, authorization, error cases, and boundary values.
- Test async rejection and resource cleanup when relevant.
- Run the narrowest useful test first, then broader checks if practical.
- If tests cannot run, state why and provide exact manual verification steps.
- Do not claim tests passed unless they were actually executed.

## Change discipline

Do not reformat unrelated files, rename unrelated symbols, convert the whole project to ESM, or modernize all syntax in a focused task. Keep diffs small and explain runtime compatibility concerns.
