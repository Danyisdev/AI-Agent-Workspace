---
name: codeigniter-3-development
description: >
  Comprehensive development standards for CodeIgniter 3 applications.
  Use when creating, modifying, debugging, fixing, refactoring,
  reviewing, testing, or documenting CI3 application features,
  APIs, database operations, authentication, file uploads,
  frontend interactions, and integrations.
---

# CodeIgniter 3 Development Skill

## 1. Purpose and Scope

Follow this skill whenever working on a CodeIgniter 3 project.

This skill defines reusable engineering standards for CI3 development.
It does not override project-specific requirements.

### Before Making Changes

1. Read `AGENTS.md`, `CLAUDE.md`, or other applicable project instructions if available.
2. Read relevant documentation under `docs/`.
3. Inspect the existing implementation and identify established patterns.
4. Understand affected controllers, models, libraries, helpers, views, routes, and database tables.
5. Identify dependencies and integration points.
6. Prefer extending existing functionality over introducing new abstractions.

**Priority of instructions:**

1. Explicit user requirements.
2. Project-specific instructions and established business rules.
3. This CI3 development skill.
4. General engineering conventions.

Never assume every CI3 project follows identical conventions.

---

## 2. Runtime and Technology Compatibility

Use the versions and technologies defined by the current project.

Typical environment:

| Component | Default |
|---|---|
| Framework | CodeIgniter 3.x |
| PHP | 8.2 |
| Database | MySQL / MariaDB |
| Dependency manager | Composer, if configured |
| Frontend | Existing project framework |
| JavaScript | Existing project conventions |
| AJAX | Existing project conventions |

### Compatibility Rules

- Maintain compatibility with the project's configured PHP version.
- Do not introduce syntax or APIs unsupported by the target runtime.
- Follow the existing CI3 lifecycle and architecture.
- Do not introduce another frontend framework without justification.
- Do not replace existing libraries without a clear technical reason.
- Avoid unnecessary dependencies.
- Verify dependency compatibility before adding or upgrading packages.

Never assume a project's PHP version, frontend framework, or database version without checking its configuration.

---

## 3. Project Architecture

Follow the existing CI3 directory structure.

Typical responsibilities:

| Component | Responsibility |
|---|---|
| Controllers | HTTP requests and application orchestration |
| Models | Database operations and persistence |
| Libraries | Reusable integrations and application services |
| Helpers | Reusable utility functions |
| Core | Shared controllers and framework extensions |
| Views | Presentation and UI templates |
| Config | Application configuration |
| Hooks | Framework lifecycle extensions |
| Assets | CSS, JavaScript, images, and frontend resources |
| Database | SQL scripts, migrations, and schema definitions |
| Docs | Technical documentation and guides |

### Architecture Principles

- Controllers handle request coordination.
- Models own database persistence.
- Libraries handle reusable integrations and service logic.
- Helpers provide reusable utility functionality.
- Views focus on presentation.
- JavaScript handles frontend interactions.
- Authentication and authorization must remain consistent.
- Keep business logic appropriately separated.
- Avoid unnecessary service and repository layers.

Do not introduce Laravel, Symfony, or other framework architecture into CI3.

### Existing Architecture First

Before introducing new components:

1. Search for an existing implementation.
2. Identify whether it can be extended.
3. Check existing naming conventions.
4. Check dependencies and module relationships.
5. Evaluate whether a new abstraction is genuinely necessary.

Do not create duplicate helpers, libraries, API clients, or authorization mechanisms.

---

## 4. Backend Development Standards

### Controller Responsibilities

Controllers should handle:

- Request validation.
- Authentication and authorization checks.
- HTTP method restrictions.
- Calling models, libraries, and helpers.
- Response formatting.
- Rendering views.
- Exception handling according to project conventions.

Keep controllers readable and appropriately sized.

Avoid:

- Excessive business logic in controllers.
- Direct database persistence logic in views.
- Duplicated validation logic.
- Repeated authorization implementations.
- Unnecessary controller dependencies.

### Input Validation

Every incoming value must be validated and normalized server-side.

Use existing CI3 mechanisms where appropriate:

- CI3 Input Class.
- CI3 Form Validation.
- Explicit allowlists for enums and statuses.
- Query Builder.
- Existing model validation methods.

Never trust:

- Browser-side validation.
- Hidden form fields.
- Client-provided user IDs.
- Client-provided filenames.
- Client-provided authorization roles.
- Client-provided record ownership.
- Client-provided prices or other sensitive business values.

