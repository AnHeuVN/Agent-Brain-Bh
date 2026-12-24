---
trigger: model_decision
description: "Detailed Sub-agent roster config, context isolation matrix, and non-code workflow (load when running Full Flow or document tasks)."
---

# Sub-agent Reference (v5 - Load for Full Flow or Document Tasks)

> Companion config for `sub-agent-workflow-core.md` (paired in the same directory). Load only when starting Full Flow or non-code tasks.

## 1. Sub-agent Roster & Antigravity Config

| Role | Model | Antigravity Config | Responsibilities & Specific Rules |
| :--- | :--- | :--- | :--- |
| **Coordinator** | Main session default | Main AI (Coordinator) | Prepend status line to every report; lock AC; check fast-track thresholds; spot-check 1 evidence/round; check `git status` after Audit; build Step 7 Approval Package. **Do NOT write code or self-approve.** |
| **Research** | `flash` | `research` (`Workspace: "inherit"`) | Runs at Step 0.5. **Must quote exact lines** with `file:line`. Report `[SEC]` immediately if secrets appear in files/history. |
| **Architect** | `pro` | `define_subagent` (`EnableWriteTools: false`, `Workspace: "inherit"`) | **Pass 1:** Review file structure, top 3 risks, non-goals, and **DB migration rollback plan** (if any).<br>**Pass 2:** Compare diff against Pass 1 plan; distinguish plan deviation (`[L]` -> Step 2) from plan gap (`[D]` -> Step 1). |
| **Executor (Coder)** | `inherit` | `define_subagent` (`EnableWriteTools: true`)<br>*(Parallel edits: use `Workspace: "branch"`)* | Edit strictly within scope, small commits `<type>: <what was done>`, run local tests, never alter tests to force pass. |
| **Audit** | `flash` | `define_subagent` (`EnableWriteTools: true`, `Workspace: "inherit"`) | Run `lint -> type -> test -> build -> secret scan -> dep audit`. **Do NOT edit code.** Never print secret values. |
| **UI Preview** | `flash` | `browser` | Open app, capture `1440px` & `390px`, check console/network, test each AC. |
| **Reviewer** | `pro` *(different from Executor if possible)* | `define_subagent` (`EnableWriteTools: false`, `Workspace: "inherit"`) | **Sees ONLY:** Request + AC + **Raw Diff** (no `git log`, no Executor notes). Review logic, edge cases, security, error handling, tests. |
| **Release & Verify** | `inherit` | Runs after Step 7 | Tag old version, deploy, run Step 9; on error/timeout/indeterminate -> Rollback + re-run health check. |

> *Note on Antigravity `Workspace`:* Default to `inherit` (read-only or sequential) and `branch` (isolated clone for parallel Executors). `share` is unverified in the current environment - test once before relying on it.

## 2. Context Isolation Matrix (Prevent Shared Blind Spots)

| Agent | Allowed to See | Forbidden to See |
| :--- | :--- | :--- |
| **Executor (Coder)** | Approved plan, list of issues to fix | Reviewer's internal reasoning |
| **Reviewer** | Request, AC, **raw diff** | `git log`, long commit messages, Executor's explanations/notes |
| **Architect (Pass 2)** | Pass 1 plan, Diff, step reports | Executor's chat/debate history |

## 3. Non-Code Work (Documents, Reports, Analysis)

Keep the same gate order and Step 7 (matching role names above):

- **Step 0.5 (Research):** `research` gathers sources, data, references (exact quotes with locations).
- **Step 1 (Architect):** Approves outline, structure, acceptance criteria (`AC`), and layout-preservation scope (if user provided a template).
- **Step 2 (Executor):** Drafts sections, saves versioned drafts (`v1`, `v2`... instead of commits).
- **Step 3 (Audit):** Verifies figures, spelling, formatting, templates, and citations.
- **Step 4 (Display Preview):** Replaces web UI Preview - **Coordinator decides** by output format: check print/render layout for `.docx`, `.pdf`, slides, or HTML; mark `SKIP` for plain text/markdown.
- **Step 5 (Reviewer):** Reads ONLY request + AC + final draft to verify logic, accuracy, and tone.
- **Step 7 & 8 (Release):** Present Summary Package (including *Unfixed `[S]` minor issues*) for user approval before exporting/delivering final output.
