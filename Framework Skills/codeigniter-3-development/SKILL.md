---
name: codeigniter-3-development
description: Develop, debug, review, and maintain CodeIgniter 3 applications using the conventions and runtime constraints of the current project. Use for CI3 controllers, models, libraries, helpers, hooks, views, routing, configuration, sessions, validation, uploads, and framework-specific PHP 8 compatibility.
---

# CodeIgniter 3 Development

Apply CodeIgniter 3-specific guidance while preserving the current application's conventions and compatibility. Project instructions and established business rules take priority.

## Inspect before changing

Confirm the project's actual environment and patterns:

- CI3 and PHP versions.
- Entry point, environment selection, configuration, and routes.
- Base controllers, custom core classes, autoloaded resources, hooks, and helpers.
- Controller, model, library, view, and asset conventions near the change.
- Session, authentication, authorization, CSRF, validation, and error-response behavior.
- Database driver, query style, transaction conventions, and schema-management process.
- Test, lint, build, and deployment commands that actually exist.

Do not import Laravel or Symfony architecture into CI3. Reuse existing CI3 extensions and application components before adding layers.

## Framework boundaries

### Controllers

- Coordinate HTTP input, authorization, validation, model/library calls, and response selection.
- Keep persistence in models or the project's established data layer.
- Use the project's response conventions for HTML, redirects, AJAX, and JSON.
- Restrict actions to intended HTTP methods when the application supports method checks.
- Avoid changing response envelopes, redirects, flash messages, or status behavior without checking callers.

### Models

- Keep queries and persistence logic consistent with nearby models.
- Use Query Builder or bound queries for external values; never concatenate untrusted input into SQL.
- Return the data shapes expected by existing callers.
- Do not introduce repository or service layers unless they solve demonstrated complexity and fit the project.

### Libraries and helpers

- Use libraries for reusable stateful integrations or domain behavior that does not belong in a controller/model.
- Use helpers for small, stateless functions consistent with existing helper organization.
- Avoid adding global helpers for one call site.
- Load dependencies using the project's established autoload or explicit-loading pattern.

### Views and frontend assets

- Keep business and database logic out of views.
- Escape untrusted output with the context-appropriate existing helper or encoding function.
- Preserve the project's template, asset, JavaScript, and form conventions.
- Do not introduce a frontend framework or asset pipeline for a narrow change.

## Input and validation

- Treat URI segments, query parameters, form data, JSON, files, headers, and session-derived identifiers as untrusted.
- Use CI input and validation facilities consistent with the installed CI3 version and application.
- Define allowlisted fields and validate type, length, format, range, and cross-field rules.
- Recheck authorization server-side for every protected record; hidden fields and client-side checks are not authorization.
- Preserve submitted values and existing validation-message behavior for form failures.

For APIs, also use the `api-development` skill. Follow the application's existing HTTP and error contract.

## Sessions, authentication, and CSRF

- Follow the configured CI3 session driver and existing login/session lifecycle.
- Regenerate session identifiers at appropriate authentication boundaries using the application's established behavior.
- Do not store unnecessary sensitive data in sessions, flashdata, logs, or responses.
- Keep CSRF enabled where expected. For AJAX, use the project's token transport and refresh pattern rather than disabling protection.
- Distinguish authentication, role checks, ownership, tenant boundaries, and action-specific authorization.

## File uploads

- Use the configured CI upload facilities or the project's existing wrapper.
- Validate size, extension, MIME/content, filename handling, destination, and access policy.
- Generate server-controlled names where practical and prevent path traversal or executable uploads.
- Clean up partial files when a later operation fails.
- Do not expose private uploads from a public directory without an explicit access design.

## Database work

Use the `database-engineering` skill for schema design, migrations, indexing, transaction analysis, and complex SQL. Within CI3:

- Use the configured database connection and driver-compatible APIs.
- Wrap multi-write invariants in transactions and check transaction status.
- Avoid holding transactions open across remote network calls.
- Preserve affected-row, insert-ID, null, and result-shape semantics expected by callers.
- Use the project's existing migration or SQL deployment mechanism; do not assume CI migrations are enabled.

## PHP compatibility

- Match the project's configured PHP version, not a presumed global version.
- Check custom core classes and older dependencies for PHP 8.x signature, dynamic-property, type, and deprecation issues before modernizing call sites.
- Avoid strict types, enums, attributes, typed properties, or newer syntax unless the project already supports them and the change benefits from them.
- Do not edit the CI3 `system/` directory; extend framework behavior through application mechanisms.

## Error handling and logging

- Use existing exception, `show_error`, logging, redirect, or JSON error patterns.
- Do not expose stack traces, SQL errors, paths, credentials, or internal identifiers to clients.
- Log enough context to diagnose failures without logging passwords, tokens, private files, or sensitive payloads.
- Do not silently swallow failures. Preserve expected cleanup and transaction rollback behavior.

## Focused workflow

1. Trace the request through routes, controller, model/library, view/response, and frontend caller as applicable.
2. Identify compatibility and business-rule constraints.
3. Make the smallest change that follows nearby CI3 patterns.
4. Add or update tests when a practical project harness exists; otherwise use proportionate focused verification.
5. Run relevant PHP syntax checks and existing test/build commands.
6. Report modified files, observed behavior, commands run, and unverified risks.

Use the focused Skills for cross-cutting detail:

- `api-development` for HTTP API contracts and integrations.
- `database-engineering` for database design and operational safety.
- `safe-refactoring` for behavior-preserving restructuring.
- `technical-documentation` for project documentation.
- `systematic-debugging` for nontrivial failures.

## Completion checklist

- Existing CI3 architecture and response behavior remain compatible.
- Input validation and record-level authorization are enforced server-side.
- Queries are safely parameterized.
- Sessions, CSRF, uploads, and sensitive output remain secure where affected.
- No framework core files or unrelated application files were changed.
- Relevant checks were run and their actual results are reported.