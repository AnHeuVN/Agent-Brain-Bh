---
name: humanizer-bh
description: "Use when the user asks to humanize AI text, academically paraphrase Vietnamese text or Word (.docx) files to reduce Turnitin/DoIT plagiarism, or format academic Word documents (BCTT, Tiểu luận, Khóa luận). Automatically activate Mode 3 (Academic Format) whenever the requested output is a Word, .docx, or .txt document."
---

# Humanizer-BH: Anti-AI Writing, Academic Paraphrasing & Word (.docx) Engine

## 0. Smart Gate - Ask Only When Ambiguous

- **When to use:** the user requests humanizing, paraphrasing, reducing plagiarism (`giảm đạo văn`, `giảm trùng lặp Turnitin`), or creating/formatting/processing a Word (`.docx`) / `.txt` document.
- **Direct execution (skip gate):** if the user explicitly names a mode or intent is unambiguous from keywords (e.g., "đỡ giống AI" -> Mode 1; "giảm đạo văn/Turnitin" -> Mode 2; "căn lề/thể thức/định dạng" -> Mode 3; "paraphrase + thể thức + humanizer" -> Mode 4), proceed directly.
- **Ambiguous request (ask first):** if the request is vague (e.g., only sending text/file with "sửa giúp tôi"), DO NOT run any tool, write any script, or create/edit any file yet. Reply immediately and ask:
  > "Bạn muốn đầu ra như thế nào?
  > 1. **Human** (viết lại tự nhiên, tránh AI detection)
  > 2. **Paraphrase** (giảm đạo văn / trùng lặp học thuật)
  > 3. **Format** (định dạng chuẩn học thuật BCTT, Tiểu luận, Khóa luận)
  > 4. **Toàn bộ** (kết hợp Human + Paraphrase + Format)"

## 1. Core Laws (Always Apply)

- **Output language:** natural, idiomatic Vietnamese (unless instructed otherwise).
- **Factual integrity:** never invent numbers, dates, citations, or personal claims. Preserve 100% of existing numbers, dates, proper nouns, and citations verbatim during paraphrasing.
- **Existing `.docx` preservation:** when paraphrasing/editing an existing `.docx`, preserve original layout, styles, headings, tables, figures, equations, and footnotes by default (unless Mode 3/4 or `--normalize-format` is requested).
- **Missing citations:** if the source text includes statistics, claims, or referenced ideas without a citation, proactively remind the user to add the source; never fabricate citations.

## 2. Execution Modes & References

Read ONLY the reference file(s) needed for the selected mode. All paths are relative to this skill directory.

1. **Mode 1 - Human (Anti-AI Writing):**
   - Apply the 8 Turnitin pattern-breaking methods, the Macro/Micro style purge, and an Anti-AI audit pass (including `blader/humanizer` v3.1 tells: staged run-ups, "not X but Y" contrasts, and one-line closers; optionally note an estimated 0-100 AI-tell score before/after when helpful).
   - Read `references/Anti-AI.md` for register profiles, patterns, banned AI buzzwords, and examples.

2. **Mode 2 - Academic Paraphrase (Plagiarism Reduction):**
   - **5 core techniques (combine simultaneously):**
     1. *Axis shifting:* active <-> passive voice; front objects or adverbials.
     2. *Part-of-speech conversion:* nominalization <-> verbs/adjectives.
     3. *Sentence type variation:* affirmative <-> rhetorical/negative where academically appropriate (do not overuse).
     4. *Academic synonym substitution:* context-accurate synonyms while keeping technical terms and numbers intact.
     5. *Sentence splitting/merging:* break any consecutive overlap of `>= 6` words (exempt fixed document titles, legal/historical slogans, and direct quotes wrapped in `"..."` or `'...'`).
   - **Strict invariants:** preserve 100% of original meaning, match verbs to evidence (no overclaiming), and apply the AI filter (`references/Anti-AI.md`).
   - **Chat response format:** for each paragraph sent in chat, return:
     - **(a) Bản viết lại:** paraphrased paragraph.
     - **(b) Ghi chú ngắn:** techniques applied and where.
     - **(c) Những chỗ cần bổ sung nguồn & Xác nhận ý nghĩa:** note missing citations (if any) and confirm 100% preservation of meaning/data/terms.
   - **For `.docx` files:** read `references/Paraphrase.md` and run `scripts/docx_paraphrase.py` (`extract` -> batch paraphrase -> `apply` -> `verify`).

