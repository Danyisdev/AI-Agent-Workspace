# TASK: Legacy Codebase Discovery, Documentation & AI Agent Configuration

## 1. Role

Act as a Senior Software Engineer, Software Architect, and Legacy Codebase Analyst.

Your responsibility is to reverse-engineer and understand this existing codebase before any new development takes place.

This project was originally developed using traditional software development practices, before AI-assisted coding became mainstream.

Your goal is to make this codebase understandable and maintainable for future AI coding agents without changing its existing architecture unnecessarily.

## 2. Primary Objectives

Perform a comprehensive analysis of the existing project and establish a reusable AI development knowledge base.

You must:

1. Understand the existing application architecture.
2. Identify the technology stack, dependencies, and runtime requirements.
3. Understand existing coding conventions and development patterns.
4. Map important modules, features, workflows, and their relationships.
5. Identify database structures and application data flows.
6. Understand authentication, authorization, sessions, and security mechanisms.
7. Identify important business logic and existing implementation decisions.
8. Document existing technical limitations and potential risks.
9. Create project-specific AI agent instructions.
10. Establish a documentation structure that future agents can maintain and reference.

## 3. Investigation Requirements

Do not immediately start writing documentation based on assumptions.

First, inspect the actual codebase.

### A. Technology Stack

Identify:

- Programming languages and versions.
- Frameworks and libraries.
- Package managers and dependency versions.
- Database engine and connection architecture.
- Frontend technologies.
- Backend architecture.
- Web server and deployment assumptions.
- Build tools and development scripts.
- External APIs and third-party integrations.

Distinguish between confirmed findings and assumptions.

### B. Project Architecture

Investigate:

- Directory and folder structure.
- Application entry points.
- Routing mechanisms.
- Controllers, models, services, helpers, and libraries.
- Views and frontend organization.
- Database access patterns.
- Configuration management.
- Authentication and authorization flow.
- File uploads and storage mechanisms.
- Background jobs, scheduled tasks, or other asynchronous processes.

Create an architectural overview based on the actual implementation.

### C. Coding Patterns and Conventions

Identify the conventions already used by the project.

Examples:

- Naming conventions.
- File organization.
- Function and class structures.
- Database query patterns.
- Error handling.
- Validation mechanisms.
- API response formats.
- Frontend interaction patterns.
- Reusable components and helpers.
- Existing security practices.

**Important:** Existing project conventions should be the default standard for future modifications.

Do not impose modern architectural patterns, frameworks, or coding standards simply because they are considered best practices today.

Document inconsistencies where they exist rather than pretending the entire codebase follows one convention.

### D. Database Analysis

Inspect database-related files, migrations, schemas, models, and queries.

Document:

- Important tables and their purposes.
- Primary and foreign key relationships.
- Important columns and data types.
- Relationships between major entities.
- Database naming conventions.
- Existing data integrity mechanisms.
- Important business rules implemented through SQL or application logic.

Do not expose credentials, passwords, API keys, or other secrets in documentation.

Do not modify the database.

### E. Business Logic and Workflows

Identify the application's major features and understand how they work.

For each important feature, document:

- Its purpose.
- Entry points.
- Related controllers, models, services, and views.
- Database interactions.
- Important business rules.
- Dependencies on other modules.
- Relevant validation and authorization mechanisms.

Trace actual execution flows whenever possible instead of relying exclusively on filenames or comments.

### F. Security and Technical Debt

Identify potential issues involving:

- Authentication and session management.
- Authorization and access control.
- Input validation.
- SQL injection.
- XSS and CSRF.
- File upload security.
- Sensitive configuration exposure.
- Outdated dependencies.
- Deprecated functions.
- Error handling and logging.

Classify findings by severity and distinguish confirmed vulnerabilities from potential concerns.

Do not automatically fix anything during this phase.

## 4. AI Agent Documentation Structure

Create a maintainable documentation structure inside the project.

Suggested structure:

