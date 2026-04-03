# Init Project Workflow

<critical>The workflow execution engine is governed by: {project-root}/_bmad/core/tasks/workflow.xml</critical>
<critical>You MUST have already loaded and processed: {installed_path}/workflow.yaml</critical>
<critical>Communicate all responses in {communication_language}</critical>

## Purpose

Initialize a new BMAD project with:
1. Project directory structure from scaffold template
2. Beads task tracking initialization
3. Project-level Beads epic issue creation
4. Updated project-context.md with Beads ID

---

<workflow>

<step n="0" goal="Detect operator identity and display name (silent, auto-run)">

<action>Detect operator identity from git config (these are safe read-only commands — run without prompting):</action>
// turbo
<action>Run: `git config user.email`</action>
<action>Store result as {{operator_email}}</action>
// turbo
<action>Run: `git config user.name`</action>
<action>Store result as {{git_user_name}}</action>

<check if="git config user.name returns a non-empty value">
  <action>Override {user_name} with {{git_user_name}} for this session</action>
</check>

<check if="git config user.email returns a valid email">
  <action>Extract CEC as the text before `@` and store as {{operator_cec}}</action>
</check>

</step>

<step n="1" goal="Gather project information">

<action>Greet {user_name} and confirm identity:</action>

**🚀 New Project Initialization**

<check if="{{operator_cec}} was detected">
  <output>✅ Detected operator: **{user_name}** / **{{operator_cec}}** (from {{operator_email}})</output>
  <action>Confirm with user: "Is this correct? (press Enter to accept or type your CEC)"</action>
  <check if="user provides different CEC">
    <action>Use the user-provided CEC as {{operator_cec}}</action>
  </check>
</check>

<check if="{{operator_cec}} was NOT detected">
  <output>⚠️ Could not detect operator identity from git config</output>
  <ask>Please enter your CEC (e.g., haynesa):</ask>
  <action>Store response as {{operator_cec}}</action>
</check>

This workflow will create a new BMAD project with:
- Standard project structure (PRD, architecture, stories, etc.)
- Beads task tracking integration
- Project-level epic issue for task hierarchy

<action>Elicit required information:</action>

**Project Name:** (e.g., "PCA Health Dashboard")
- Used in document titles and Beads issues

**Brief Description:** (1-2 sentences)
- What problem does this project solve?

**Project State:** (active / backlog)
- **Active**: Ready to start work now (appears in main nav)
- **Backlog**: Planned but not yet started (appears in Backlog section)

<action>Store as {{project_name}}, {{project_description}}, {{project_state}}</action>

<action>Validate {{project_state}} is either "active" or "backlog" (default to "active" if unclear)</action>

<action>Auto-generate {{project_id}} from {{project_name}}:</action>
- Convert to lowercase
- Replace spaces and special characters with hyphens
- Remove consecutive hyphens
- Example: "PCA Health Dashboard" → "pca-health-dashboard"

<action>Confirm with user: "Project ID will be: **{{project_id}}** (press Enter to accept or type a different ID)"</action>

<check if="user provides different ID">
  <action>Use user-provided ID instead, validate it is kebab-case</action>
</check>

</step>

<step n="2" goal="Check git branch status">

<action>Check current git branch:</action>
- Run: `git rev-parse --abbrev-ref HEAD`
- Store result as {{current_branch}}

<check if="{{current_branch}} equals 'main' OR {{current_branch}} equals 'master'">
  <output>⚠️ **You are currently on the {{current_branch}} branch**</output>
  <output>Best practice is to work on a feature branch for new projects.</output>
  
  <action>Generate branch name: `project/{{project_id}}`</action>
  <action>Store as {{feature_branch}}</action>
  
  <output>Creating and switching to branch: **{{feature_branch}}**</output>
  
  <action>Run: `git checkout -b {{feature_branch}}`</action>
  
  <check if="git checkout succeeds">
    <output>✅ Switched to new branch: {{feature_branch}}</output>
    <output>All project files will be created on this branch.</output>
  </check>
  
  <check if="git checkout fails">
    <output>❌ **Failed to create branch {{feature_branch}}**</output>
    <output>Possible reasons:</output>
    <output>- Branch already exists (try: `git checkout {{feature_branch}}`)</output>
    <output>- Uncommitted changes blocking checkout</output>
    <output>- Not in a git repository</output>
    <ask>Would you like to:</ask>
    <output>1. Resolve the issue and retry</output>
    <output>2. Continue on {{current_branch}} anyway (not recommended)</output>
    <output>3. Cancel initialization</output>
    
    <check if="user chooses retry">
      <action>GOTO step 2 to retry branch creation</action>
    </check>
    <check if="user chooses continue anyway">
      <output>⚠️ Proceeding on {{current_branch}} branch</output>
    </check>
    <check if="user chooses cancel">
      <action>HALT - User cancelled</action>
    </check>
  </check>
</check>

<check if="{{current_branch}} does NOT equal 'main' AND {{current_branch}} does NOT equal 'master'">
  <output>✅ Working on branch: **{{current_branch}}**</output>
</check>

</step>

<step n="3" goal="Check for existing project">

<action>Check if {output_folder}/{{project_id}} already exists</action>

