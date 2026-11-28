"""Build script to export the Hybrid Static App frontend from app.py into docs/."""

from pathlib import Path
from app import HTML_DASHBOARD


def build():
    docs_dir = Path(__file__).resolve().parent / "docs"
    docs_dir.mkdir(parents=True, exist_ok=True)
    (docs_dir / ".nojekyll").write_text("", encoding="utf-8")
    out_file = docs_dir / "index.html"
    out_file.write_text(HTML_DASHBOARD, encoding="utf-8")
    print(f"Built {out_file} ({out_file.stat().st_size} bytes)")


if __name__ == "__main__":
    build()
