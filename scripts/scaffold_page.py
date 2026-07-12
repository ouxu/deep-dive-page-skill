#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
from datetime import date
from pathlib import Path


ROOT = Path(__file__).resolve().parent.parent
TEMPLATE_DIR = ROOT / "assets" / "templates" / "tech-deep-dive"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Scaffold a static deep-dive page directory."
    )
    parser.add_argument("--output-root", required=True, help="Directory that will contain the page slug directory.")
    parser.add_argument("--slug", required=True, help="Page slug, for example multica-core-runtime.")
    parser.add_argument("--title", required=True, help="Page title.")
    parser.add_argument("--summary", required=True, help="One-sentence page summary.")
    parser.add_argument("--category", default="Technical Deep Dive", help="Page category label.")
    parser.add_argument("--emoji", default="⚙️", help="Emoji used in metadata.")
    parser.add_argument("--published-at", default=date.today().isoformat(), help="Publish date in YYYY-MM-DD form.")
    parser.add_argument("--tags", default="", help="Comma-separated tag list.")
    parser.add_argument("--force", action="store_true", help="Overwrite an existing page directory.")
    return parser.parse_args()


def load_text(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def ensure_dir(path: Path, force: bool) -> None:
    if path.exists() and any(path.iterdir()) and not force:
        raise SystemExit(
            f"Target directory already exists and is not empty: {path}. Use --force to overwrite."
        )
    path.mkdir(parents=True, exist_ok=True)


def render_index(template: str, values: dict[str, str]) -> str:
    content = template
    for key, value in values.items():
        content = content.replace(f"{{{{{key}}}}}", value)
    return content


def render_page_json(values: dict[str, object]) -> str:
    return json.dumps(values, ensure_ascii=False, indent=2) + "\n"


def main() -> None:
    args = parse_args()
    output_root = Path(args.output_root).expanduser().resolve()
    page_dir = output_root / args.slug
    ensure_dir(page_dir, args.force)

    tags = [tag.strip() for tag in args.tags.split(",") if tag.strip()]

    index_template = load_text(TEMPLATE_DIR / "index.html.tpl")
    index_values = {
        "PAGE_TITLE": args.title,
        "PAGE_SUMMARY": args.summary,
        "PAGE_CATEGORY": args.category,
        "PAGE_EMOJI": args.emoji,
        "PUBLISHED_AT": args.published_at,
        "PAGE_SLUG": args.slug,
    }
    page_json_values = {
        "title": args.title,
        "summary": args.summary,
        "publishedAt": args.published_at,
        "category": args.category,
        "emoji": args.emoji,
        "tags": tags,
    }

    (page_dir / "index.html").write_text(
        render_index(index_template, index_values),
        encoding="utf-8",
    )
    (page_dir / "page.json").write_text(
        render_page_json(page_json_values),
        encoding="utf-8",
    )

    print(f"Created {page_dir}")
    print(f"- {page_dir / 'index.html'}")
    print(f"- {page_dir / 'page.json'}")


if __name__ == "__main__":
    main()
