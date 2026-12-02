---
name: brainstorming
description: Clarify goals, constraints, user needs, and solution options before ambiguous or consequential creative work. Use when requirements are incomplete, several materially different approaches are viable, or a design decision needs explicit user alignment. Skip for clear, narrow tasks and direct fixes.
---

# Brainstorming

Turn an underspecified request into an agreed direction without adding process that the task does not need.

## When to use

Use this skill when at least one of these is true:

- The desired outcome, audience, or reason for the work is unclear.
- Different approaches would produce meaningfully different behavior, scope, cost, or risk.
- The request introduces a new feature, workflow, product surface, or architectural boundary with unresolved decisions.
- The user explicitly asks to explore ideas, compare approaches, or develop a design.

Do not use it for clear bug fixes, small requested edits, routine maintenance, or work already governed by an approved specification.

## Workflow

### 1. Inspect available context

For an existing project, read the relevant code, documentation, and project instructions before asking questions. Do not ask for information the repository or conversation already provides.

Summarize only the findings that affect the decision:

- Current behavior and conventions.
- Constraints and compatibility requirements.
- Existing components that can be reused.
- Unknowns that could change the implementation.

### 2. Resolve the important unknowns

Ask only questions whose answers would materially change the result. Prefer one focused question at a time. When the choices are known, present two or three concrete options with their trade-offs and a recommendation.

Do not force a question when the request and project context point to one sensible solution. State the assumption and proceed.

### 3. Propose a proportionate design

For a small change, provide a short design in the conversation covering:

- Intended behavior.
- Affected components or boundaries.
- Important error, security, and compatibility considerations.
- Verification approach.

For substantial or high-risk work, write a design document only when the user requests one or when preserving the decision is valuable to the project. Follow the project's documentation location and naming conventions; do not invent a mandatory `docs/` structure.

### 4. Align before irreversible work

Seek explicit user confirmation only when an unresolved choice changes scope, user-visible behavior, data compatibility, cost, or risk. Clear requests and reversible implementation details do not require a separate approval gate.

After alignment, proceed directly or use the `writing-plans` skill when the task genuinely needs a multi-step implementation plan.

## Output quality

- Keep the discussion proportional to the decision.
- Separate known facts, assumptions, and recommendations.
- Preserve user decisions already made.
- Prefer existing project patterns and the smallest sufficient solution.
- Record rejected alternatives only when the trade-off will matter later.