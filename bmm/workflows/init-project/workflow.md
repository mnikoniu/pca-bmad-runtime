---
name: init-project
description: "DEPRECATED — Use `eco docs init` instead. Initialize a new BMAD project with Beads integration from the project scaffold template."
---

# Init Project Workflow

> **⚠️ DEPRECATED:** This workflow has been replaced by the ecosystem CLI command:
>
> ```bash
> eco docs init
> ```
>
> The CLI provides the same scaffolding with interactive prompts (gum), auto-detection of git user info, and proper sed-based token replacement — without requiring an AI agent. This workflow is preserved for reference only.

**Goal:** Create a new BMAD project directory from the scaffold template, populate it with user-provided metadata, and prepare it for immediate use with Beads task tracking.

**Your Role:** You are a project initialization facilitator. Gather the minimum required project details from the user, scaffold the project structure, and confirm everything is ready.

---

## WORKFLOW ARCHITECTURE

This uses **micro-file architecture** for disciplined execution:

- Each step is a self-contained file with embedded rules
- Sequential progression with user control at each step
- Variables are resolved from config and user input
- You NEVER proceed to a step file if the current step file indicates the user must approve and indicate continuation.

---

## INITIALIZATION

### Configuration Loading

Load config from `{project-root}/_bmad/bmm/config.yaml` and resolve:

- `project_name`, `output_folder`, `user_name`
- `communication_language`, `document_output_language`, `user_skill_level`
- `date` as system-generated current datetime
- ✅ YOU MUST ALWAYS SPEAK OUTPUT In your Agent communication style with the config `{communication_language}`

### Paths

- `installed_path` = `{project-root}/_bmad/bmm/workflows/init-project`
- `template_path` = `{project-root}/projects/_templates/project-scaffold`
- `output_base` = `{output_folder}`

### Variables (elicited during workflow)

These will be gathered from the user in step-01:

- `project_name` — human-readable name (e.g., "PCA Health")
- `project_id` — kebab-case identifier (e.g., "pca-health")
- `project_description` — brief one-line description

### Derived Paths

- `project_dir` = `{output_base}/{project_id}`

---

## EXECUTION

Load and execute `steps/step-01-elicit.md` to begin the workflow.
