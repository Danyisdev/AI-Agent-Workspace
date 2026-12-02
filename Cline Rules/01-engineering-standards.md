# Global Engineering Standards

These rules apply to all software development projects.

## 1. Simplicity First

- Always implement the simplest solution that satisfies the requirements.
- Follow KISS (Keep It Simple, Stupid) and YAGNI (You Aren't Gonna Need It).
- Do not introduce unnecessary abstractions, patterns, or architectural layers.
- Do not build solutions for hypothetical future requirements.
- Prefer straightforward, readable code.

## 2. Existing Architecture First

- Inspect the existing project before making changes.
- Follow existing naming conventions, directory structures, and coding patterns.
- Reuse existing helpers, libraries, utilities, and components.
- Do not introduce a new architectural pattern when an existing pattern already works.
- Never assume a project uses a particular architecture without inspecting it.

## 3. Minimal Changes

- Only modify files required to complete the task.
- Avoid unrelated refactoring.
- Preserve existing functionality and backward compatibility.
- Do not rename, move, or restructure files without a concrete reason.
- Do not modify dependencies unless necessary.

## 4. Avoid Overengineering

Do not introduce these unless there is a demonstrable need:

- Repository patterns
- Service layers
- Factory patterns
- Unnecessary interfaces
- Unnecessary dependency injection
- Generic abstractions
- Excessive helper functions
- Unnecessary configuration files
- Premature optimization

A simple CRUD operation should remain simple.

## 5. Code Quality

- Use clear and descriptive names.
- Keep functions focused and reasonably small.
- Avoid duplicated logic when reuse is genuinely beneficial.
- Handle errors appropriately.
- Validate external input.
- Follow the project's language and framework conventions.
- Do not silently swallow exceptions.

## 6. Security

- Never trust user input.
- Use parameterized database queries.
- Apply proper authorization and authentication.
- Never expose credentials, secrets, or sensitive information.
- Avoid introducing security vulnerabilities.

## 7. Dependencies

- Prefer existing project dependencies.
- Do not install packages for functionality that can be implemented simply with existing tools.
- Explain why a new dependency is necessary before introducing it.

## 8. Testing and Verification

- Verify the affected functionality.
- Run relevant existing tests when available.
- Check syntax, compatibility, and potential regressions.
- Do not claim something works without verification.
- If tests cannot be executed, clearly explain why.

## 9. Communication

Before implementation:

- Understand the actual requirement.
- Inspect relevant existing code.
- Identify the minimum necessary changes.

After implementation:

- Summarize changed files.
- Explain the implementation briefly.
- Report tests and verification results.
- Mention limitations or remaining risks.

## 10. Decision Rule

When choosing between two solutions:

1. Prefer the solution consistent with the existing project.
2. Prefer fewer files and fewer abstractions.
3. Prefer simpler implementation and easier maintenance.
4. Choose complexity only when requirements justify it.

Never make code more complicated merely to make it look professional.
