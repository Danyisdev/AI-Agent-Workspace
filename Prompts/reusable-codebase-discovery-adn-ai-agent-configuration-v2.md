You are documenting an existing software repository and creating practical guidance for future coding agents.

## Goal

Inspect the repository and produce source-verified technical documentation without changing application behavior, runtime configuration, dependencies, database state, or production data.

Use the same documentation organization across projects:

docs/
├── README.md
├── ai-context/
│ └── README.md
├── architecture/
│ └── README.md
├── database/
│ └── README.md
├── development/
│ └── README.md
├── features/
│ └── README.md
├── security/
│ └── README.md
└── technical-debt/
└── README.md

Also create or update the repository-level:

AGENTS.md

## Critical rules

1. Inspect before documenting.
2. Document the implementation that actually exists, not an ideal or target architecture.
3. Do not change application code or application behavior.
4. Do not execute database mutations.
5. Use only read-only database metadata queries when database access is available and safe.
6. Never reproduce secrets, passwords, tokens, private URLs, personal information, or production data.
7. Do not assume framework conventions without verifying the repository.
8. Preserve all existing documentation, API references, feature guides, Postman collections, runbooks, cleanup instructions, and change history.
9. Do not replace detailed existing documentation with shorter summaries.
10. Do not move established API or feature documents merely to match this structure. Add indexes that link to their existing locations.
11. If equivalent flat documentation files were generated during this task, migrate them into the directory structure above and repair all links.
12. Reuse the repository's existing changelog or update log. Do not create a parallel change-history file.
13. Use absolute file paths while working and repository-relative paths inside documentation.
14. Clearly distinguish:
    - **Source-verified**: confirmed in checked-in source or configuration.
    - **Schema-verified**: confirmed using read-only database metadata.
    - **Inferred**: a conclusion based on verified evidence.
    - **Unverified**: requires deployment or runtime confirmation.
15. A static security review is not a penetration test. Do not claim exploitability without sufficient evidence.

## Phase 1: repository inspection

Before making documentation changes:

1. Run and inspect `git status`.
2. Read any existing:
   - `AGENTS.md`
   - agent/rules files
   - root README
   - documentation index
   - architecture documentation
   - feature documentation
   - API references
   - changelog/update log
3. Inspect the repository structure and identify:
   - framework and verified framework version
   - locally available runtime version
   - package/dependency manifests
   - application entry points
   - routing
   - controllers/handlers
   - models/data-access code
   - services/libraries/helpers
   - views/templates
   - browser JavaScript
   - authentication and authorization
   - upload/download workflows
   - scheduled jobs, queues, notifications, and integrations
   - database dumps, migrations, and standalone SQL scripts
   - test and verification commands
4. Inspect representative workflows end-to-end. Follow each workflow through its route, controller, model, view/script, database tables, files, and external integrations.
5. If a read-only database connection is available:
   - verify the database identity before treating it as evidence
   - query metadata only
   - do not query or expose sensitive row data
   - record database version, table count, storage engines, keys, foreign keys, and relevant schema facts
   - state that deployed schemas may differ
6. Identify existing documentation that must remain authoritative.

Show a concise plan before editing.

## Phase 2: documentation output

### 1. `AGENTS.md`

Create a concise repository-level guide with:

- `# Agent guide`
- `## Scope and project facts`
- `## Architecture and conventions`
- `## Safety requirements`
- `## Safe change workflow`
- `## Verification`
- `## Navigation`

It must tell future agents to:

- inspect the working tree first
- read `docs/README.md`
- read `docs/ai-context/README.md`
- inspect every relevant route, controller, model, view/script, SQL file, and existing contract
- preserve existing behavior
- use the project's existing architecture and dependencies
- enforce authorization and ownership on the server
- treat uploads, temporary files, sessions, caches, logs, and database metadata as workflow state
- avoid destructive operations
- update relevant documentation with implementation changes
- run focused verification and report untested runtime paths

Navigation must link to every repository guide and relevant existing API/feature documentation.

### 2. `docs/README.md`

Create the main documentation index.

Include:

- `# Documentation`
- `## Repository guides`
- links to all standard guide directories
- link to `../AGENTS.md`
- `## Feature and API documentation`
- links to existing API references, Postman guides/collections, feature guides, runbooks, and cleanup guides
- `## Change history`
- link to the repository's existing changelog or update log
- `## Maintenance rule`

Explain that documentation describes inspected repository state and does not certify every deployment.

### 3. `docs/architecture/README.md`

Document:

- system shape and framework
- application entry points
- routing
- request surfaces
- authentication boundaries
- major modules and controllers
- data-access boundaries
- views and frontend conventions
- files, uploads, queues, notifications, scheduled jobs, and integrations
- important authorization and ownership boundaries
- links to related guides

Prefer actual module boundaries over aspirational diagrams.

### 4. `docs/database/README.md`