Validate ownership and permissions before accessing or modifying protected resources.

### HTTP Methods

Follow existing application conventions.

Typical responsibilities:

- GET: Read operations.
- POST: Create and update operations.
- PUT: Update operations when supported.
- DELETE: Delete operations when supported.

Mutations must follow the application's existing CSRF and HTTP method conventions.

Return appropriate HTTP status codes for unsupported methods and invalid requests.

Do not introduce inconsistent HTTP method behavior between frontend and backend.

### JSON Response Standards

Follow the existing application's response format.

Do not introduce a new JSON response envelope when an established one already exists.

A typical structure is:

    {
        "status": "success",
        "message": "Operation successful",
        "data": {}
    }

Validation errors may use:

    {
        "status": "error",
        "message": "Validation failed",
        "data": {},
        "errors": {
            "field_name": "Validation message"
        }
    }

Requirements:

- Maintain response consistency.
- Return appropriate HTTP status codes.
- Provide user-friendly messages.
- Never expose internal exceptions, credentials, or sensitive configuration.
- Normalize external API responses before returning them to clients.

Reuse existing response helpers whenever available.

---

## 5. Database and Transaction Management

Use the existing database abstraction and query patterns.

### Query Standards

- Prefer CI3 Query Builder for standard queries.
- Use parameter binding for raw SQL.
- Avoid SQL injection vulnerabilities.
- Avoid unnecessary database queries.
- Select only required columns.
- Follow existing connection and transaction conventions.
- Consider indexing and query performance when modifying database operations.

### Transaction Rules

For operations involving multiple related writes:

1. Start a database transaction.
2. Perform related database operations.
3. Check transaction status.
4. Commit only when all operations succeed.
5. Roll back when any operation fails.
6. Clean up newly uploaded files if database persistence fails.

Example:

    $this->db->trans_begin();

    try {
        // Perform related database operations.

        if ($this->db->trans_status() === false) {
            throw new Exception('Database transaction failed.');
        }

        $this->db->trans_commit();

    } catch (Throwable $e) {
        $this->db->trans_rollback();

        log_message('error', $e->getMessage());

        // Return an appropriate error response.
    }

Adapt exception handling and logging to existing project conventions.

Never leave partially completed related operations without proper cleanup.

### SQL and Schema Changes

Inspect the project's existing database change management approach before modifying the schema.

Possible approaches include:

- CI3 migrations.
- Manually deployed SQL files.
- Version-controlled migration scripts.
- Existing database deployment tooling.

Do not introduce a different migration strategy without justification.

Every database change should:

- Follow existing naming conventions.
- Include necessary schema or seed changes.
- Include deployment instructions.
- Document rollback implications.
- Avoid destructive changes without explicit justification.
- Preserve backward compatibility where possible.

---

## 6. Security Requirements

Security requirements apply to all application layers.

### Authentication and Authorization

- Use existing authentication mechanisms.
- Enforce authorization server-side.
- Validate user roles and permissions.
- Verify resource ownership.
- Prevent unauthorized access to protected resources.
- Do not rely exclusively on frontend restrictions.

### CSRF Protection

Follow the application's CI3 CSRF configuration.

Include current CSRF values in:

- HTML forms.
- AJAX requests.
- FormData requests.
- Other state-changing requests.

Follow existing token regeneration behavior.

### Sensitive Information

Never expose or unnecessarily store:

- API credentials.
- User passwords.
- Reset tokens.
- Session secrets.
- Private configuration values.
- Sensitive personal information.
- Raw upstream API responses.

Keep `.env` and credentials private.

Use `.env.example` to document required configuration without real secrets.

Never put real credentials or sensitive user data in:

- Fixtures.
- Tests.
- Logs.
- Screenshots.
- Documentation.
- Git commits.

### File Upload Security

Every upload must validate:

1. File extension.
2. Actual MIME type.
3. File magic bytes where applicable.
4. File size.
5. Feature-specific validation rules.

Additional requirements:

- Generate filenames server-side.
- Use existing upload directories.
- Prevent path traversal.
- Enforce authorization and ownership.
- Never trust the original filename.
- Clean up failed uploads.
- Never commit runtime uploads.
- Prevent direct access to protected files where required.

### Destructive Operations

- Require appropriate authorization.
- Validate affected resources.
- Follow existing confirmation patterns.
- Use transactions where multiple database operations are involved.
- Preserve auditability when the project requires it.

