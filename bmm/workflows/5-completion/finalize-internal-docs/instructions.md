# Finalize Internal Documentation

Archive completed project artifacts into polished internal documentation at `docs/internal/`.

## Purpose

When a project completes, its planning artifacts (PRD, architecture, etc.) should be distilled into permanent internal documentation that:
- Lives in `docs/internal/{domain}/{service}/design.md`
- Serves as the authoritative technical reference
- Is indexed in the internal portal

## Prerequisites

- Project must have completed implementation (or be ready for archival)
- Project artifacts must exist: architecture.md (required), prd.md (recommended)

## Workflow Steps

### Step 1: Discover Project

1. Search for `**/project-context.md` to locate the project
2. Load and parse project-context.md for metadata:
   - Project name
   - Beads epic ID
   - Related services/domains

3. Report findings:
   ```
   📁 Project: {project_name}
   📍 Location: {project_path}
   🔗 Beads: {beads_id}
   ```

### Step 2: Load Project Artifacts

Load all available project artifacts:

| Priority | Artifact | Purpose |
|----------|----------|---------|
| Required | `architecture.md` | Technical design foundation |
| Required | `prd.md` | Requirements context |
| Optional | `product-brief.md` | Vision and problem statement |
| Optional | `epics.md` | Implementation breakdown |
| Optional | `stories/*.md` | Implementation details |
| Optional | Retrospective notes | Lessons learned |

If `architecture.md` is missing, STOP and report:
```
❌ Cannot finalize documentation: architecture.md not found.
   Run `/architect` to create architecture documentation first.
```

### Step 3: Determine Target Location

Ask user to confirm or provide:

1. **Domain**: Where does this service belong?
   - `core-backend/` - Core API services (gather, fedex, aaa)
   - `collectors/` - Data collection services
   - `identity/` - Auth/identity services
   - `infrastructure/` - Platform infrastructure
   - `ui/` - Frontend services

2. **Service name**: What is the service identifier?
   - Default: Extract from project name or architecture.md
   - Format: kebab-case (e.g., `pca-health`, `adh-gather`)

Target: `docs/internal/{domain}/{service_name}/design.md`

### Step 4: Generate Design Document

Create a polished design document by synthesizing project artifacts:

**Template Structure:**

```markdown
---
title: "{Service Name} Design"
sidebar_label: "Design"
description: "{One-line description from PRD}"
---

# {Service Name}

> {Brief description from product-brief or PRD executive summary}

## Overview

{Synthesized from architecture.md overview section}

## Architecture

{Core architecture content from architecture.md}

### Key Components

{Component descriptions}

### Data Flow

{Data flow descriptions, diagrams if available}

## API Reference

{API endpoints if applicable, from architecture or PRD}

## Configuration

{Configuration options from architecture.md}

## Dependencies

{External dependencies and integrations}

## Operational Notes

{Deployment, monitoring, troubleshooting from architecture.md}

---

*Generated from project: {project_path}*
*Last updated: {date}*
```

**Synthesis Rules:**
- Prioritize architecture.md content for technical details
- Use PRD for context and requirements background
- Remove workflow-specific frontmatter (stepsCompleted, etc.)
- Ensure professional tone suitable for permanent documentation
- Include diagrams/images if referenced in source artifacts

### Step 5: Save and Update References

1. **Save design document**:
   ```
   docs/internal/{domain}/{service_name}/design.md
   ```

2. **Create _category_.json** (if new directory):
   ```json
   {
     "label": "{Service Display Name}",
     "position": {auto}
   }
   ```

3. **Update service registry** (if exists):
   - Add entry to `docs/internal/service-registry.md`

4. **Report completion**:
   ```
   ✅ Internal documentation finalized!
   
   📄 Created: docs/internal/{domain}/{service_name}/design.md
   📚 Portal: /internal/{domain}/{service_name}/design
   
   Next steps:
   - Review generated documentation
   - Consider running external docs workflow: `/tech-writer` → [FE]
   - Archive project: move to projects/_archived/
   ```

## Success Criteria

- [ ] Design document created at correct location
- [ ] Content synthesized from project artifacts
- [ ] Professional tone, no workflow artifacts
- [ ] _category_.json created if needed
- [ ] User informed of next steps
