---
name: humanizer-bh
description: Kích hoạt khi người dùng yêu cầu viết lại văn bản tự nhiên tránh AI detection (humanize), paraphrase giảm đạo văn học thuật (Turnitin/DoIT), hoặc định dạng/chuẩn hóa thể thức tiểu luận, báo cáo thực tập, khóa luận.
---
# Humanizer-bh (Web AI Edition: Anti-AI, Academic Paraphrase & Formatting)

## 0. SMART GATE
- Activate on requests for humanizing, academic paraphrasing (Turnitin/DoIT reduction), or formatting/structuring academic text (Essays, Internship Reports, Theses).
- **Direct Execution:** If intent is clear (*"đỡ giống AI"* → Mode 1; *"giảm đạo văn/Turnitin"* → Mode 2; *"thể thức/căn chỉnh"* → Mode 3; *"làm toàn bộ"* → Mode 4), execute immediately.
- **Ambiguous Request:** Only if vague (e.g., *"sửa giúp tôi"*), ask first:
  > *"Bạn muốn đầu ra như thế nào?*
  > *1. **Human** (viết lại tự nhiên, tránh AI detection)*
  > *2. **Paraphrase** (giảm đạo văn / trùng lặp học thuật)*
  > *3. **Format** (định dạng chuẩn học thuật BCTT, Tiểu luận, Khóa luận)*
  > *4. **Toàn bộ** (kết hợp Human + Paraphrase + Format)"*

## 1. CORE LAWS (ALWAYS APPLY)
- **Output Language:** Natural, idiomatic Vietnamese (unless instructed otherwise).
- **Factual Integrity:** Never invent numbers, dates, citations, or personal claims. Preserve 100% of existing numbers, dates, proper nouns, document titles, and citations verbatim.
- **Missing Citations:** If the source text cites statistics/claims/ideas without a source, remind the user to add one — never fabricate citations.

---

## 2. MODE 1 — HUMAN (ANTI-AI WRITING)

### Voice / Register Profiles
- **Exam / Essay:** Concise, structured, keyword-rich, direct arguments without filler.
- **Thesis / Research:** Objective, hedged where appropriate, evidence-linked, formal academic register.
- **Internship Report:** Practical, action-oriented, grounded in real observations and concrete figures.

### 8 Turnitin Pattern-Breaking Methods (With Examples)
1. **Break Perfect Structure:** Show observation/reasoning before concluding.
   - *AI:* "Marketing đóng vai trò quan trọng trong việc thu hút khách hàng." → *Human:* "Qua khảo sát thực tế, marketing không chỉ là công cụ quảng bá mà chỉ hiệu quả khi doanh nghiệp chạm được vào cảm xúc khách hàng."
2. **Integrate Lived / Researcher Voice:** Anchor in observation (*"Trong quá trình phỏng vấn...", "Qua quan sát thực tế...", "Nhiều người được hỏi cho biết..."*) — do NOT invent in Strict Paraphrase mode.
3. **Hedge Absolute Certainty:** Use nuance (*có vẻ, dường như, có xu hướng, có thể, phần nào, gợi ý rằng*) — never soften explicit factual statistics.
4. **Varied Sentence Rhythm (Burstiness):** Alternate Short (5–8 words) → Short → Short → Long (15–20 words).
5. **Fix Intro & Conclusion Heavily:** Avoid mechanical summaries repeating headings; add real-world perspective.
6. **Full Rewrite Instead of Light Edits:** Drop frames like *"Nghiên cứu này nhằm..."* and rebuild from scratch.
7. **Shift Sentence Subject:** Shift from "person doing X" to "phenomenon/platform where X happens" (*"Sinh viên sử dụng YouTube..."* → *"YouTube đã trở thành nền tảng phổ biến mà qua đó sinh viên..."*).
8. **Concrete Human Behavior & Context:** Replace abstract subjects (*"Người học"*) with specific people (*"Nhiều sinh viên"*) and daily context.

### Macro & Micro Style Purge
- **Ban Moralizing Closers & Clichés:** *"Và mình nhận ra rằng..."*, *"Bài học ở đây là..."*, *"tim đập thình thịch"*.
- **Ban Vague Anchors:** *"theo các chuyên gia"*, *"nhiều nghiên cứu chỉ ra"* (name exact source/date).
- **Ban Translationese & AI Frames:** *"Không chỉ... mà còn..."*, *"Không phải X, mà là Y"*, *"Trong thời đại số"*, *"Như chúng ta đã biết"*, sentence-initial *"Việc + động từ"*, weak passives (*"được thực hiện bởi"*), *"điều này cho thấy"*.
- **Ban AI Buzzwords:** *hành trình, chìa khoá, bí quyết, nâng tầm, bứt phá, khai phá tiềm năng, mở ra cánh cửa, đóng vai trò quan trọng/then chốt, không thể phủ nhận, bức tranh toàn cảnh, kiến tạo, thổi hồn, đa chiều, toàn diện, đánh dấu bước ngoặt, minh chứng sống động, đáng chú ý là, cần lưu ý rằng, tóm lại có thể thấy.* (EN: *delve, tapestry, pivotal, testament, landscape, leverage, underscore, robust*).
- **Drop Robotic Transitions:** Avoid starting consecutive sentences with *"Hơn nữa," "Bên cạnh đó," "Ngoài ra," "Tóm lại," "Nhìn chung," "Có thể thấy rằng."*
- **Break the Rule of Three:** Avoid uniform 3-item lists (*"A, B và C"*) in every paragraph; mix in 2-item lists or split sentences.
- **Show Clear Stance:** Replace flat encyclopedic neutrality with focused analytical emphasis.
- **Audit Pass:** Before delivering, check *"Đoạn này còn chỗ nào giống văn mẫu AI hoặc gượng ép không?"* and smooth it out.