Frontend confirmation is never a replacement for backend authorization.

---

## 7. Frontend Development Standards

Follow the frontend stack already used by the project.

Possible technologies include:

- Bootstrap.
- jQuery.
- Vanilla JavaScript.
- Existing component libraries.
- Existing CSS frameworks.
- Existing frontend plugins.

Do not introduce new frontend frameworks without explicit justification.

### View and JavaScript Architecture

When applicable, follow:

    View
      |
      v
    JavaScript
      |
      v
    AJAX
      |
      v
    Controller
      |
      v
    Model
      |
      v
    Database

Responsibilities:

- Views render HTML and presentation.
- JavaScript manages user interactions.
- AJAX communicates with backend endpoints.
- Controllers coordinate requests.
- Models handle persistence.

Keep frontend and backend responsibilities separated.

### JavaScript Standards

- Follow existing coding conventions.
- Use `const` by default when supported by the project's JavaScript target.
- Use `let` when reassignment is necessary.
- Avoid introducing new `var` declarations in new code.
- Avoid unnecessary global variables.
- Use event delegation for dynamically generated elements when appropriate.
- Avoid modifying unrelated legacy vendor files.

### AJAX Standards

Every AJAX implementation should:

1. Include current CSRF values when required.
2. Disable relevant controls while processing.
3. Provide loading feedback.
4. Handle successful responses.
5. Handle validation failures.
6. Handle network and server errors.
7. Restore controls after completion.
8. Refresh CSRF tokens when required by project conventions.

Use the existing JSON response envelope.

Never silently ignore failed requests.

### UI Components and Plugins

Before implementing UI components:

1. Inspect existing layouts and components.
2. Identify installed frontend plugins.
3. Reuse existing initialization utilities.
4. Follow existing styling conventions.
5. Ensure responsive behavior.
6. Avoid duplicate initialization.

Do not introduce alternative libraries when existing components already provide the required functionality.

### User Feedback

Use the project's established notification and confirmation mechanisms.

Provide appropriate feedback for:

- Loading.
- Success.
- Validation errors.
- Server errors.
- Confirmation.
- Destructive actions.

---

## 8. External API and Integration

For external API integrations:

- Extend existing API clients and service classes.
- Avoid duplicate API implementations.
- Keep credentials in protected configuration.
- Do not expose credentials to browsers.
- Normalize external responses.
- Handle timeout and connection failures.
- Handle invalid responses.
- Handle upstream HTTP errors.
- Avoid returning raw upstream responses.
- Implement appropriate logging without exposing sensitive data.

Follow existing integration architecture.

Do not introduce unnecessary abstractions for simple integrations.

---

## 9. Documentation Standards

Documentation is part of implementation, not an optional final step.

Before changing functionality, inspect existing documentation.

When modifying any of the following:

- Database schema.
- Routes.
- API contracts.
- Configuration.
- Authentication.
- Authorization.
- User-visible behavior.
- External integrations.
- Deployment requirements.

Update relevant project documentation.

Documentation should explain:

- What changed.
- Why it changed.
- How it works.
- Configuration requirements.
- Database deployment requirements.
- Testing instructions.
- Rollback implications when applicable.

For significant changes, update the project's changelog if one exists.

Do not document secrets or sensitive user information.

Avoid creating duplicate documentation files unnecessarily.

---

## 10. Code Quality and Refactoring

Prefer incremental and maintainable changes.

Before introducing a new abstraction:

1. Search for an existing implementation.
2. Check whether it can be extended.
3. Check naming conventions.
4. Check dependencies.
5. Evaluate long-term maintenance costs.

Avoid:

- Unrelated refactoring.
- Duplicate helpers.
- Duplicate API clients.
- Duplicate authorization logic.
- Unnecessary dependencies.
- Large changes outside the requested scope.
- Rewriting working code without a clear reason.

Preserve backward compatibility unless the task explicitly requires a breaking change.

Do not modify unrelated files.

---

## 11. Testing and Validation

Before completing any implementation, perform applicable validation.

### Automated Checks

Run PHP syntax validation on changed PHP files:

    php -l application/controllers/Example.php
    php -l application/models/Example_model.php

Check the Git diff:

    git diff --check
    git status --short
    git diff

Inspect for:

- Unrelated modifications.
- Exposed secrets.
- Generated uploads.
- Vendor file changes.
- Accidental configuration changes.
- Unintended database changes.
- Inconsistent naming conventions.

