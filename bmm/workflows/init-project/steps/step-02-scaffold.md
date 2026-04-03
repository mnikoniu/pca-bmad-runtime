# Step 2: Scaffold Project

## MANDATORY EXECUTION RULES (READ FIRST):

- ✅ ALL variables from step-01 must be resolved before executing
- ✅ COPY template directory, then replace ALL placeholder tokens
- ✅ VERIFY the scaffolded structure after creation
- ✅ YOU MUST ALWAYS SPEAK OUTPUT In your Agent communication style with the config `{communication_language}`

## EXECUTION PROTOCOLS:

- 🎯 Copy the entire template directory structure first
- 📝 Replace all template tokens in every file
- ✔️ Verify the result and present summary to user
- 🚫 FORBIDDEN to skip token replacement in any file

## CONTEXT BOUNDARIES:

- `project_name`, `project_id`, `project_description` — from step-01
- `template_path` — project scaffold template directory
- `project_dir` — target output directory
- `date` — system-generated current datetime

## YOUR TASK:

Create the project directory from the scaffold template and replace all placeholder tokens.

## SCAFFOLDING SEQUENCE:

### 1. Copy Template

Copy the entire `{template_path}` directory to `{project_dir}`.

### 2. Replace Template Tokens

In every file within `{project_dir}`, replace:

| Token | Value |
|-------|-------|
| `{{PROJECT_NAME}}` | `{project_name}` |
| `{{PROJECT_ID}}` | `{project_id}` |
| `{{PROJECT_DESCRIPTION}}` | `{project_description}` |
| `{{DATE}}` | `{date}` |
| `{{BEADS_EPIC_ID}}` | (leave empty or set to `TBD` — user can populate later) |
| `{{PROJECT_STATE}}` | `active` |
| `{{NOTES}}` | (leave empty) |

### 3. Create Additional Directories

Ensure the following directories exist within `{project_dir}`:

- `stories/` (should come from template, verify)
- `research/` (should come from template, verify)

### 4. Verify and Present Result

List the created files and present to the user:

"Project **{{project_name}}** has been initialized!

**Location:** `{project_dir}/`

**Created files:**
{{list_of_files}}

**Next steps:**
1. Review and update `project-context.md` with project-specific details
2. Start with `product-brief.md` to define vision and problem statement
3. Use `bd create` to start tracking tasks with Beads

Your project is ready for BMAD workflows."

## SUCCESS METRICS:

✅ Template directory fully copied to `{project_dir}`
✅ All `{{PLACEHOLDER}}` tokens replaced in every file
✅ Directory structure verified and complete
✅ Summary presented to user with next steps

## FAILURE MODES:

❌ Leaving unreplaced `{{PLACEHOLDER}}` tokens in files
❌ Missing files or directories from template
❌ Overwriting an existing project directory
❌ Not verifying the final structure
