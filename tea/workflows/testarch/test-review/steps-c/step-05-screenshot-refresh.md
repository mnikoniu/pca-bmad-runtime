---
name: 'step-05-screenshot-refresh'
description: 'Refresh project screenshot artifacts after review when required'
---

# Step 5: Refresh Screenshot Artifacts

## STEP GOAL

Refresh browser screenshot artifacts for projects that treat screenshots as part of delivery when
this review workflow changed tracked outputs.

## MANDATORY EXECUTION RULES

- 📖 Read the entire step file before acting
- ✅ Speak in `{communication_language}`
- ✅ Use Playwright MCP for this refresh path when the project requires `playwright-mcp`
- ✅ Preserve earlier screenshots and append a new numbered image instead of overwriting history
- ✅ Always write or update capture metadata when a refresh is attempted or intentionally skipped

---

## EXECUTION PROTOCOLS:

- 🎯 Follow the MANDATORY SEQUENCE exactly
- 💾 Record outputs before proceeding
- 📖 This is the terminal step for the workflow

## CONTEXT BOUNDARIES:

- Available context: story/test artifacts, project delivery settings, generated review output
- Focus: post-review screenshot refresh only
- Limits: do not reopen earlier quality-evaluation steps

## MANDATORY SEQUENCE

**CRITICAL:** Follow this sequence exactly. Do not skip, reorder, or improvise.

## 1. Decide Whether a Refresh Is Required

- Check project delivery settings from `{project_config}` and/or `{project_context}`
- Continue only when screenshots are required for browser-visible changes and the preferred capture
  method is Playwright MCP
- Continue only when a story id or story file path is available to derive the per-story screenshot
  directory
- Determine whether this workflow changed files outside `{test_artifacts}` or updated story/test
  files (for example, inline comments, appended story sections, or other requested edits)
- If only the review report and review-only artifacts changed, preserve the existing screenshot set
  and stop here
- When in doubt whether the review changes affect the delivered UI state, refresh the screenshot

## 2. Capture the Refreshed UI State

- Use Playwright MCP to open the relevant browser-visible state for the reviewed story
- Save the refreshed image under the configured per-story screenshot directory using the next
  available numbered filename (for example, `02-post-review-refresh.png`)
- Do not delete or rename earlier screenshots; keep them as the audit trail for earlier workflow
  stages

## 3. Update Capture Metadata

- Write or update the configured metadata file beside the screenshots
- Include the story id, latest capture timestamp, capture status, and the full ordered screenshot
  filename list
- If capture cannot be completed because there is no renderable browser state or Playwright MCP is
  unavailable, record `failed` or `skipped` status with the reason instead of leaving the delivery
  record ambiguous

## 4. Completion Summary

Report:

- Whether post-review screenshot refresh was performed, skipped, or failed
- The screenshot artifact directory
- The metadata outcome and reason (if skipped or failed)

## 🚨 SYSTEM SUCCESS/FAILURE METRICS:

### ✅ SUCCESS:

- Step completed in full with required outputs

### ❌ SYSTEM FAILURE:

- Skipped sequence steps or missing outputs
  **Master Rule:** Skipping steps is FORBIDDEN.
