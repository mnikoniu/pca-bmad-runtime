# Create External Documentation

Generate customer-facing documentation from project requirements for `external/`.

## Purpose

Transform PRD user journeys and functional requirements into customer-facing documentation that:
- Lives in `external/docs/guides/{domain}/{feature}.md`
- Follows the established style guide (`external/STYLE_GUIDE.md`)
- Follows Cisco Technical Content Style Guide conventions (authoritative) as implemented in this repo
- Can be used during story verification

## Authoritative Style

Follow Cisco Technical Content Style Guide conventions as implemented in this repo:

- Primary guide: `external/STYLE_GUIDE.md`
- Cisco modules: `external/style/` (for example, `external/style/cisco-core-writing.md`)
- Personas (for voice + assumptions): `external/personas/`

## When to Run

- **During Solutioning**: Create draft external docs to validate requirements
- **During Implementation**: Refine docs as features are built
- **At Completion**: Finalize docs for release

## Prerequisites

- PRD must exist with user journeys and functional requirements
- Understanding of target feature domain

## Workflow Steps

### Step 1: Discover Project

1. Search for `**/project-context.md` to locate the project
2. Load project-context.md for metadata
3. Report findings:
   ```
   📁 Project: {project_name}
   📍 Location: {project_path}
   ```

### Step 2: Load and Analyze PRD

Load the PRD and extract customer-facing content:

**Key Sections to Extract:**
- Executive Summary → Feature overview
- User Journeys → How-to guides structure
- Functional Requirements → Feature capabilities
- Success Criteria → Expected outcomes

**Analysis Questions:**
- Who is the target user?
- What problem does this solve?
- What are the key user tasks?
- What are common pitfalls/errors?

Present analysis to user:
```
📊 PRD Analysis:

Target Users: {user_types}
Key Capabilities:
- {capability_1}
- {capability_2}
- {capability_3}

Suggested Documentation:
- Overview guide for {feature}
- How-to: {user_journey_1}
- How-to: {user_journey_2}

Proceed with this structure? [Y/N/Modify]
```

### Step 3: Determine Target Location

Confirm with user:

1. **Feature Domain**: Where does this feature belong?
   - `monitoring/` - Dashboards, widgets, alerts
   - `analysis/` - Analytics, trending, reporting
   - `inventory/` - Devices, topology, assets
   - `sensors/` - Agent management, deployment
   - `settings/` - Configuration, preferences
   - `guides/` - General how-to guides

2. **Feature Name**: What is the feature identifier?
   - Format: kebab-case (e.g., `health-dashboard`, `timeseries-widget`)

Target: `external/docs/guides/{domain}/{feature_name}.md`

### Step 4: Generate Customer Documentation

Create documentation following the style guide:

**Template Structure:**

```markdown
---
title: "{Feature Title}"
description: "{SEO-friendly description}"
sidebar_label: "{Short Label}"
---

# {Feature Title}

{Engaging introduction - what problem does this solve?}

## Overview

{Brief explanation of what users can do with this feature}

## Before You Begin

{Prerequisites, permissions, setup requirements}

## {Primary Task/How-To}

{Step-by-step instructions for the main user journey}

### Step 1: {Action}

{Clear instruction with expected outcome}

### Step 2: {Action}

{Continue with remaining steps}

## {Secondary Task/How-To} (if applicable)

{Additional user journeys from PRD}

## Configuration Options

{Available settings and their effects}

| Option | Description | Default |
|--------|-------------|---------|
| {option} | {description} | {default} |

## Troubleshooting

{Common issues and solutions extracted from PRD edge cases}

### {Issue}

**Symptom**: {what user sees}
**Solution**: {how to fix}

## Related Topics

- [{Related Feature}]({link})
- [{Related Guide}]({link})
```

**Style Requirements:**
- Use second person ("you")
- Be goal-oriented (what users accomplish, not just features)
- Include practical examples
- Avoid jargon; explain technical terms
- Include screenshots/diagrams where helpful (note placeholders)

### Step 5: Save and Integrate

1. **Save documentation**:
   ```
   external/docs/guides/{domain}/{feature_name}.md
   ```

2. **Note sidebar update** (manual step):
   ```
   Add to external/_app/sidebars.ts if needed
   ```

3. **Report completion**:
   ```
   ✅ External documentation created!
   
   📄 Created: external/docs/guides/{domain}/{feature_name}.md
   📚 Preview (optional): Run `cd external/_app && npm run start`
   Manual steps:
   - Review and refine content
   - Add screenshots where noted
   - Update external/_app/sidebars.ts if new section
   - Verify links work
   
   Use this doc during story verification to confirm
   feature behavior matches documentation.
   ```

## Style Guide Reference

Always follow `external/STYLE_GUIDE.md`:
- Tone and style: Cisco-authoritative (active voice, present tense, “you”), goal-oriented, and free of marketing language
- Lint: Run `vale --config=external/_app/.vale.ini <file>`
- Structure: Task-based, not feature-based
- Language: Clear, concise, no marketing fluff
- Code: Include examples that users can copy

## Success Criteria

- [ ] Documentation created at correct location
- [ ] Follows style guide tone and structure
- [ ] All PRD user journeys covered
- [ ] Troubleshooting section included
- [ ] User informed of manual follow-up steps
