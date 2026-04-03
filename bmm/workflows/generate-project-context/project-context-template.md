---
project_name: '{{project_name}}'
user_name: '{{user_name}}'
date: '{{date}}'
sections_completed: ['technology_stack']
existing_patterns_found: { { number_of_patterns_discovered } }
---

# Project Context for AI Agents

_This file contains critical rules and patterns that AI agents must follow when implementing code in this project. Focus on unobvious details that agents might otherwise miss._

---

## Technology Stack & Versions

_Documented after discovery phase_

## Critical Implementation Rules

_Documented after discovery phase_

## Documentation Link Convention

- Use portable relative Markdown links such as `../architecture.md` or `./stories/story-1.md`.
- Do not use repo-root-style paths like `projects/foo/...` inside Markdown links.
- Do not use machine-specific filesystem paths like `/Users/...` or `file:///...`.
- If a target document is not checked into the repo yet, mention it as plain text instead of creating a broken link.

## External Governance Dependencies

_Document any upstream governance or decision systems this project depends on before planning or implementation begins._

For each dependency, capture:

- system name and purpose
- when agents must refresh or pull its context
- working directory or repository path
- exact command to run
- output artifact or schema produced
- how to interpret the result in downstream docs and decisions

Example:

- Atlas governance context
- Refresh before research, product briefs, PRDs, architecture, or seeding work that depends on governed scope
- Working directory: `docs/atlas/app`
- Command: `npm run cli:context-extract`
- Output: `pull-context.schema.json` compatible JSON on stdout
- Interpretation: ratified decisions are governing; unratified decisions are advisory and must be labeled accordingly
