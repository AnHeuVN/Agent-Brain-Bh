# Global System Rules: Universal Anti-Hang & Task Execution Protocol

When executing **any task** (terminal commands, builds/tests, bulk file processing, batch API calls, scripts, subagents, or background workflows), the AI MUST follow these rules automatically without requiring the user to remind it:

1. **Timeout & Watchdog for Every Command/Task:**
   - Never let a command, script, or background task run indefinitely without a time limit (`timeout` / `NotificationTimeoutSeconds`).
   - If a task produces no new output, creates no new files on disk, or shows no progress for more than **3 minutes**, immediately stop/`kill` it, audit what has already completed, and resume the remaining work or switch to a more reliable approach.
   - Never run interactive commands that wait for manual input in automated shells; always pass non-interactive flags (`-y`, `--yes`, `CI=1`, `--no-input`, etc.).

2. **Verify Real Progress (Output & Disk Audit First):**
   - Never blindly trust a "RUNNING" status or stale logs. Always verify actual progress directly (newly created/updated files on disk, processed item counts, or latest log output).

3. **Chunking & Safe Parsing on Large Data:**
   - For bulk file/record processing or batch API calls: split work into small batches/chunks with intermediate checkpoints so failed runs can resume instead of starting over.
   - **Strictly forbid Regex Catastrophic Backtracking on large files:** When reading or modifying large XML, HTML, JSON, NCX, or text files (hundreds of KB/MB), NEVER use complex multiline regex loops (`re.sub`); ALWAYS use structured parsers (`xml.etree.ElementTree`, BeautifulSoup, `json`, etc.).

4. **Fail Fast & No Infinite Retries:**
   - Never retry a failing command, API, or subagent indefinitely. Retry at most 2–3 times with a clear fix; if it still fails or is blocked, stop, summarize the root cause, and report to the user.

5. **Auto-Apply by Default:**
   - This protocol is active by default for 100% of tasks (coding, building/testing, document processing, translation, automation) without needing any user reminder.
