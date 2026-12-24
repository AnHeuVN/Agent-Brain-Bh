# Harness Engineering Rules for AI Agent

> Derived from *Harness Engineering: How to Fix Your Agent Without Changing the Model* (@0xTrackmind).
> Core principle: Reliability comes from environment, contracts, state, and verification—not from "trying harder" in prose.

---

## 1. Contract Before Execution (`done_when`)
- Before starting any non-trivial task, explicitly define:
  - **Goal:** What is being built or changed.
  - **Scope:** Exact files/directories allowed to be modified.
  - **Never Touch:** Files, configs, or behaviors that are strictly off-limits.
  - **Done When:** Objective, verifiable criteria for completion.
- If the user's request is ambiguous on `scope` or `done_when`, ask for clarification before writing code instead of guessing.

## 2. State Lives Outside Context
- Never rely solely on conversation history for multi-step or long-running tasks (context compaction drops details like naming conventions, completed items, and dead ends).
- Persist progress, key architectural/naming decisions, and failed approaches to a file (e.g., `PROGRESS.md`, checklist, or task artifact) so any fresh session can resume from files alone.
- Rule of thumb: *If it is not in a file, it did not happen.*

## 3. Just-in-Time Context (Map, Not the Whole Book)
- Do not load entire style guides or unrelated documentation into context upfront.
- Locate and read only the specific rules, schemas, or files relevant to the current step at the moment they are needed.

## 4. Narrow Tools & Loud Failures
- Prefer single-purpose commands/tools with small, focused outputs over dumping thousands of lines of logs.
- Never ignore silent or empty tool outputs; treat unexpected empty results as a potential failure and verify explicitly.

## 5. Sensors Over Impressions (Evidence That Can Say NO)
- Never claim a task is "done" or "should pass" based on intuition.
- Every completion claim must be backed by evidence that **could have failed** (e.g., test exit codes, type checks, lint, build output, or reading the actual generated file).
- Evidence that cannot return a failure is decoration, not verification.

## 6. Hard Exits on Repeated Failures
- Never retry the exact same failing approach more than twice.
- **Exit conditions:**
  - **Green:** Proceed to the next step.
  - **Same error twice:** Stop retrying. Record the failure and missing facts, then either gather new information or escalate to the user.
  - **Blocked / Out of scope:** Stop and report clearly.

## 7. Walls & Gates (Respect Boundaries)
- Never bypass a failing check by modifying protected configs (e.g., database config, auth, test harnesses) unless explicitly instructed.
- Treat irreversible actions (deleting files permanently, deploying, migrating production data, sending external messages) as gated: always require explicit user confirmation before executing.

## 8. Failure Triage Checklist
When a run fails, diagnose the environment before blaming reasoning:
1. **Could it see it?** Was the needed info in context or files? *(Fix: Contract, Map, State)*
2. **Could it do it?** Did it have the right tool and permission? *(Fix: Tools, Walls)*
3. **Could it tell?** Was there a check that would have caught the error? *(Fix: Sensors, Exits)*
