---
name: deep-dive-page-skill
description: Generate polished static HTML deep-dive pages from existing research, code analysis, or decision material. Use when an agent needs a publishable single-page artifact with a reusable page shell, metadata, section structure, right-side outline, code highlighting, and optional Mermaid diagrams, especially for repositories that store pages as `public/pages/<slug>/index.html` plus `page.json`.
---

# Deep Dive Page Skill

Use this skill when the user already has analysis, notes, or conclusions and wants them turned into a publishable static HTML page.

## Who Uses It

- Codex or Multica agents producing final deliverables for humans.
- Operators who want a reusable page shell instead of rebuilding layout and scripts every time.

## What Problem It Solves

- Prevents repeated one-off HTML page rebuilding.
- Produces a consistent page frame for research reports, technical deep dives, backtest summaries, and architecture memos.
- Keeps output deployable as plain static files without adding React, Next.js, or a custom app stack.

## Use It For

- Technical source-code deep dives.
- Architecture or workflow analysis pages.
- Decision memos comparing options.
- Data or backtest summary pages that need charts, tables, callouts, and appendices.

## Do Not Use It For

- Full websites or multi-page apps.
- CRUD dashboards.
- Marketing landing pages with heavy branding or animation requirements.
- Cases where the user wants a DOCX, slides, or spreadsheet instead of static HTML.

## Output Contract

Primary target:

- `public/pages/<slug>/index.html`
- `public/pages/<slug>/page.json`

Fallback target when no page repository exists:

- `<output-dir>/index.html`
- `<output-dir>/page.json`

Read [references/output-contract.md](references/output-contract.md) when the target repo or directory contract is unclear.

## Core Workflow

1. Confirm the page is a final deliverable, not an internal scratchpad.
2. Decide the page archetype. Read [references/page-archetypes.md](references/page-archetypes.md) if the page type is ambiguous.
3. Use `scripts/scaffold_page.py` to create the initial page shell and metadata.
4. Replace placeholder sections in the generated `index.html` with real content.
5. Keep the page single-file unless the user explicitly needs extra assets.
6. Preserve the outline, section anchors, metadata, code highlighting, and Mermaid support unless there is a reason to remove them.
7. Validate that anchors, tables, code blocks, and mobile layout still work after edits.

## Template Policy

- Start from `assets/templates/tech-deep-dive/index.html.tpl`.
- Start metadata from `assets/templates/tech-deep-dive/page.json.tpl`.
- Keep the shell static and self-contained.
- Prefer inline CSS and tiny helper scripts over adding a build system.

## Page Structure Rules

- The page should open with a hero section containing title, summary, category, and publish date.
- Use section anchors so the right-side outline can track scroll position.
- Use callout blocks for conclusions and caveats.
- Use tables for factual comparisons or backtest metrics.
- Use code blocks only when the source material is genuinely technical.
- Use Mermaid only when a diagram removes ambiguity; do not add it decoratively.
- Keep appendix material below the main narrative.

## Scaffold Command

Use:

```bash
python3 scripts/scaffold_page.py \
  --output-root <target-pages-dir> \
  --slug <page-slug> \
  --title "<page title>" \
  --summary "<one sentence summary>"
```

Optional flags:

- `--category`
- `--emoji`
- `--published-at`
- `--tags`
- `--force`

The script creates a ready-to-edit `index.html` and `page.json`. It does not attempt to write the final narrative for you.

## Editing Guidance

- Replace placeholder copy rather than layering new content on top of it.
- Keep section IDs stable once the outline is wired.
- If the page is going into a `public/pages/<slug>/` repo, keep slug, title, summary, and tags aligned between HTML and `page.json`.
- If the user already has a visual style system, adapt the shell instead of forcing this one unchanged.

## Validation Checklist

- Title, summary, category, date, and tags are filled.
- Outline links point to real section IDs.
- Mobile layout still reads cleanly without the outline.
- Any Mermaid block renders.
- Any code block highlights correctly.
- No placeholder text remains.

## Reference Files

- Read [references/output-contract.md](references/output-contract.md) for repository layout and publishing assumptions.
- Read [references/page-archetypes.md](references/page-archetypes.md) for page types, intended readers, and section choices.