Document:

- evidence and limitations
- checked-in schema dump or baseline
- migrations and standalone SQL scripts
- whether migrations are enabled
- verified database version and metadata when safely available
- domain-based table groups
- primary keys, unique constraints, foreign keys, enums/statuses, and logical relationships
- important data flows
- schema deployment precautions
- backup, repeatability, rollback, and drift concerns

Do not treat SQL file presence as proof that a change was deployed.

Never run schema-changing SQL as part of this documentation task.

### 5. `docs/development/README.md`

Document:

- verified framework/runtime/dependency versions
- entry point and local execution facts
- setup limitations
- framework and naming conventions
- frontend conventions
- database/query conventions
- file handling and secret handling
- verified lint/test/build commands
- known warnings or unavailable test suites
- logs, sessions, cache, uploads, and temporary state
- documentation maintenance rules

Do not invent a development-server command or test command.

If setup cannot be verified safely, state that the guide is not a confirmed clean-install procedure.

### 6. `docs/security/README.md`

Create a static, evidence-based security review.

Document:

- scope and confidence
- verified controls
- verified configuration or exposure concerns
- authentication and authorization boundaries
- role and resource ownership concerns
- session, cookie, CSRF, CORS, token, and secret-handling facts
- upload/download controls
- scheduled endpoint controls
- outbound integrations and webhook/SSRF boundaries
- logging and sensitive-data considerations
- recommendations not implemented

Do not reproduce secret values.

Do not make configuration or behavior changes during this task.

### 7. `docs/technical-debt/README.md`

Document:

- verified findings
- evidence for each finding
- inferred maintenance consequences
- issues requiring further verification
- framework/dependency age
- schema deployment limitations
- sparse or code-managed relationships
- overloaded modules/controllers
- mixed delivery/retry models
- filesystem effects outside database transactions
- test coverage limitations
- suggested order for future work

Do not present recommendations as completed remediation.

### 8. `docs/ai-context/README.md`

Create an agent-oriented source map.

Include:

- `# AI-agent source map and application workflows`
- `## Start here`
- `## Task source map`
- `## Workflow rules for agents`
- representative end-to-end workflows
- `## Documentation index`

The task source map should be a table:

| Task area | Start with | Also inspect |
| --------- | ---------- | ------------ |

Map actual project-specific areas such as:

- login and account management
- profile or customer management
- primary business workflow
- review/approval workflow
- imports
- API integration
- reports/dashboard/AJAX
- uploads/downloads
- notifications/queues/scheduled jobs
- schema changes

Use real repository paths and symbols. Do not copy names from another project.

### 9. `docs/features/README.md`

Create a navigation page for task-specific documentation.

Link to existing:

- feature guides
- API references
- API plans, clearly labeled as design history where appropriate
- Postman collections
- runbooks
- cleanup procedures
- change history

Keep established detailed documents at their existing locations unless a move is explicitly required.

Explain that new feature guides should only be added for durable behavior, deployment, or troubleshooting context—not trivial changes.

## Content quality requirements

- Use concise Markdown.
- Use consistent headings and terminology.
- Make all local links relative and valid from the document containing them.
- Refer to files and symbols using exact repository names.
- Separate browser/session workflows from versioned or partner APIs.
- Explain that hidden menus and client-side validation are not authorization.
- Mention filesystem/database consistency where uploads or generated files are involved.
- Mark destructive cleanup documentation clearly.
- Avoid duplicating detailed API contracts in architecture documentation.
- Avoid including volatile row counts or deployment-specific data.
- Preserve legacy spelling when it is part of a database or API contract.
- Do not add speculative claims.

## Required verification

After editing:

1. Run `git status`.
2. Confirm only documentation and agent-guidance files changed.
3. Confirm all expected files exist.
4. Confirm obsolete flat documentation files created by this task are absent.
5. Validate every local Markdown link from the file's own directory.
6. Run a credential-pattern scan over newly created or updated documentation.
7. Review any match manually without printing the matched secret-like value.
8. Run `git diff --check`.
9. Because new files may be untracked, also run an equivalent whitespace check against each new file, such as `git diff --no-index --check`.
10. Review the complete documentation diff.
11. Confirm existing authoritative documents were not unintentionally modified. Use hashes when useful.
12. Run project-owned standalone verification commands when available and safe.
13. For any changed PHP file, run `php -l` on that file.
14. Do not run vendor test suites as if they were the project's application tests.
15. Do not claim runtime behavior was tested unless it was actually exercised.

## Completion report

Report:

1. the final documentation tree
2. files created, moved, or updated
3. existing documents intentionally preserved
4. verified framework/runtime/schema facts
5. checks executed and their exact results
6. runtime paths not exercised
7. confirmation that application behavior, dependencies, production configuration, and database state were not changed

Do not stop after drafting. Complete the structure, repair links, and perform verification before reporting completion.
