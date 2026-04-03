# Step 1: Elicit Project Details

## MANDATORY EXECUTION RULES (READ FIRST):

- ✅ ALWAYS gather all required variables before proceeding
- ✅ AUTO-DERIVE `project_id` from `project_name` (kebab-case) and confirm with user
- ✅ CHECK that `{project_dir}` does not already exist before proceeding
- ✅ YOU MUST ALWAYS SPEAK OUTPUT In your Agent communication style with the config `{communication_language}`

## EXECUTION PROTOCOLS:

- 🎯 Present a clear prompt for each required variable
- 💾 Validate inputs before moving on
- 🚫 FORBIDDEN to load next step until all variables are confirmed

## CONTEXT BOUNDARIES:

- Variables from workflow.md are available in memory
- Template is at `{template_path}`
- Output will go to `{project_dir}`

## YOUR TASK:

Gather the minimum required project metadata from the user.

## ELICITATION SEQUENCE:

### 1. Greet and Request Project Details

Present the following to the user:

"Welcome {{user_name}}! Let's initialize a new BMAD project.

I need a few details:

1. **Project Name** — human-readable name (e.g., "PCA Health")
2. **Project Description** — one-line summary of the project's purpose

I'll auto-generate the project ID from your project name."

### 2. Validate and Confirm

Once the user provides details:

- Derive `project_id` from `project_name` by converting to lowercase kebab-case
- Check if `{output_base}/{project_id}` already exists
  - If it exists: warn the user and ask if they want to choose a different name
- Present confirmation:

"Here's what I'll create:

| Field | Value |
|-------|-------|
| **Project Name** | {{project_name}} |
| **Project ID** | `{{project_id}}` |
| **Description** | {{project_description}} |
| **Location** | `{output_base}/{project_id}/` |

[C] Continue to scaffold the project
[E] Edit details"

### 3. Handle Edits

If user selects [E], loop back to elicitation for the specific field they want to change.

## SUCCESS METRICS:

✅ `project_name` collected and validated
✅ `project_id` derived and confirmed (no collision with existing directory)
✅ `project_description` collected
✅ User has explicitly confirmed all details

## FAILURE MODES:

❌ Proceeding without user confirmation
❌ Not checking for existing project directory
❌ Generating a `project_id` that isn't valid kebab-case

## NEXT STEP:

After user selects [C] to continue, load `./step-02-scaffold.md` to create the project structure.

Remember: Do NOT proceed to step-02 until user explicitly selects [C] and all variables are confirmed!
