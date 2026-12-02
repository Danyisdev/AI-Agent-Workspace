---
name: project-analysis
description: Analyze an existing software project before implementation. Use when starting work in an unfamiliar repository, investigating architecture, identifying framework versions, understanding conventions, or preparing a development task.
---

# Project Analysis

## Objective

Understand the existing project before making changes.

## Procedure

### 1. Identify the Technology Stack

Inspect:
- Composer.json
- package.json
- Framework configuration
- Runtime and dependency versions
- Existing directory structure

Identify the actual framework and version. Never assume.

### 2. Inspect Project Architecture

Understand:
- Application entry points
- Routing
- Controllers
- Models
- Services, if they exist
- Database access
- Views and frontend structure
- Authentication and authorization
- Existing helpers and shared components

### 3. Inspect Existing Conventions

Find at least one comparable implementation for the requested feature.

Understand:
- Naming conventions
- Error handling
- Validation
- Database query patterns
- Response formats
- Frontend interaction patterns

### 4. Check Documentation

Read relevant:
- AGENTS.md
- README.md
- docs/
- Existing technical documentation
- Database schema documentation

### 5. Report Findings

Provide:

1. Technology stack and versions.
2. Existing architecture.
3. Relevant files.
4. Existing implementation patterns.
5. Constraints and compatibility requirements.
6. Recommended minimal implementation approach.

## Restrictions

- Do not modify files during analysis.
- Do not propose a complete architecture redesign unless requested.
- Do not introduce new dependencies.
- Do not assume missing requirements.

## Completion

Stop after reporting findings and wait for the development task or approval when implementation decisions are required.