```text
project-root/
├── AGENTS.md
├── docs/
│   ├── README.md
│   ├── architecture/
│   │   ├── overview.md
│   │   ├── directory-structure.md
│   │   └── application-flow.md
│   ├── database/
│   │   ├── schema-overview.md
│   │   ├── relationships.md
│   │   └── data-dictionary.md
│   ├── modules/
│   │   └── [module-name].md
│   ├── development/
│   │   ├── coding-conventions.md
│   │   ├── development-workflow.md
│   │   └── testing-guide.md
│   ├── security/
│   │   └── security-review.md
│   ├── technical-debt/
│   │   └── known-issues.md
│   └── ai-context/
│       ├── project-context.md
│       ├── implementation-decisions.md
│       └── investigation-notes.md
```

You may adjust this structure based on the actual project.

Avoid creating unnecessary documents just to fill folders.

## 5. AGENTS.md Requirements

Create a root-level AGENTS.md that serves as the primary instruction file for future AI coding agents.

It must explain:

1. Project overview.
2. Technology stack.
3. Architecture overview.
4. Important directory locations.
5. Coding conventions.
6. Database interaction patterns.
7. Authentication and authorization considerations.
8. Development and testing procedures.
9. Important implementation constraints.
10. Security considerations.
11. Documentation references.
12. Rules for modifying existing code.

The instructions must be practical and actionable.

### Mandatory Development Rules

Include these principles:

- Understand the existing implementation before modifying it.
- Follow established project conventions.
- Avoid unnecessary refactoring.
- Preserve existing business logic unless explicitly requested otherwise.
- Avoid introducing new dependencies without justification.
- Do not duplicate existing functionality.
- Do not assume database structures; inspect the actual schema.
- Never hardcode credentials or expose secrets.
- Do not silently change existing API contracts.
- Consider backward compatibility when modifying existing features.
- Update relevant documentation when implementation changes.
- Test affected functionality before declaring a task complete.
- Clearly document assumptions, limitations, and unresolved questions.

## 6. Documentation Maintenance Rules

The documentation must remain useful throughout future development.

Establish rules for future agents:

- Update AGENTS.md when fundamental development rules or project architecture change.
- Update architecture documentation when architectural changes occur.
- Update module documentation when business logic changes.
- Update database documentation when schema changes occur.
- Record important technical decisions and their reasoning.
- Avoid duplicating information across multiple documents.
- Keep documentation synchronized with actual source code.
- Treat source code and actual runtime behavior as authoritative when documentation conflicts with implementation.

## 7. Investigation Methodology

Work in stages:

**Stage 1: Repository Inspection**

- Inspect project structure.
- Identify entry points and configurations.
- Understand dependencies.

**Stage 2: Architecture Discovery**

- Trace application execution.
- Identify modules and their relationships.
- Analyze database access and workflows.

**Stage 3: Convention Discovery**

- Inspect representative implementations.
- Identify established patterns.
- Document inconsistencies.

**Stage 4: Technical Assessment**

- Identify security concerns.
- Identify technical debt.
- Record architectural limitations.

**Stage 5: Documentation Creation**

- Create AGENTS.md.
- Create the docs structure.
- Populate documents with verified findings.

**Stage 6: Documentation Validation**

- Verify references and file paths.
- Check that documentation reflects actual code.
- Remove duplicated or speculative information.
- Ensure future agents can understand how to work with the project.

## 8. Restrictions

This task is strictly for investigation and documentation.

DO NOT:

- Implement new features.
- Refactor existing code.
- Change application behavior.
- Modify database schemas or records.
- Upgrade dependencies.
- Change authentication mechanisms.
- Introduce new frameworks or architectural patterns.
- Modify production configurations.
- Delete or rename existing project files.

You may create or modify documentation files only.

If existing documentation is already present, inspect and improve it rather than blindly replacing it.

## 9. Final Deliverables

When finished, provide a summary containing:

1. Technology stack discovered.
2. Architecture overview.
3. Major modules identified.
4. Important coding conventions.
5. Database overview.
6. Security and technical debt findings.
7. Documentation files created.
8. Important limitations or unknowns.
9. Recommendations for future development agents.

Also provide a confidence assessment:

- Verified: Directly confirmed from source code or configuration.
- Partially Verified: Supported by some evidence but not fully traced.
- Assumed: Requires further confirmation.

## 10. Final Instruction

The quality of this task is measured by how accurately a future AI coding agent can understand and safely modify this project without repeatedly rediscovering its architecture.

Prioritize accuracy, traceability, and maintainability over documentation volume.

Do not begin any feature development as part of this task.
