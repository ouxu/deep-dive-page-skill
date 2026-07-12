# Output Contract

## Primary Publishing Shape

This skill is optimized for repositories that publish static pages from:

```text
public/pages/<slug>/index.html
public/pages/<slug>/page.json
```

That contract works well with a static page hub that:

- scans subdirectories under `public/pages/`
- reads `page.json` for metadata
- links to each page by slug
- deploys through Vercel or any static host

## Required Files

For each page, produce:

```text
<page-dir>/index.html
<page-dir>/page.json
```

`page.json` should at minimum include:

- `title`
- `summary`
- `publishedAt`
- `category`
- `emoji`
- `tags`

## Fallback Shape

If the target repository does not use the `public/pages/<slug>/` convention, still produce the same two files in a standalone directory.

That keeps the deliverable portable and easy to move later.

## Editing Rules

- Keep `index.html` self-contained unless the user explicitly wants split assets.
- Prefer external CDN scripts only for tiny runtime helpers like Mermaid or highlight.js.
- Avoid introducing npm dependencies unless the repository already expects them.
- Keep the page readable with JavaScript disabled except for optional enhancements like scroll-tracked outline links.

## Metadata Alignment

Keep these aligned across files:

- HTML document title
- Hero title
- `page.json.title`
- directory slug

Also keep summary and publish date aligned between hero copy and `page.json`.
