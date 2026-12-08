#!/usr/bin/env python3
"""Check that a site built with the theme carries the Cadoles assets and palette."""

import sys
from pathlib import Path

site = Path(sys.argv[1] if len(sys.argv) > 1 else "tests/site/site")
html = (site / "index.html").read_text(encoding="utf-8")

expected_files = ["assets/cadoles/cadoles.css", "assets/cadoles/logo.png", "assets/cadoles/favicon.png"]
expected_html = [
    'data-md-color-primary="custom"',
    'data-md-color-accent="custom"',
    "assets/cadoles/cadoles.css",
    "assets/cadoles/logo.png",
    "assets/cadoles/favicon.png",
    "family=Roboto",
]

errors = [f"missing file {f}" for f in expected_files if not (site / f).is_file()]
errors += [f"index.html lacks {s!r}" for s in expected_html if s not in html]
for e in errors:
    print(f"error: {e}", file=sys.stderr)
print(f"{len(expected_files) + len(expected_html) - len(errors)} checks passed, {len(errors)} failed")
sys.exit(1 if errors else 0)
