---
name: code-review-bh
description: Unified multi-axis code review, lazy-senior minimalism (Ponytail), and behavior-preserving code simplification. Use before merging any change, when reviewing code/PRs/diffs (even inline), when pushing back on over-engineering/unneeded dependencies, or when refactoring and reducing complexity of working code.
---

# Code Review-BH (`code-review-bh`)

Multi-dimensional code review, **Ponytail** anti-over-engineering discipline ("the best code is the code never written"), and behavior-preserving code simplification in one skill.

**Approval standard:** Approve a change when it definitely improves overall code health, even if it isn't perfect. Don't block a change because it isn't how you would have written it.

## 0. Ponytail Minimalism Modes (Anti-Over-Engineering)

Before writing or approving code, apply the smallest complete change that solves the real problem.

| Mode | Trigger | Behavior |
| :--- | :--- | :--- |
| **lite** | `lite` | Build what was asked, and briefly call out a smaller alternative. |
| **full** *(default)* | default | Implement/recommend the smallest complete change; note what was skipped and any real risks. |
| **ultra** | `ultra` | Question the premise first; push back on speculative features, layers, or dependencies before coding. |

**Strict safety guardrails (never cut these to save lines):**
- Input validation and sanitization at system boundaries
- Error handling and failure paths
- Authentication, authorization, and security checks
- Accessibility semantics (`aria-*`, keyboard focus, labels)

**Ponytail review lens (`ponytail-review`):** explicitly hunt for:
1. Reinvented standard library or existing canonical repo helpers
2. Speculative abstractions (helpers/wrappers/interfaces built for only 1 caller)
3. Unneeded new dependencies (every dependency is a maintenance/security liability)
4. Dead abstractions, pass-through wrappers, and unused config flags

## 1. The Five-Axis Review

### Correctness
- Matches spec/task requirements; edge cases (null, empty, boundaries) and error paths handled.
- Tests verify behavior (not implementation details) and would catch regressions.
- No off-by-one errors, race conditions, or state inconsistencies.