### Functional Testing

Test applicable scenarios:

| Area | Validation |
|---|---|
| Authentication | Logged-in and logged-out access |
| Authorization | Correct and incorrect permissions |
| Ownership | Own and other users' records |
| Validation | Missing and invalid inputs |
| CSRF | Valid and invalid CSRF tokens |
| HTTP methods | Unsupported method handling |
| AJAX | Success and failure responses |
| Upload | Invalid MIME, size, and extension |
| Database | Transaction commit and rollback |
| Integration | Timeout and upstream failures |
| UI | Responsive layout and interactions |
| Audit | Sensitive changes recorded, when applicable |

Not every feature requires every test.

Apply relevant checks based on the affected functionality.

### Testing Limitations

If automated or manual testing cannot be performed:

- Explain what could not be tested.
- Identify missing dependencies or services.
- Provide the recommended manual verification steps.
- Never claim an unexecuted test passed.

---

## 12. Required Development Workflow

Follow this workflow for every feature, bug fix, refactoring, or system modification.

### Phase 1 — Understand

- Read project instructions.
- Read relevant documentation.
- Inspect existing implementation.
- Identify dependencies and affected modules.
- Understand authorization and data flow.
- Reproduce the issue when applicable.

### Phase 2 — Plan

Determine:

- Files that need modification.
- Whether database changes are necessary.
- Whether routes or API contracts change.
- Security and authorization implications.
- Frontend changes.
- Documentation updates.
- Testing requirements.

Keep the implementation scope focused.

For complex tasks, present the implementation plan before making significant changes.

### Phase 3 — Implement

- Follow existing CI3 architecture.
- Follow runtime compatibility requirements.
- Reuse existing models, libraries, helpers, and layouts.
- Validate inputs server-side.
- Preserve authorization boundaries.
- Follow existing response and CSRF conventions.
- Add appropriate error handling.
- Avoid unrelated modifications.

### Phase 4 — Document

- Update relevant technical documentation.
- Add SQL deployment instructions if necessary.
- Document configuration changes.
- Document rollback implications.
- Update changelog when appropriate.

### Phase 5 — Validate

- Run syntax checks.
- Run applicable automated tests.
- Verify affected endpoints.
- Verify database behavior.
- Verify frontend interactions.
- Run `git diff --check`.
- Inspect the complete Git diff.
- Re-read modified files.

### Phase 6 — Report

Provide a concise implementation summary containing:

1. What was implemented.
2. Files created or modified.
3. Database changes, if any.
4. Documentation updates.
5. Validation and testing performed.
6. Known limitations or pending manual tests.

Never claim a test passed unless it was actually executed successfully.

---

## 13. Task-Specific Adaptation

This skill applies to different development activities.

Adapt the workflow according to the requested task.

| Task | Primary focus |
|---|---|
| New Development | Architecture, implementation, testing |
| Bug Fixing | Reproduction, root cause, regression testing |
| Feature Update | Existing behavior, backward compatibility |
| Refactoring | Maintainability, behavior preservation |
| Reengineering | Architecture, dependencies, migration strategy |
| Patching | Minimal changes, regression prevention |
| Documentation | Accuracy, consistency, completeness |
| Code Review | Correctness, security, maintainability |
| Database Changes | Schema integrity, migration, rollback |
| API Development | Validation, contracts, security |

Do not perform unnecessary refactoring during a bug fix or unrelated feature update.

---

## 14. Final Development Principles

Always prioritize:

1. **Security:** Validate every request and enforce authorization server-side.
2. **Consistency:** Follow existing CI3 architecture and project conventions.
3. **Maintainability:** Write readable and appropriately separated code.
4. **Backward Compatibility:** Avoid breaking existing functionality.
5. **Documentation:** Keep documentation synchronized with implementation.
6. **Verification:** Test changes before reporting completion.
7. **Minimal Scope:** Solve the requested problem without unrelated refactoring.
8. **Transparency:** Report actual results and limitations.

### Definition of Done

An implementation is complete only when:

- The requested functionality is addressed.
- Existing architecture and conventions are respected.
- Applicable security requirements are satisfied.
- Relevant documentation is updated.
- Applicable validation is performed.
- Changes are reviewed for unintended modifications.
- Remaining limitations are explicitly reported.

Never sacrifice correctness, security, or maintainability for implementation speed.