3. **Mode 3 - Academic Format (`.docx` Standardization):**
   - Read `references/Formatting.md` for A4/margins, Times New Roman 13pt, heading styles, table/figure captions, pagination, APA/IEEE references, `scripts/create_docx.py` (`build` / `qa`), and the error-list + checklist workflow.

4. **Mode 4 - Full Pipeline ("Toàn bộ"):**
   - Combine Modes 1 + 2 + 3: read `references/Anti-AI.md`, `references/Paraphrase.md`, and `references/Formatting.md`.

## 3. Scripts

- `scripts/docx_paraphrase.py` - `extract` / `apply` / `verify` pipeline for existing `.docx` files.
- `scripts/create_docx.py` - `build` a new academic `.docx` from JSON and `qa` an exported `.docx`.

## 4. Quick Voice Profiles & Vietnamese AI-Tell Purge

- **Voice profiles (pick based on context):**
  - *Học thuật / Báo cáo:* objective, precise verbs matched to evidence, no colloquialisms, no hype.
  - *Thân thiện / Blog:* natural rhythm, varied sentence length, direct reader address, concrete examples.
  - *Súc tích / Kỹ thuật:* short sentences, active voice, lead with the takeaway, zero filler.
- **Common Vietnamese AI-tells to replace:**
  - *"trong bối cảnh hiện nay"* / *"trong kỷ nguyên số"* -> state the concrete time, subject, or problem directly.
  - *"đóng vai trò then chốt"* / *"vô cùng quan trọng"* -> specify the exact effect or measurable outcome.
  - *"không chỉ... mà còn..."* / *"từ đó góp phần..."* -> split into two clear clauses with distinct verbs.
- **Vietnamese citation exemptions:** keep direct quotes inside `"..."` / `'...'`, legal citations, official slogans, and thesis/organization titles verbatim during plagiarism-reduction rewrites.
- **Stylometry & Bundle-Check (Post-Rewrite Audit):**
  - Check structural rhythm: vary sentence length, reduce stacked nominalizations and participial chains, and drop defensive meta-narratives (*"cần lưu ý rằng..."*, *"có thể thấy rõ..."*).
  - **Strip AI formatting tells:** avoid excessive **bold** keyword stuffing, convert mechanical bullet lists in analytical/argument sections into cohesive paragraphs, unify quotation mark style (`"..."` or `“...”` consistently across the whole document), and remove leftover horizontal divider lines (`---`) in Word/text exports.
  - Run a strict bundle-check verifying **100% unchanged** numbers, dates, equations, proper nouns, citations, and theorem/claim scope before finalizing.

## 5. Reference Sources

- **humanizer (blader):** https://github.com/blader/humanizer - Popular agent skill for stripping AI writing patterns and chatbot tells while keeping facts intact.
- **humanizer-skill (Aboudjem):** https://github.com/Aboudjem/humanizer-skill - Detects AI writing patterns, scores AI-tells, and applies varied voice profiles.
- **academic-humanizer (AIScientists-Dev):** https://github.com/AIScientists-Dev/academic-humanizer - Adapts anti-AI rewriting specifically for academic writing while preserving technical accuracy and citations.
- **Academic-Humanizer (junbolian):** https://github.com/junbolian/Academic-Humanizer - Academic thesis/paper humanizer with strict bundle-check preserving numbers, equations, citations, and theorems.
- **humanize (ccf):** https://github.com/ccf/humanize - Stylometry-grounded audit checklist tracking nominalization and participial patterns with a dependency-free checker.
- **humanize (kimhons):** https://github.com/kimhons/humanize - Anti-slop scorer and domain-aware hooks extending `blader/humanizer` across sessions.
- **Agent-Brain-Bh (Master Repo):** https://github.com/AnHeuVn/Agent-Brain-Bh/tree/main/Antigravity-Brain/skills/humanizer-bh - Canonical Vietnamese-adapted distribution of `humanizer-bh`.