### Readability & Simplicity
- Descriptive, consistent names (no `temp`, `data`, `result` without context).
- Straightforward control flow (avoid deep nesting or nested ternaries).
- **Could this be done in fewer lines?** (1000 lines where 100 suffice is a failure.)
- **Are abstractions earning their complexity?** (Don't generalize until the third use case.)
- No dead artifacts (`_unused`, compat shims, `// removed` comments).
- Flag conditionals bolted onto unrelated flows or repeated conditionals on the same shape (missing model/dispatcher).

### Architecture
- Follows existing patterns; clean module boundaries; no circular dependencies.
- **Does this refactor reduce complexity or just relocate it?** Count concepts a reader must hold; prefer deleting an abstraction over polishing it.
- Keep feature-specific logic out of shared modules; reuse existing canonical helpers.
- Make type boundaries explicit (question gratuitous `any`/casts and silent fallbacks).

### Security
- Validate/sanitize external inputs at boundaries; treat APIs, logs, user content, and config files as untrusted.
- No secrets in code, logs, or VCS.
- AuthN/AuthZ checked; SQL parameterized; outputs encoded against XSS.
- Dependencies from trusted sources with no known vulnerabilities.

### Performance
- No N+1 queries, unbounded loops, or unconstrained data fetching.
- Async where appropriate; pagination on list endpoints.
- No unnecessary UI re-renders or heavy allocations in hot paths.

## 2. Structural Remedies

When flagging a structural issue, propose the concrete move — not just the complaint:
- Replace chained conditionals with a typed model or explicit dispatcher.
- Collapse duplicate branches into a single clear flow.
- Separate orchestration from business logic.
- Move feature-specific logic out of shared modules into the owning package.
- Reuse the canonical helper instead of a near-duplicate.
- Make type boundaries explicit so downstream branching disappears.
- Delete pass-through wrappers that add indirection without clarifying the API.
- Extract a helper or decompose an oversized file (`~1000` total lines) *before* adding more.

## 3. Code Simplification & Refactoring

See `references/code-simplification.md` for full pattern tables and TypeScript/Python/React examples.
- **Preserve behavior exactly:** identical inputs, outputs, side effects, error paths, and edge cases; existing tests pass unmodified.
- **Chesterton's Fence:** check callers, edge cases, and `git blame` before removing or rewriting anything.
- **Clarity over cleverness:** replace 3+ nesting levels with guard clauses/early returns; replace nested ternaries with clear `if`/lookup maps.
- **Scope:** simplify only target/recently changed code; separate refactoring PRs from feature PRs (use codemods for >500-line refactors).

## 4. Change Sizing & Descriptions

- **Target diff sizes:** `~100` lines good | `~300` acceptable (single logical change) | `~1000+` split it (Stack / By file group / Horizontal / Vertical).
- **Watch total file size:** when a diff grows an already-large file (`~1000` lines), decompose first.
- **Descriptions:** short imperative first line (*"Delete the FizzBuzz RPC"*), body explaining *what* and *why* (context, decisions, trade-offs, test refs). Never write vague summaries like *"Fix bug"* or *"Add convenience functions"*.

## 5. Review Process

1. **Understand context:** what the change accomplishes, which spec it implements, and expected behavior change.
2. **Review tests first:** verify coverage of behavior and edge cases. Optionally invert a key condition (`&&` ↔ `||`, drop negation) to confirm tests actually fail; restore immediately after.
3. **Walk the implementation:** apply Ponytail lens + Five-Axis Review per changed file.
4. **Categorize findings (verify before reporting):** check callers/guards first; separate pre-existing defects from regressions; zero findings is valid.
   - *(no prefix)* — **Required** (must address before merge)
   - **Critical:** — blocks merge (security, data loss, broken functionality)
   - **Optional:** / **Consider:** — helpful suggestion
   - **Nit:** — minor style/formatting preference
   - **FYI** — informational context only
   - **Lead with leverage:** correctness/security first, then structural regressions/simplifications, then nits.
5. **Verify the verification:** confirm clean checkout on the reviewed ref (`git status --short`, `git rev-parse HEAD`) before running checks. Review tests, build, and manual/UI screenshots.

## 6. Dead Code Hygiene & Honesty

- **Dead code:** list unreachable/unused code explicitly and **ask before deleting** when uncertain.
- **Honesty:** never rubber-stamp (`LGTM` without evidence); don't soften real bugs; quantify impact where possible (*"~50ms per item"*); push back constructively on flawed approaches; comment on code, not people.
- **Disagreement hierarchy:** (1) technical facts & data > (2) style guides > (3) engineering principles > (4) codebase consistency. Don't accept *"I'll clean it up later"* without a tracked issue.

## 7. Dependency Discipline

**Before adding a dependency:** (1) Can stdlib/existing stack solve it? (2) Bundle size impact? (3) Actively maintained? (4) Known vulnerabilities (`npm audit`)? (5) Compatible license?

**Upgrading existing dependencies:** read changelog (not just version number), one package per change, verify green suite before & after, review transitive lockfile diff, never hand-edit lockfiles.

## 8. Review Checklist Template

```markdown
## Review: [PR/Change title]
- **Mode:** Ponytail (lite | full | ultra)
- **Context:** [what & why]
- **Correctness:** [ ] spec match  [ ] edge cases  [ ] error paths  [ ] tests
- **Simplicity & Ponytail:** [ ] smallest complete change  [ ] no reinvented stdlib  [ ] no speculative abstractions/deps
- **Architecture:** [ ] existing patterns  [ ] reduces complexity  [ ] file size healthy
- **Security:** [ ] no secrets  [ ] input validated  [ ] no injection  [ ] auth checked
- **Performance:** [ ] no N+1  [ ] bounded ops  [ ] pagination where needed
- **Verification:** [ ] tests pass  [ ] build succeeds  [ ] ref & diff checked
- **Verdict:** [ ] Approve  |  [ ] Request changes
```

## 9. See Also (Local References)

- `references/code-simplification.md` — full simplification patterns & TS/Python/React examples
- `references/shared/agent-first-clis.md` — parseable, non-interactive static-analysis commands
- `references/shared/security-checklist.md` — detailed security review checks
- `references/shared/performance-checklist.md` — detailed performance review checks

## 10. Reference Sources

- **ponytail (`DietrichGebert/ponytail`):** https://github.com/DietrichGebert/ponytail - Lazy-senior minimalism modes (`lite`/`full`/`ultra`), `ponytail-review` lens, and strict safety guardrails.
- **agent-skills (`addyosmani/agent-skills`):** https://github.com/addyosmani/agent-skills/tree/main/skills/code-review-and-quality - Five-axis review, change sizing, structural remedies, and dependency discipline.
- **Claude Code Simplifier (`anthropics/claude-plugins-official`):** https://github.com/anthropics/claude-plugins-official/blob/main/plugins/code-simplifier/agents/code-simplifier.md - Behavior-preserving code simplification workflow.
- **Agent-Brain-Bh (Master Repo):** https://github.com/AnHeuVn/Agent-Brain-Bh/tree/main/Antigravity-Brain/skills/code-review-bh - Canonical consolidated distribution of `code-review-bh`.
