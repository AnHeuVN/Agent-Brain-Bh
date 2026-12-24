---
name: web-design-bh
description: Unified frontend UI engineering, visual design, styling (shadcn/ui + Tailwind CSS), responsive layouts, dark mode, WCAG AA accessibility, and Web Interface Guidelines audits. Use when building or redesigning websites, web apps, or UI components, implementing responsive layouts or theming, checking accessibility, or reviewing/auditing UI code against best practices.
---

# Web Design-BH (`web-design-bh`)

Production-grade frontend engineering, intentional visual direction, `shadcn/ui` + Tailwind CSS styling, and Web Interface Guidelines auditing in one skill.

## 1. Visual Direction & Opening Screen

- **Commit to a tailored aesthetic:** derive palette, contrast, and rhythm from the subject's real domain. Avoid generic AI defaults (purple/indigo gradients everywhere, warm beige + terracotta reflex, `rounded-2xl` on everything, heavy layered shadows, stock 3-column card grids, Lorem ipsum).
- **Pre-code design plan & dials:** before writing code, define 4-6 named hex tokens, typography roles, and a quick ASCII layout wireframe; review the plan against the brief and set intentional dials for visual variance, motion restraint, and information density. Build directly inside the project's existing stack using real assets/photography instead of generic placeholders.
- **Color tokens:** define `:root` CSS variables or Tailwind `@theme` tokens (`bg-surface`, `text-primary`, `text-muted` >= 4.5:1 contrast, 1 deliberate `accent`, semantic status colors only for real state). Set `color-scheme: dark` on `<html>` for dark themes and style native `<select>` explicitly.
- **Opening screen by format:**
  - *Workspaces, dashboards, docs, blogs, news, tools, CVs:* open **directly into live content** - no `100vh` marketing hero banner.
  - *Landing pages, brands, products, portfolios:* skip the generic 50/50 split hero. Let `<h1>` + lead visual command full width/depth bleeding to `y = 0` behind a borderless single-line header, paired with <= 25 words of copy, 1 primary CTA, and no bottom 3-4 column KPI/spec strip.
- **Typography discipline:**
  - Max **2 font families** (1 versatile sans or intentional 2-font pairing); use `font-variant-numeric: tabular-nums` instead of adding a 3rd monospace font (unless building a dev/terminal tool).
  - Lock **at most 3 body font-size steps** below the hero (4 only for dense dashboards/tables); keep body prose <= 65ch, sentence-case UI labels, no < 13px text above the fold, and `text-wrap: balance` on headings.
- **Zero decorative clutter:**
  - Start sections directly with `<h1>`/`<h2>` (no `.eyebrow`/`.kicker` labels, no decorative non-interactive chips/badges/tags, no fake `01`/`02` prefixes or "LIVE"/"SCROLL" cues).
  - Max 1 primary CTA per section; use segmented controls/tabs/radios/`<select>` for mode/filter choices instead of button walls. Group with whitespace or `1px` dividers, never nested cards-in-cards.
  - Lead headings with user benefits rather than raw specs; avoid em-dashes and filler words (*seamless, elevate, reimagined*) in UI copy.

## 2. Component Architecture & State

- **Colocate and compose:** keep component, hook, types, and tests together. Prefer composition (`<Card><CardHeader>...</CardHeader></Card>`) over giant config-prop components. Split components > 200 lines and separate data fetching (container: loading/error/empty states) from presentation.
- **State hierarchy (pick the simplest that works):**
  1. `useState` - local UI state
  2. Lifted state - 2-3 sibling components
  3. Context - theme/auth/locale (avoid prop drilling > 3 levels)
  4. URL `searchParams` - filters, tabs, pagination, shareable state
  5. React Query / SWR - remote server state with caching and optimistic updates
  6. Zustand / Redux - complex app-wide client state

## 3. Styling Stack (`shadcn/ui` + Tailwind CSS)

- **Setup & CLI:** `npx shadcn@latest info --json` (inspect config), `npx shadcn@latest init [--preset <code>]`, `npx shadcn@latest add <component>`, `npx shadcn@latest search`, `npx shadcn@latest docs <component>` (substitute `pnpm dlx` / `bunx --bun` per `packageManager`). Never decode preset codes manually—use `preset decode`/`apply <code>`. For Vite Tailwind-only: `@tailwindcss/vite` + `@import "tailwindcss";`.
- **shadcn/ui composition & styling:** use `flex`/`gap-*` (never `space-x-*`/`space-y-*`), `size-*` for squares, `cn()` for conditional classes, semantic tokens (`bg-primary`, `text-muted-foreground`), `FieldGroup` + `Field` for forms, `data-icon="inline-start|end"` on button icons, and built-in primitives (`Alert`, `Empty`, `Skeleton`, `Badge`, `Separator`, `DialogTitle`).
- **Spacing and responsive:** mobile-first (`320px`, `768px`, `1024px`, `1440px`), `0.25rem` spacing scale (no arbitrary `13px`), flex/grid over JS layout measurement, `min-w-0` on flex children for `truncate`/`line-clamp-*`, and `env(safe-area-inset-*)` for full-bleed mobile.
- **Forms:** use `react-hook-form` + `zod` (`@hookform/resolvers/zod`), explicit `<label htmlFor>`, correct `type`/`inputmode`/`autocomplete`, inline errors, never block paste (`onPaste` + `preventDefault`), and `spellCheck={false}` on emails/codes/usernames.
- **Motion:** brisk `140ms-240ms` `cubic-bezier(0.22, 1, 0.36, 1)`. Animate `transform`/`opacity`/`clip-path` only; never `transition: all`; always honor `@media (prefers-reduced-motion: reduce)`.

