# Cline Developer Skills Pack

Six reusable Agent Skills for Cline, designed for pragmatic development across PHP 8.2+, CodeIgniter 3, Laravel, browser JavaScript, Node.js, and Express.js.

## Included skills

| Skill | Use it for |
|---|---|
| `clean-code-simplicity` | Clear code, maintainability, and anti-overengineering decisions |
| `javascript-development` | Browser JavaScript and Node.js/Express implementation |
| `database-engineering` | SQL, schema design, indexes, transactions, and safe migrations |
| `api-development` | HTTP API contracts, validation, security, and integrations |
| `technical-documentation` | READMEs, API docs, runbooks, and troubleshooting guides |
| `safe-refactoring` | Behavior-preserving cleanup of existing and legacy systems |

Each skill is a self-contained directory with a `SKILL.md` and the required Cline YAML frontmatter. The `name` matches its directory name. The instructions are intended to be loaded on demand and kept focused.

## Installation

### Option A — Global install (all projects)

Use this if you want the skills available in every workspace.

**Windows PowerShell**

```powershell
$source = (Resolve-Path ".\cline-developer-skills").Path
$target = Join-Path $HOME ".cline\skills"
New-Item -ItemType Directory -Force -Path $target | Out-Null

Get-ChildItem $source -Directory | ForEach-Object {
    Copy-Item $_.FullName $target -Recurse -Force
}
```

**macOS / Linux**

```bash
mkdir -p "$HOME/.cline/skills"
cp -R ./cline-developer-skills/* "$HOME/.cline/skills/"
```

### Option B — Project install (one repository)

Run from the root of the target project.

**Windows PowerShell**

```powershell
$source = (Resolve-Path ".\cline-developer-skills").Path
$target = Join-Path (Get-Location) ".cline\skills"
New-Item -ItemType Directory -Force -Path $target | Out-Null

Get-ChildItem $source -Directory | ForEach-Object {
    Copy-Item $_.FullName $target -Recurse -Force
}
```

**macOS / Linux**

```bash
mkdir -p .cline/skills
cp -R ./cline-developer-skills/* .cline/skills/
```

If the pack is extracted somewhere else, replace the source path accordingly. Copy only the six skill directories; do not copy this README into the skills directory.

### Option C — Install individual skills

Copy only the desired skill folder into either:

- Global: `~/.cline/skills/<skill-name>/`
- Project: `<project-root>/.cline/skills/<skill-name>/`

For Windows, the global path is typically `C:\Users\<username>\.cline\skills\`.

## Enable and use in Cline

1. Open Cline in VS Code.
2. Open Cline settings and enable **Skills** if the feature is disabled. Depending on the Cline version, this is under **Settings → Features → Enable Skills**.
3. Open the Skills panel/tab and ensure the installed skills are enabled.
4. Reload the Cline panel or VS Code window if the skills do not appear immediately.
5. Invoke explicitly by typing `/` and selecting a skill, or describe a task matching its frontmatter description and let Cline select it.

Example prompts:

- `/clean-code-simplicity Review this implementation and remove unnecessary complexity without changing behavior.`
- `/javascript-development Fix this Express route's async error handling for the installed Express version.`
- `/database-engineering Review this MySQL migration for locking and data-loss risks.`
- `/api-development Design a version-compatible API endpoint with validation and authorization.`
- `/technical-documentation Update the README using only commands verified in this repository.`
- `/safe-refactoring Refactor this CI3 controller while preserving response and database behavior.`

## Suggested use and precedence

- Install globally for personal defaults that should follow you between projects.
- Install in `.cline/skills/` and commit to Git when the whole team should share the same guidance.
- Keep project-specific architecture, business rules, and deployment procedures in project documentation or additional project skills.
- Avoid duplicate skill names at global and project scope. Cline's precedence rules may cause one copy to take priority.
- Skills are on-demand instructions. They do not replace project-specific rules, tests, code review, or security review.

## Design policy encoded in this pack

The skills consistently instruct the agent to:
- inspect the actual repository, runtime, framework, and dependency versions first;
- prefer the smallest sufficient implementation;
- follow existing project conventions;
- avoid speculative abstractions and unnecessary dependencies;
- preserve public behavior and data by default;
- parameterize SQL and validate untrusted input;
- treat migrations and production operations as high risk;
- run proportionate tests and report only checks actually performed.

They do not force a particular architecture, ORM, package manager, test framework, or folder layout.

## Compatibility notes

The pack uses the Cline skill directory format documented by Cline: one directory per skill, with a `SKILL.md` containing YAML frontmatter (`name` and `description`) followed by Markdown instructions.

The instructions are framework-aware, not framework-locking. They tell the agent to inspect the project's actual versions. In particular, they warn against assuming Express 5 behavior in Express 4, assuming Laravel conventions in CodeIgniter 3, or using PHP/Node features unsupported by the deployed runtime.

## Updating

Edit the `SKILL.md` in the relevant skill folder. Keep each file focused, keep the frontmatter `name` identical to the directory name, and make descriptions specific enough for Cline to trigger the skill. Re-test with representative prompts after significant edits.

## Official reference

Cline Skills documentation: https://docs.cline.bot/customization/skills