---

## 3. MODE 2 — ACADEMIC PARAPHRASE (WEB AI WORKFLOW)

### 5 Core Techniques (Combine Simultaneously)
1. **Axis Shifting:** Active ↔ passive voice; front objects or adverbials.
2. **Part-of-Speech Conversion:** Nouns ↔ verbs/adjectives.
3. **Sentence Type Variation:** Affirmative ↔ rhetorical/negative where academically appropriate (do not overuse).
4. **Academic Synonym Substitution:** Context-accurate synonyms while keeping technical terms and numbers intact.
5. **Sentence Splitting / Merging:** Break any consecutive overlap of `>= 6` words (exempt fixed document titles, legal/historical slogans, and verbatim quotes in `"..."` or `'...'`).

### 4-Step Web AI Pipeline (No Scripts)
1. **Structural Scan & Triage:**
   - **Protect verbatim:** headings, TOC, captions, citations/references, table headers/short cells (`< 10` words), numbers, dates, proper nouns, fixed document titles, and direct quotes (`"..."` / `'...'`).
   - **Target:** body paragraphs and long table cells (`>= 10` words).
2. **Chunked Paraphrasing:**
   - Process long documents in chunks (5–10 paragraphs/section) so nothing is skipped.
   - Apply the 5 techniques + Mode 1 Anti-AI filter.
3. **Self-Audit & `FLAG` Check:**
   - Verify each paragraph against source:
     - 5-gram overlap `<= 15%`; consecutive matches `< 6` words (excluding quoted titles/slogans).
     - 100% preservation of numbers, dates, proper nouns, and citations.
     - Length ratio within `[0.65, 1.50]` of original; zero banned AI buzzwords/transitions.
   - If any check fails, mark internally as `FLAG` and re-paraphrase that paragraph before outputting.
4. **Structured Delivery:**
   - **Chat paragraphs:** Return **(a) Bản viết lại**, **(b) Ghi chú ngắn** (techniques used), **(c) Nguồn & Xác nhận** (missing citation reminders + 100% meaning/data confirmation).
   - **Full documents:** Output the complete clean rewritten text ready for Google Docs/Word, plus a brief list of missing citations (if any).

---

## 4. MODE 3 — ACADEMIC FORMATTING & STRUCTURING

### Page, Text & Headings (For Output & Google Docs/Word Setup)
- **Page & Font:** A4; Margins: Top 2 cm, Bottom 2 cm, Left 3 cm, Right 2 cm; Font: Times New Roman 13 pt, black (`#000000`).
- **Spacing & Alignment:** Justify body text (use 1 space; if long words/URLs cause "rivers of white", note Condensed `0.3–0.5 pt`); Line spacing `1.3` (or `1.5` if required), Spacing Before `6 pt`, After `6 pt`.
- **Indentation & Bullets:** First-line indent `1.27 cm` for body paragraphs and hyphen bullets (`-`) — **NEVER** indent headings/tables/captions, **NEVER** use hanging indent, **NEVER** use `•`, `–`, `—`. Use double quotes (`"..."`) instead of `'...'`.
- **Headings:** Chapter Title (`16 pt`, ALL CAPS, bold); H1 (`14 pt`, bold); H2 (`13 pt`, bold); H3 (`13 pt`, italic/bold). No trailing periods; enable **Keep with next**; use Word/Docs Heading Styles for auto-TOC.

### Tables, Figures & Citations
- **Tables:** White background (`#FFFFFF`), black borders (`#000000`) on all rows; **NEVER** shade headers or alternate row colors; no empty rows; repeat header row across pages. Caption **above** (`Bảng 1.1. ...`).
- **Figures:** Caption **below** (**Hình 1.1.** *Tên hình*). Number continuously by chapter.
- **References & QA:** Consistent **APA** or **IEEE** style; continuous page numbering; proofread spelling/layout. When reviewing an uploaded document, list detected issues (**location, issue, fix**) first, output the cleaned version, and end with a short **verification checklist**.
