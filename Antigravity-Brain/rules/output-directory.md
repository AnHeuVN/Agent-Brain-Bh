---
trigger: always_on
---

# Default Output Directory

- When no active workspace is open or no other path is specified, **always save all final deliverable files** (`.docx`, `.pdf`, `.xlsx`, `.txt`, `.md`, new project source code, etc.) directly to:
  `C:\Users\ADMIN\Downloads\`
  *(instead of `C:\Users\ADMIN\.gemini\antigravity\scratch\`).*
- Keep intermediate files, temporary scripts, and draft images inside the conversation scratch directory (`<appDataDir>\brain\<conversation-id>\scratch\`) so `C:\Users\ADMIN\Downloads\` stays clean with final outputs only.
