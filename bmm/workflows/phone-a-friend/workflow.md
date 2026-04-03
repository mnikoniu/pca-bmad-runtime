# Phone-a-Friend Workflow

📞 **Phone-a-Friend** lets you escalate questions to domain experts via Slack.

## Prerequisites

- You must be authenticated with GCP: `gcloud auth login`
- You must have invoker access to the PHAF function (members of `pca-team-rnd` have access)

## Workflow

### Step 1: Soft Knowledge Base Gate

Before phoning a friend, confirm you've searched existing resources:

**Have you searched these knowledge bases?**
- [ ] Notion documentation
- [ ] Git repositories (code search)
- [ ] Asana tasks/projects

If you haven't searched and want to proceed anyway, continue to Step 2.

### Step 2: Gather Context

Collect the following information:

1. **Question**: What specifically do you need help with?
2. **Context Summary**: How did you get here? What have you tried?
3. **Decision Options** (if applicable): What options are you considering?
4. **Urgency**: Is this blocking your work? (blocking/non-blocking)

### Step 3: Find Expert

```bash
// turbo
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{"action": "users", "query": "EXPERT_NAME_HERE"}' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq '.users[] | {cec, real_name, display_name}'
```

### Step 4: Preview & Confirm Request

| Field | Value |
|-------|-------|
| **Expert(s)** | `EXPERT_CEC` (or multiple: `["cec1", "cec2"]`) |
| **Question** | YOUR_QUESTION |
| **Context** | YOUR_CONTEXT |
| **Decision Options** | OPTION_A vs OPTION_B |
| **Project** | PROJECT_NAME |
| **Repo(s)** | `https://github.com/Accedian/REPO` (comma-separated if multiple) |
| **Branch** | BRANCH_NAME (optional) |
| **Docs Path** | path/to/relevant/docs (optional) |
| **Urgency** | blocking / non-blocking |

### Step 5: Create PHAF Session

**Auto-detect operator CEC before create:**

1. Read `operator_cec` from the project `bmm.yaml` (set by `init-project`).
2. Optionally cross-check with active GCP identity:

```bash
gcloud auth list --filter=status:ACTIVE --format="value(account)"
```

Extract CEC from email (left side of `@`).
3. If `operator_cec` is missing in `bmm.yaml`, use the active GCP email-derived CEC.
4. If neither source is available, prompt the operator for their CEC.


```bash
// turbo
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{
    "action": "create",
    "operator_cec": "OPERATOR_CEC",
    "expert_cec": "EXPERT_CEC",
    "expert_cecs": [],
    "question": "YOUR_QUESTION",
    "context": "YOUR_CONTEXT",
    "decision_options": "OPTION_A vs OPTION_B",
    "project_name": "PROJECT_NAME",
    "repo_url": "https://github.com/Accedian/REPO",
    "branch": "BRANCH_NAME",
    "docs_path": "path/to/docs",
    "urgency": "blocking",
    "workflow": "CURRENT_WORKFLOW_NAME"
  }' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq
```

### Step 5.5: Save Session State File

```bash
bash .windsurf/hooks/phaf-session.sh save \
  --channel-id "CHANNEL_ID" \
  --channel-url "CHANNEL_URL" \
  --question "YOUR_QUESTION" \
  --context "YOUR_CONTEXT" \
  --decision-options "OPTION_A vs OPTION_B" \
  --repos "https://github.com/Accedian/REPO,https://github.com/Accedian/OTHER_REPO" \
  --branch "BRANCH_NAME" \
  --operator-cec "OPERATOR_CEC" \
  --expert-cecs "EXPERT_CEC,EXPERT_CEC_2" \
  --urgency "blocking" \
  --agent "architect" \
  --workflow-step "create-architecture" \
  --decision-point "DECISION_POINT" \
  --project "PROJECT_NAME"
```

This writes `.phaf/sessions/{channel_id}.json` and ensures `.phaf/` is gitignored.

### Step 6: Continue Working (Hook-Based Auto Detection)

`.windsurf/hooks/phaf-check.sh` runs after each Cascade response and checks pending sessions automatically.

- Operator does not need to manually poll in normal flow.
- Resolution appears as `.phaf/resolved-{channel_id}.md` on next interaction.

### Step 6.5: List Your Sessions (Optional)

```bash
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{"action": "list"}' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq '.sessions'
```

### Step 7: Check for Resolution (Backup Only)

```bash
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{"action": "check", "channel_id": "CHANNEL_ID"}' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq
```

### Step 7.5: Generate ADR + Project Log Entry

```bash
bash .windsurf/hooks/phaf-generate-adr.sh CHANNEL_ID PROJECT_DIR
```

This creates:
- `{project-dir}/adr/phaf-{YYYY-MM-DD}-{slug}.md`
- `{project-dir}/phone-a-friend-log.md` (append)

Then it removes:
- `.phaf/resolved-{channel_id}.md`
- `.phaf/sessions/{channel_id}.json`

### Step 8: Get Full History (Optional)

```bash
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{"action": "history", "channel_id": "CHANNEL_ID"}' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq '.messages'
```

### Step 9: Resolve & Archive (Explicit)

```bash
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{
    "action": "resolve",
    "channel_id": "CHANNEL_ID",
    "resolution_summary": "BRIEF_SUMMARY_OF_THE_DECISION",
    "project_name": "PROJECT_NAME",
    "question": "ORIGINAL_QUESTION",
    "expert_cec": "EXPERT_CEC",
    "urgency": "blocking|non-blocking",
    "suggested_next_expert": "SUGGESTED_EXPERT_FOR_NEXT_TIME",
    "auto_archive": true
  }' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq
```

Cleanup local session state:

```bash
bash .windsurf/hooks/phaf-session.sh cleanup CHANNEL_ID
```

### Step 10: Archive Session (Manual)

```bash
curl -s -X POST \
  -H "Authorization: Bearer $(gcloud auth print-identity-token)" \
  -H "Content-Type: application/json" \
  -d '{
    "action": "archive",
    "channel_id": "CHANNEL_ID",
    "resolution_summary": "FINAL_DECISION_SUMMARY"
  }' \
  https://us-central1-npav-172917.cloudfunctions.net/bmad-phone-a-friend | jq
```
