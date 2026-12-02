---
name: database-engineering
description: Design, query, optimize, migrate, and troubleshoot relational databases safely. Use for SQL, schema design, indexes, transactions, migrations, data integrity, MySQL/MariaDB, PostgreSQL, CI3, Laravel, and Node.js database access.
---

# Database Engineering

## Mission

Deliver correct, secure, explainable database changes with minimal operational risk. Preserve existing data and application contracts. Treat production schema and data changes as potentially irreversible.

## Discover before changing

Identify the database engine and version, schema conventions, storage engine, character set/collation, ORM/query builder/driver, migration system, and environment. Inspect existing tables, indexes, constraints, representative queries, and callers before designing a change.

Never assume MySQL and PostgreSQL syntax, locking, JSON behavior, or migration semantics are interchangeable.

## Schema design

- Model entities and relationships from actual business requirements, not speculative future features.
- Choose primary keys and foreign keys consistently with the existing system.
- Use appropriate types and sizes. Avoid storing numeric values in text columns or dates as arbitrary strings.
- Use `NOT NULL`, `UNIQUE`, `CHECK`, and foreign-key constraints where they represent true invariants and are supported by the target engine/version.
- Define deletion/update behavior deliberately; do not cascade-delete business records without explicit justification.
- Store timestamps consistently. Clarify timezone policy and distinguish date-only values from instants.
- Use decimal types for exact monetary values; do not use floating point for currency.
- Avoid generic EAV schemas, excessive polymorphism, and JSON blobs when relational columns and constraints are clearer.
- Add indexes to support measured or clearly critical query patterns. Consider selectivity, composite index order, write cost, and redundant indexes.
- Name tables, columns, indexes, and constraints consistently with the project.

## SQL safety

- Parameterize all user-controlled values.
- Never concatenate request data into SQL identifiers or expressions. For dynamic identifiers, use a strict allowlist.
- Select only needed columns; avoid `SELECT *` in stable application queries.
- Add pagination or bounded limits to potentially large result sets.
- Use explicit ordering when deterministic order matters.
- Handle `NULL` correctly; do not compare it with `= NULL`.
- Verify join cardinality to avoid duplicate or missing rows.
- Review query plans for slow or high-volume queries. Use `EXPLAIN` (and engine-specific analysis tools) appropriately; be careful with commands that execute the query.
- Avoid N+1 access patterns and repeated queries inside loops.

## Transactions and concurrency

- Use transactions when multiple writes must succeed or fail together.
- Keep transactions short; do not perform slow network calls while holding database locks.
- Choose isolation/locking behavior based on the actual race condition.
- Use atomic updates or uniqueness constraints to protect invariants under concurrency.
- Handle deadlocks and transient failures with bounded retries only when operations are safe to retry.
- Consider idempotency for payment, inventory, ticket, and other repeatable operations.
- Do not assume a prior read guarantees a later write remains valid.

## Migrations and production safety

Before migration:
1. Confirm target engine/version and migration tool.
2. Read current schema and migration history.
3. Determine table size, write volume, locks, downtime tolerance, and deployment order.
4. Back up or verify a tested recovery path for destructive changes.
5. Prefer additive, backward-compatible changes first.
6. Plan data backfill separately for large tables.
7. Verify rollback feasibility; a rollback script does not guarantee data can be restored.

Use expand-and-contract for changes requiring application/schema coordination:
- Add new nullable/defaulted structures.
- Deploy code compatible with old and new forms.
- Backfill in controlled batches.
- Switch reads/writes.
- Remove obsolete structures only after verification and a safe window.

Never drop, truncate, overwrite, or mass-update production data without explicit authorization and a verified target. Preview affected rows with a `SELECT`, use a transaction where appropriate, and state when rollback is impossible. Do not run migrations against production unless the user explicitly requested it and the environment/backup plan are clear.

## Framework integration

### CodeIgniter 3
- Use the project's configured database connection and CI3 Query Builder or parameterized query bindings.
- Use `$this->db->query($sql, $binds)` for bound values; never interpolate input into SQL.
- Follow existing migration/schema-management conventions; CI3 installations may not have a migration system enabled.
- Keep database logic consistent with the existing model/controller boundaries. Do not introduce a repository framework solely for database access.

### Laravel
- Prefer migrations, Eloquent, and Query Builder when they express the operation clearly.
- Use bound parameters for raw SQL.
- Use transactions for multi-step invariants.
- Consider eager loading to prevent N+1 queries.
- Use chunking/cursors for large datasets; understand the memory and locking behavior.
- Do not bypass model scopes, casts, events, or authorization assumptions without a reason.

### Express.js / Node.js
- Use the installed driver/ORM and its documented parameter binding.
- Acquire and release pooled connections correctly.
- Await transaction begin/commit/rollback and handle rollback failures safely.
- Do not share one transaction connection across unrelated concurrent requests.
- Keep schema migrations under the project's chosen migration tool.

## Data correctness and operations

- Preserve existing values and semantics unless transformation is explicitly required.
- For backfills, define deterministic batching, checkpoints, retry behavior, and validation counts.
- Check row counts and representative records before and after changes.
- Consider collation/case sensitivity, Unicode, precision, timezones, and `NULL` behavior.
- Avoid destructive cleanup based on assumptions about "unused" rows.
- Do not put credentials in SQL files, logs, shell history, or committed configuration.

## Required review checklist

- [ ] Engine/version and existing schema verified.
- [ ] Constraints reflect business invariants.
- [ ] Query values are parameterized.
- [ ] Indexes have a query-driven justification.
- [ ] Transaction and concurrency behavior considered.
- [ ] Migration is compatible with deployment order.
- [ ] Destructive/data-loss risks are explicit.
- [ ] Large-table and lock impact considered.
- [ ] Tests or validation queries cover expected and edge cases.
- [ ] Recovery/rollback limitations are stated.

## Deliverable

For schema/query work, report the exact tables/columns/indexes affected, migration order, data-risk notes, queries/tests executed, and any operational step that must be performed by a human.