<check if="project directory already exists">
  <output>⚠️ **Project directory already exists:** {output_folder}/{{project_id}}</output>
  <output>Options:</output>
  <output>1. Choose a different project ID</output>
  <output>2. Delete existing directory first (manual action)</output>
  <output>3. Cancel initialization</output>
  <ask>What would you like to do?</ask>
  
  <check if="user chooses different ID">
    <action>GOTO step 1 to get new project ID</action>
  </check>
  <check if="user chooses cancel">
    <action>HALT - User cancelled</action>
  </check>
</check>

</step>

<step n="4" goal="Copy scaffold template">

<action>Copy {template_path}/* to {output_folder}/{{project_id}}/</action>

<action>Files to copy:</action>
- _category_.json (Docusaurus sidebar configuration)
- bmm.yaml
- README.md
- product-brief.md
- prd.md
- architecture.md
- epics.md
- project-context.md
- tasks.mdx
- research/_category_.json
- sprint-status.yaml
- stories/.gitkeep

<action>Replace template placeholders in all files:</action>

| Placeholder | Value |
|-------------|-------|
| `{{PROJECT_NAME}}` | {{project_name}} |
| `{{PROJECT_ID}}` | {{project_id}} |
| `{{PROJECT_DESCRIPTION}}` | {{project_description}} |
| `{{PROJECT_STATE}}` | {{project_state}} |
| `{{DATE}}` | {date} |
| `{{OPERATOR_CEC}}` | {{operator_cec}} |
| `{{USER_NAME}}` | {{git_user_name}} (fallback: {user_name} from config) |
| `{{BEADS_EPIC_ID}}` | (leave as placeholder for now) |

<action>Rename artifacts to include project ID:</action>
- project-context.md → project-context-{{project_id}}.md
- product-brief.md → product-brief-{{project_id}}.md
- prd.md → prd-{{project_id}}.md
- architecture.md → architecture-{{project_id}}.md
- epics.md → epics-{{project_id}}.md

<output>✅ Project structure created at: {output_folder}/{{project_id}}/</output>

</step>

<step n="5" goal="Initialize Beads">

<action>Run: bd version (check if Beads is available)</action>

<check if="bd command fails">
  <output>❌ **Beads not installed**</output>
  <output>Install Beads with: `npm install -g @beads/bd`</output>
  <output>Then run: `cd {output_folder}/{{project_id}} ; bd init`</output>
  <action>Project created without Beads - user must initialize manually</action>
  <action>GOTO step 7</action>
</check>

<action>Change to project directory: {output_folder}/{{project_id}}</action>
<action>Run: bd init</action>

<check if="bd init succeeds">
  <output>✅ Beads initialized in project directory</output>
</check>

<check if="bd init fails">
  <output>⚠️ Beads initialization failed</output>
  <output>You may need to run manually: cd {output_folder}/{{project_id}} ; bd init</output>
  <action>Continue without Beads tracking</action>
  <action>GOTO step 7</action>
</check>

</step>

<step n="6" goal="Create project Beads epic">

<action>Run: bd create "{{project_name}}" --priority 0</action>
<action>Capture returned beads_epic_id from command output (e.g., "pca-a1b2")</action>

<check if="bd create succeeds">
  <output>✅ Project epic created: {{beads_epic_id}}</output>
  
  <action>Update files with beads_epic_id:</action>
  - Replace `{{BEADS_EPIC_ID}}` placeholder in project-context.md with actual {{beads_epic_id}}
  - Replace `{{BEADS_EPIC_ID}}` placeholder in bmm.yaml with actual {{beads_epic_id}}
  - Also add to sprint-status.yaml if it has beads_epic_id field
  
  <action>Save updated files</action>
</check>

<check if="bd create fails">
  <output>⚠️ Failed to create project Beads epic</output>
  <output>Create manually: bd create "{{project_name}}" --priority 0</output>
  <output>Then update project-context.md with the returned ID</output>
</check>

</step>

<step n="7" goal="Report completion">

<action>Display completion summary to {user_name}:</action>

**🎉 Project "{{project_name}}" Initialized!**

**Location:** `{output_folder}/{{project_id}}/`
**Operator:** {{operator_cec}}

**Files Created:**
- `bmm.yaml` - BMM config (auto-discovered by agents)
- `product-brief.md` - Vision and problem statement
- `prd.md` - Product Requirements Document
- `architecture.md` - Technical design
- `epics.md` - Epic and story breakdown
- `sprint-status.yaml` - Sprint tracking
- `project-context.md` - Project metadata
- `stories/` - Story files directory

**Beads Integration:**
- Beads ID: {{beads_epic_id}} (or "Not initialized" if failed)
- Task database: `.beads/issues.jsonl`

**Next Steps:**

1. **Edit `product-brief.md`** - Define the problem and vision
2. **Run PM agent** to create PRD from product brief
3. **Run Architect agent** to create architecture from PRD
4. **Edit `epics.md`** - Break down into epics and stories
5. **Run SM agent `[SP]`** - Generate sprint-status.yaml
6. **Run SM agent `[CS]`** - Create first story for development

**Quick Start Commands:**
```bash
cd {output_folder}/{{project_id}}
bd ready          # Show tasks ready for work
bd list           # Show all project tasks
```

</step>

</workflow>
