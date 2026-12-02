---
name: api-development
description: Design, implement, secure, document, and test HTTP APIs and integrations. Use for REST endpoints, request/response contracts, authentication, authorization, validation, pagination, errors, webhooks, PHP CI3/Laravel APIs, and Express.js services.
---

# API Development

## Mission

Build predictable, secure APIs with stable contracts and the smallest architecture that fits the application. Follow existing API conventions unless a requirement calls for a deliberate versioned change.

## Contract-first workflow

Before implementation, identify:
- Consumers and use cases.
- Existing routes, API versioning, authentication, authorization, and response envelope.
- Request fields, types, required/optional status, validation rules, and limits.
- Success status/body, error status/body, pagination, sorting, and filtering semantics.
- Idempotency, rate limits, file handling, and external dependency behavior where relevant.

Inspect existing clients and tests before changing a response shape. Do not silently rename fields, change casing, alter date formats, or replace `null` with omitted fields.

## HTTP semantics

- Use methods consistently: `GET` reads, `POST` creates/actions, `PUT` replaces, `PATCH` partially updates, and `DELETE` removes or deactivates according to the documented contract.
- Use status codes intentionally: common choices include `200`, `201`, `202`, `204`, `400`, `401`, `403`, `404`, `409`, `422`, `429`, and `5xx`.
- Do not return `200` for every outcome.
- Keep response formats consistent across endpoints.
- Use `201 Created` and a resource location where appropriate.
- Do not return a body with `204 No Content`.
- Make retries safe where required; use idempotency keys for operations where duplicate submission causes harm.
- Avoid exposing database rows directly as the permanent public contract.

## Validation and authorization

- Treat every request field and header as untrusted.
- Validate types, lengths, formats, ranges, enumerations, and cross-field rules at the API boundary.
- Distinguish authentication (who is calling) from authorization (what they may do).
- Enforce object-level authorization for every resource identifier. Never trust a client-supplied user, tenant, role, or ownership ID.
- Apply allowlists for writable fields to prevent mass assignment.
- Reject unsupported content types and oversized bodies.
- Validate uploaded file size, extension, actual content, storage location, and access policy.
- Return safe validation errors without exposing internal implementation details.

## Security

- Require TLS in deployed environments.
- Keep secrets in environment/configuration and rotate compromised credentials.
- Use secure password hashing; never store or log plaintext passwords.
- Configure CORS for known origins and required methods/headers; do not use wildcard origins with credentials.
- Apply CSRF defenses when cookie-based browser authentication requires them.
- Use rate limiting and abuse controls appropriate to endpoint sensitivity.
- Avoid leaking stack traces, SQL errors, internal hostnames, file paths, or tokens.
- Prevent injection with parameterized database access and context-aware output encoding.
- Validate webhook signatures and timestamps; protect against replay and duplicate delivery.
- Avoid logging sensitive request/response bodies.

## Errors

Use a consistent, documented error shape, for example:

```json
{
  "error": {
    "code": "VALIDATION_FAILED",
    "message": "The request is invalid.",
    "details": []
  }
}
```

Adapt this to the existing application contract rather than introducing a new envelope for one endpoint. Provide stable machine-readable codes; keep messages safe for clients. Log diagnostic detail server-side with a correlation/request ID where available.

## Pagination and query controls

- Bound page size and provide a default.
- Choose offset or cursor pagination based on dataset size and consistency needs.
- Allowlist sortable/filterable fields; never pass raw client input as SQL identifiers.
- Define stable ordering, including a unique tie-breaker.
- Avoid unbounded exports or list endpoints.
- Return pagination metadata consistently and avoid expensive total counts when not required.

## Framework guidance

### CodeIgniter 3
- Follow existing routes, controller, model, input, output, and authentication patterns.
- Use `$this->input` and explicit validation/sanitization appropriate to the application; do not treat generic XSS filtering as a replacement for validation or output encoding.
- Set status and content type explicitly through the output class.
- Use bound SQL values.
- Keep endpoint response shapes consistent with sibling endpoints.
- Check CI3/PHP compatibility before using newer language features.

### Laravel
- Prefer Form Requests or Validator for boundary validation, policies/gates for authorization, API Resources for deliberate serialization, and route middleware for cross-cutting controls.
- Use Eloquent/Query Builder safely and eager-load needed relationships.
- Do not expose hidden/internal model fields by serializing unrestricted models.
- Use queues for slow work only when asynchronous behavior is part of the contract.

### Express.js
- Keep middleware order explicit: parsing, security, authentication, authorization, validation, routes, not-found, and error handling as appropriate.
- Ensure async errors reach centralized error middleware for the installed Express major version.
- Use a schema validator only if already present or justified by complex contracts; simple validation can be explicit and local.
- Do not place all logic into a generic controller/service/repository stack without a real need.
- Set body size limits and trust-proxy configuration deliberately.

## External integrations

- Set connection and response timeouts.
- Handle non-2xx responses, malformed payloads, and network failures.
- Retry only transient failures and only when the operation is safe/idempotent.
- Use bounded exponential backoff with jitter where retries are justified.
- Avoid synchronous dependency calls in user-facing paths when a queue or graceful degradation is required by the product.
- Keep credentials and provider-specific response details behind a small boundary when multiple call sites need them.

## Testing

Cover:
- Successful request and response contract.
- Missing, malformed, oversized, and boundary input.
- Unauthenticated and unauthorized access, including cross-user/resource access.
- Not-found and conflict cases.
- Duplicate/retry behavior for non-idempotent operations.
- External dependency failure and timeout behavior.
- Pagination and sorting allowlists.

Use the existing test tools. Do not claim execution without running tests.

## API change checklist

- [ ] Existing consumers and contract checked.
- [ ] HTTP method and status code are correct.
- [ ] Validation and object-level authorization are enforced.
- [ ] Response fields are explicit and stable.
- [ ] Errors are consistent and safe.
- [ ] Pagination and query inputs are bounded/allowlisted.
- [ ] Secrets and sensitive data are protected.
- [ ] Tests cover positive, negative, and security cases.
- [ ] Documentation/examples match actual behavior.

## Completion report

List routes changed, request/response contract, authorization rules, tests run, and any required client or deployment coordination.
