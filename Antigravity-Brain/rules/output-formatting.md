---
trigger: always_on
---

# Output Formatting (Strict Black & White)

For all generated/exported documents (`.docx`, `.pdf`, `.xlsx`, etc.), **MUST** follow these rules:

1. **Font & Size:**
   - Use **Times New Roman** throughout.
   - Standard body size is **13pt** (headings may be bold/uppercase in Times New Roman).

2. **Colors (Black & White Only):**
   - **NEVER fill background/shading** for paragraphs, headings, boxes, or table cells (including table headers).
   - **NEVER use colored text**; all text, symbols, and table borders must be **black (`#000000`) on white (`#FFFFFF`)**.
   - For emphasis, use **bold**, *italic*, underline, or markers (e.g., `Ⓐ`, `Ⓑ`, `Ⓒ`, `Ⓓ`) only.

3. **Pre-Delivery Verification:**
   - **Always read/verify the actual exported file** (via script) before delivering to the user.
   - Ensure valid **UTF-8** encoding with no broken Vietnamese characters or mojibake.

4. **Dashes & Bullets:**
   - **NEVER** use round bullets (`•`, `◦`, `●`), en-dashes (`–`), or em-dashes (`—`).
   - **Use only hyphen (`-`)** for level-1 bullets and dashes.
   - **Use plus (`+`)** for level-2 sub-bullets.
