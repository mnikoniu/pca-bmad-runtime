# BMAD Beads Conventions

This document defines the canonical conventions for integrating Beads issue tracking with BMAD workflows in the PCA ecosystem. **Beads is required** for all BMAD task tracking—all agents must follow these conventions.

## CLI Invocation

Always use the system-installed `bd` binary:

```bash
bd <command>
```

Verify installation with:
```bash
bd version
```

## Preflight Check

All implementation workflows (create-story, dev-story, code-review) must verify Beads availability:

```bash
bd version > /dev/null 2>&1 || { echo "ERROR: Beads not installed. Run: npm install -g @beads/bd"; exit 1; }
```

If Beads is unavailable, **halt the workflow** with a clear error message.

## Issue Hierarchy

BMAD maps its work breakdown structure to Beads hierarchical issues:

| BMAD Concept       | Beads Issue Type | Parent  | Example ID         |
|--------------------|------------------|---------|-------------------|
| **Project**        | `epic`           | None    | `pca-a3f8`        |
| **Epic**           | `task`           | Project | `pca-a3f8.E1`     |
| **Story**          | `task`           | Epic    | `pca-a3f8.E1.1`   |
| **Task**           | `task`           | Story   | `pca-a3f8.E1.1.1` |
| **Review Finding** | `bug` or `task`  | Story   | `pca-a3f8.E1.1.2` |

### Creating Hierarchical Issues

```bash
# Create project (top-level epic)
bd create "PCA Health Dashboard" --priority 0
# Returns: pca-a3f8

# Create epic under project
bd create "E1: User Authentication" --parent pca-a3f8
# Returns: pca-a3f8.E1

# Create story under epic
bd create "E1-S1: Login Flow" --parent pca-a3f8.E1
# Returns: pca-a3f8.E1.1
```

## Labels (Stage Tracking)

Use labels to track BMAD workflow stages:

| Label | Meaning |
|-------|---------|
| `bmad:stage:draft` | Story being refined |
| `bmad:stage:ready-for-dev` | Story ready for implementation |
| `bmad:stage:in-progress` | Currently being implemented |
| `bmad:stage:review` | Code complete, awaiting review |
| `bmad:stage:done` | Accepted and merged |

### Applying Labels

```bash
# Mark story as ready for development
bd update pca-a3f8.E1.1 --label "bmad:stage:ready-for-dev"

# Move to in-progress
bd update pca-a3f8.E1.1 --label "bmad:stage:in-progress" --status in_progress
```

### Additional Labels

| Label | Purpose |
|-------|---------|
| `bmad:type:bug` | Bug fix |
| `bmad:type:feature` | New feature |
| `bmad:type:tech-debt` | Technical debt |
| `bmad:priority:critical` | Urgent work |
| `bmad:blocked` | Blocked by external factor |

## Dependencies (Task Ordering & Blocking)

### Sequential Task Execution

When stories must be completed in order:

```bash
# S2 depends on S1
bd dep add pca-a3f8.E1.2 pca-a3f8.E1.1
```

### Review Blockers

When code review finds issues that block completion:

```bash
# Create review finding
bd create "Fix auth error handling" --parent pca-a3f8.E1.1 --label "bmad:type:bug"
# Returns: pca-a3f8.E1.1.1

# Block story on finding
bd dep add pca-a3f8.E1.1 pca-a3f8.E1.1.1
```

### Discovered Work

When implementation reveals new required work:

```bash
bd create "Add rate limiting" --deps discovered-from:pca-a3f8.E1.1
```

## Title Conventions

| Type | Format | Example |
|------|--------|---------|
| Project | `{Project Name}` | `PCA Health Dashboard` |
| Epic | `E{n}: {Epic Title}` | `E1: User Authentication` |
| Story | `E{n}-S{m}: {Story Title}` | `E1-S1: Login Flow` |
| Task | `{Task Description}` | `Implement JWT validation` |
| Bug | `[BUG] {Description}` | `[BUG] Fix token refresh` |

## Common Commands

### Work Discovery (for Dev Agent)

```bash
# Find ready work
bd ready --label "bmad:stage:ready-for-dev"

# Find ready work in specific project
bd ready --parent pca-a3f8
```

### Claiming Work

```bash
bd update pca-a3f8.E1.1 --status in_progress --label "bmad:stage:in-progress"
```

### Completing Work

```bash
bd close pca-a3f8.E1.1 --reason "Implementation complete, tests passing"
```

### Viewing Issue Details

```bash
bd show pca-a3f8.E1.1

# View all tasks in an epic
bd list --parent pca-a3f8.E1
```

## Linking Beads to BMAD Documents

Story files should include Beads metadata in YAML frontmatter:

```yaml
---
beads_project_id: pca-a3f8
beads_epic_id: pca-a3f8.E1
beads_story_id: pca-a3f8.E1.1
---
```

Or in a dedicated section:

```markdown
## Beads Tracking

- **Project ID**: `pca-a3f8`
- **Epic ID**: `pca-a3f8.E1`
- **Story ID**: `pca-a3f8.E1.1`
- **Tasks**: See `bd list --parent pca-a3f8.E1.1`
```

## Workflow Integration Points

### PM Agent
- No Beads interaction (strategy phase precedes task tracking)

### Architect Agent
- No Beads interaction (design phase precedes task tracking)

### Scrum Master (SM) Agent
- **Creates project issue** when initializing new project
- **Creates epic issues** during sprint planning
- **Creates story issues** during create-story workflow
- **Sets up sequential blockers** between dependent stories
- **Applies `bmad:stage:ready-for-dev`** when story is refined

### Developer (Dev) Agent
- **Starts from** `bd ready --label "bmad:stage:ready-for-dev"`
- **Claims work** with `bd update ... --status in_progress`
- **Creates task children** before implementation (optional granularity)
- **Closes task children** as completed
- **Files discovered work** with `--deps discovered-from:...`
- **Moves story to** `bmad:stage:review` when all tasks done

### Code Review
- **Creates review finding issues** as story children
- **Adds `blocks` dependencies** for high/medium findings
- **Story remains blocked** until findings resolved
- **Closes findings** when addressed

## Project Directory Structure

Each project has its own `.beads/` directory:

```
docs/projects/
├── pca-health/
│   ├── .beads/
│   │   ├── issues.jsonl
│   │   └── config.json
│   ├── product-brief.md
│   ├── prd.md
│   └── ...
└── external-docs-revamp/
    ├── .beads/
    └── ...
```

Initialize Beads in a new project:

```bash
cd docs/projects/<project-name>
bd init
```

## Persistence & Sync

- **Source of truth**: `.beads/issues.jsonl` (committed to git)
- **Local cache**: `.beads/beads.db` (gitignored, for fast queries)
- **Auto-sync**: Changes export after 5 seconds; git pull triggers import

Always commit Beads changes with your code:

```bash
git add .beads/issues.jsonl
git commit -m "chore: update beads task status"
```

## Error Handling

If a Beads command fails:

1. **Check installation**: `bd version`
2. **Check initialization**: `ls .beads/`
3. **Check git status**: Ensure `.beads/issues.jsonl` exists
4. **Re-initialize if needed**: `bd init`

Report persistent issues to the platform team.