## 4. UI Review & Audit Checklist (Web Interface Guidelines)

Use this checklist before shipping or when asked to *"review my UI"*, *"audit design"*, or *"check accessibility"*. Output findings in terse `file:line` format.

- **Accessibility and focus:**
  - Semantic HTML first (`<button>` for actions, `<a>`/`<Link>` for navigation - never `<div onClick>`).
  - Icon-only buttons need `aria-label`; decorative icons `aria-hidden="true"`; images `alt` + explicit `width`/`height`; async toasts/errors `aria-live="polite"`.
  - Visible `focus-visible:ring-*` (never `outline-none` without replacement); trap/restore focus in dialogs; sticky headers must not cover focused elements.
- **States and content:**
  - Handle loading (stable skeletons that prevent layout shift, `"Loading…"` with `…`), empty, error (with next-step fix, zero dead-ends), and permission states. Prefer inline help over tooltips and keep page titles accurate.
  - Use `Intl.DateTimeFormat` / `Intl.NumberFormat` (no hardcoded formats); `translate="no"` on brand names/code tokens; proper typographic quotes; avoid widows/orphans (`text-wrap: pretty`/`balance`); guard SSR hydration mismatches on dates/inputs.
- **Performance and touch:**
  - Virtualize lists > 50 items (`content-visibility: auto` or `virtua`); no layout reads (`getBoundingClientRect`, `offsetHeight`) during render; `loading="lazy"` below fold, `priority` above fold.
  - `touch-action: manipulation`, `overscroll-behavior: contain` in modals/drawers, destructive actions require confirmation or undo.
- **Flag these anti-patterns immediately:**
  - `user-scalable=no` or `maximum-scale=1`
  - `transition: all` / `transition-all`
  - `outline-none` without `focus-visible` replacement
  - `<div>`/`<span>` with `onClick` instead of `<button>` or `<a>`
  - Images without dimensions, inputs without labels, icon buttons without `aria-label`
  - Layout verified across desktop (above + below fold) and mobile (`390x844`) with zero horizontal overflow.
- **UI Polish & Critique Pass:** after building, run a second pass for optical alignment, consistent border-radius/spacing, copy tightening, and severity-ranked fixes; verify the rendered result in a real browser when possible.
- **Domain Presets (starting points, adapt to brief):**
  - *Minimal SaaS / Dashboard:* cool neutral surface, 1 crisp accent, `tabular-nums`, dense 1px hairline borders.
  - *Docs / E-Ink Reader:* warm paper or calm dark slate, serif or clean sans `<= 65ch`, high contrast muted ink.
  - *Portfolio / Brand:* bold display pairing, full-bleed lead visual, disciplined whitespace, restrained motion.
- **Dark Mode & Browser Verification Checklist:**
  - Verify `border`, `text-muted`, `focus-ring`, and chart series meet contrast in both light and dark modes (avoid pure `#000000` / `#FFFFFF` glare unless explicitly requested).
  - Check both `390x844` (mobile) and `1440x900` (desktop): zero horizontal overflow, images loaded with proper aspect ratio, and clean browser console.
- **Design Token Governance & Modular Polish:**
  - Keep tokens layered (`primitive` -> `semantic` -> `component`) for consistent multi-screen theming, and run focused micro-passes for typography (`better-typography`), motion (`better-motion`), and inclusive accessibility (`better-accessibility`).

## 5. References (Upgrade & Audit Sources)

- **Frontend Design (Anthropic):** https://github.com/anthropics/skills/tree/main/skills/frontend-design
- **Design Taste (`taste-skill`):** https://github.com/Leonxlnx/taste-skill
- **UI Design Review & Polish:** https://github.com/mastepanoski/claude-skills
- **Frontend UI Engineering:** https://github.com/addyosmani/agent-skills/tree/main/skills/frontend-ui-engineering
- **Web Interface Guidelines:** https://github.com/vercel-labs/web-interface-guidelines
- **shadcn/ui:** https://github.com/shadcn-ui/ui
- **Tailwind CSS:** https://github.com/tailwindlabs/tailwindcss
- **Radix UI Primitives:** https://github.com/radix-ui/primitives
- **React Hook Form & Zod:** https://github.com/react-hook-form/react-hook-form | https://github.com/colinhacks/zod
- **Virtua:** https://github.com/inokawa/virtua
- **Interface Polish Skills (`jakubkrehel/skills`):** https://github.com/jakubkrehel/skills
- **Frontend Agent Skills (`hueyexe`):** https://github.com/hueyexe/frontend-agent-skills
- **Design System Governance (`akillness/jeo-skills`):** https://github.com/akillness/jeo-skills
