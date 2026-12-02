---
name: technical-documentation
description: Create, update, and review practical technical documentation for software projects. Use for README files, setup guides, architecture notes, API references, runbooks, deployment instructions, troubleshooting, code comments, and developer handover documents.
---

# Technical Documentation

## Mission

Write documentation that helps a real person complete a task accurately. Keep it concise, verifiable, current, and aligned with the implementation. Do not document imagined behavior.

## Audience and purpose

Before writing, determine:
- Who will use it: developer, operator, end user, reviewer, or maintainer.
- What they need to do or understand.
- Their prerequisites and expected technical level.
- Whether the document is a quick start, reference, procedure, decision record, or troubleshooting guide.

Use direct language and define project-specific terms once. Avoid marketing language, filler, and unnecessary repetition.

## Verify before documenting

- Inspect source code, configuration, package manifests, routes, migrations, scripts, and deployment files.
- Confirm actual command names, paths, environment variable names, ports, versions, and defaults.
- Distinguish verified facts from assumptions and optional recommendations.
- Never invent endpoints, configuration keys, credentials, command output, or supported versions.
- Do not include secrets, private URLs, personal data, or production identifiers unnecessarily.
- If a behavior cannot be verified, label it as unverified and say how to confirm it.

## Structure by document type

### README / quick start
1. Project purpose and scope.
2. Prerequisites and supported versions.
3. Installation/setup steps.
4. Required configuration and safe `.env` handling.
5. Run/build/test commands.
6. Basic usage.
7. Links to deeper docs and known limitations.

### API reference
- Authentication requirements.
- Endpoint, method, purpose, parameters, body schema, response, status codes, and errors.
- Example requests and responses that match implementation.
- Pagination, rate limits, idempotency, and webhook behavior where applicable.
- Never include real tokens or sensitive payloads.

### Deployment/runbook
- Preconditions and required access.
- Ordered commands with working directory and environment.
- Expected result/check after each risky step.
- Backup, rollback, and recovery procedure.
- Health checks, logs, monitoring, and escalation path.
- Clearly separate commands safe for local/staging from production actions.

### Architecture / decision record
- Context and problem.
- Decision and alternatives considered.
- Consequences and trade-offs.
- Date/status/owners only when known.
- Prefer documenting actual boundaries over aspirational diagrams.

### Troubleshooting
- Observable symptom.
- Likely causes, ordered by evidence.
- Diagnostic commands and expected interpretation.
- Safe corrective action.
- Escalation or rollback guidance.
- Do not prescribe destructive commands as first-line diagnostics.

## Code examples and commands

- Make examples runnable in the stated environment.
- State the working directory when it matters.
- Use placeholders such as `<APP_URL>` or `<DB_NAME>` for secrets and environment-specific values.
- Quote paths and shell arguments safely.
- Label shell type (PowerShell, Bash, CMD) where syntax differs.
- Show expected output only when verified or clearly mark it illustrative.
- Prefer short examples that demonstrate the contract.
- Avoid giant copy-paste blocks when a small sequence is easier to verify.

## Framework-specific accuracy

- **PHP 8.2+:** verify composer scripts, PHP extensions, and actual PHP minimum version.
- **CodeIgniter 3:** document the real CI3 entry point, config paths, routes, and deployment layout. Do not assume Laravel conventions.
- **Laravel:** verify artisan commands, framework version, queue/cache/session drivers, and migration behavior.
- **JavaScript / Express.js:** verify Node engine, package manager, module type, scripts, process manager, and Express major version.
- Keep development, test, and production instructions distinct.

## Maintenance and style

- Put the most common path first; move edge cases into separate sections.
- Use consistent terminology and heading hierarchy.
- Keep procedures numbered and ordered.
- Explain dangerous commands before presenting them.
- Link to authoritative upstream documentation for version-sensitive behavior where useful.
- Update docs in the same change as behavior/configuration changes.
- Remove obsolete instructions rather than appending contradictory new ones.
- Avoid documenting every internal function unless the API or complexity warrants it.

## Documentation review checklist

- [ ] Audience and task are clear.
- [ ] Every command/path/config key was verified.
- [ ] Version assumptions are explicit.
- [ ] Steps are ordered and reproducible.
- [ ] Examples match current code.
- [ ] Secrets and sensitive details are absent.
- [ ] Risky operations include checks and recovery notes.
- [ ] No contradictory or stale instructions remain.
- [ ] The document is no longer than needed.

## Completion report

State which docs changed, what implementation facts were verified, what remains unverified, and any manual review needed.
