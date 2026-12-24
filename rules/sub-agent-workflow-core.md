---
trigger: model_decision
description: Core multi-agent coding, audit, review, and release workflow (load when running Full Flow, Fast-Track code edits, or release verification).
---

# Sub-agent Workflow (Core v5)

> Project-specific rules (`.agents/rules/`, `GEMINI.md`, `AGENTS.md`) take precedence over this guide, **EXCEPT 3 inviolable gates**: (1) Emergency `[SEC]` handling, (2) User Release Approval (Step 7), (3) Rollback + Post-rollback Health Check (Step 9).
> For the sub-agent roster config, context isolation matrix, or non-code workflows: read the companion `sub-agent-workflow-ref.md` in this same `rules/` directory.

## 0. Fast-Track & Mid-Flight Escalation

- **Fast-track:** Applies ONLY when ALL hold: edits **<= 2 files**, total changed lines (**added + deleted**) **<= 50 lines**, and **NO** touch to auth, DB/migration, payments, security, public APIs, CI/CD, `.env`, or Docker.
  - *Flow:* `Coordinator (lock AC) -> Execute -> Audit -> (UI Preview if UI files changed) -> Local Done`.
  - *Fast-track loop limit:* Max **2 fix attempts** (at Audit or UI Preview). If still failing after 2 fixes -> **Stop fast-track, auto-escalate to Full Flow** (from Step 1).
  - *Intentional trade-off:* Fast-track skips Reviewer to save tokens and latency; **"Local Done" is NOT release-ready; releasing still requires Step 7**.
  - *Mid-flight escalation:* If the diff exceeds thresholds (> 2 files or > 50 lines) or touches sensitive areas -> **Stop immediately**, switch to Full Flow (from Step 1).

## 1. Full Flow Diagram

```text
[0] Coordinator (lock AC) --> [0.5] Research (flash) gather context
        |
[1] Architect (Pass 1) approves PLAN --(REPLAN)--> back to [0]
        | APPROVED
[2] Executor (Coder) writes code --> new commit
        |
[3] Audit (lint, type, test, build, secret scan, dep audit + `git status`)
        | PASS
[4] UI Preview (only if diff has UI files, use `browser`)
        | PASS
[5] Independent Reviewer (sees ONLY: request + AC + raw diff, no `git log`)
        | PASS
[6] Architect (Pass 2) FINAL sign-off --(Plan gap / Wrong direction [D])--> back to [1] (+1 round)
        | READY                       --(Code deviates from plan [L])------> back to [2] (+1 round)
[7] * USER reviews Summary Package & replies "agree" (locked to commit hash) *
        |
[8] Release (record old stable tag/version before running)
        |
[9] Live Verification (health check, smoke test, 5-min clean logs)
        | Error / Timeout / Indeterminate
        +--> Rollback NOW to old tag --> Re-run health check --> Architect classifies root cause:
                                                                 |-- Design flaw [D] --> back to [1]
                                                                 +-- Code/config bug [L] --> back to [2]
```

## 2. Status Line, Error Rules & Budget

- **Mandatory Coordinator Status Line:** Every Coordinator report/transition MUST start with:
  `Round <X>/3 | pro <A>/10 | agent <B>/15 | commit <hash>`
  *(Missing this line = protocol violation.)*

- **Emergency `[SEC]` (Secret Leak):** If a secret (key, token, `.env`, credential) appears at **any step** (including in git history or tool output):
  1. **STOP PIPELINE IMMEDIATELY.**
  2. **NEVER print raw secret values** in handoff reports (only cite `file:line`).
  3. Instruct the user to **revoke & rotate the key** immediately.
  4. **Resume condition:** After user confirms key rotation (and removal from code/history), pipeline **resumes at the exact stopped step** (no full restart), and `[SEC]` incidents do not count toward the 3-round limit.

- **Error Classification:**
  - **`[D]` Design:** Wrong architecture/direction, incomplete plan -> `FAIL`, back to **Step 1** (+1 round).
  - **`[L]` Major:** Test/build fail, logic bug, missing AC, plan deviation -> `FAIL`, back to **Step 2** (+1 round, re-run from Step 3).
  - **`[S]` Minor:** Lint/typo, pixel shift, color/copy tweak -> At Audit/UI: fix + re-run **only the failed step + Audit** (skip Reviewer only if Coordinator verifies diff is 100% `.css`/`.scss` or display text; **still re-run Step 4 UI Preview**). At Reviewer: log under *Unfixed Minor Issues*, non-blocking.

- **Limits & Budget:**
  - **1 round** = 1 fix cycle with a new commit (returning to Step 1 still counts +1 round, never resets).
  - Max **3 rounds** total; **2 consecutive rounds with the same error -> stop early**.
  - Default caps: **10 `pro` calls** and **15 sub-agent calls**. **Counting rule:** Every sub-agent call counts toward the budget, **including retries after failure/timeout**. Hit cap -> stop and ask user to extend or narrow scope.
  - Sub-agent timeout / empty / malformed output -> `FAIL`, retry at most once; still fails -> stop and report to user.

## 3. Pass Criteria & Verification

- **Step 3 (Audit):** List exact commands run (`lint`, `type`, `test`, `build`, secret scan, dep audit). Missing test/lint -> note `"NOT CONFIGURED"` under Risks. Run `git status --porcelain` after Audit: modified source files -> `FAIL`.
- **Step 4 (UI Preview):** Diff includes `.tsx`, `.jsx`, `.vue`, `.svelte`, `.html`, `.css`, `.scss`. Pass requires `1440px` & `390px` screenshots, 0 console errors, no unexpected 4xx/5xx requests, AC flows verified.
- **Step 7 (Release Approval Package):** Coordinator compiles reports and sends user all 5 items: (1) Result per AC, (2) **Unfixed `[S]` minor issues** (from Audit, UI Preview, Reviewer), (3) Remaining risks, (4) Rollback plan (state DB migration rollback or *"CANNOT AUTO-ROLLBACK"*), (5) **Release commit hash** (valid ONLY for this hash). **Silence / no reply = NOT APPROVED** — never assume implicit consent.
- **Step 9 (Verify & Rollback):** Health check `200`, smoke test pass, first 5 min logs clean. **Timeout or indeterminate -> treat as FAIL and Rollback immediately.** After rollback, re-run health check to confirm stability, then Architect classifies `[1]` vs `[2]`.
- **Spot-check:** Each round, Coordinator independently re-runs/opens at least 1 piece of evidence.

## 4. Standard Handoff Template (Missing "Evidence" = FAIL)

```markdown
## HANDOFF REPORT
- Agent: <role> | Round: <0-3> | Commit/Tag: <hash/tag>
- Result: PASS | FAIL
- Done: <max 5 lines>
- Evidence: <command output, screenshot path, or exact file:line quote (NO secret values)>
- Issues (if any): [SEC|D|L|S] <description> | <file:line> | <suggested fix>
- Remaining risks: <list or "none">
```
