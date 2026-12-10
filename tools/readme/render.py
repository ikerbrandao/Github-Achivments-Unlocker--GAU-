#!/usr/bin/env python3
"""Render README.md and README.pt-BR.md from the templates in this folder.

Edit the *.tpl.md files (prose) or tables.py (achievement tables), then run:

    python3 tools/readme/render.py          # write both READMEs
    python3 tools/readme/render.py --check  # exit 1 if they are out of date (CI)
"""
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
TARGETS = (("en", "README.en.tpl.md", "README.md"), ("pt", "README.pt-BR.tpl.md", "README.pt-BR.md"))


def render(lang: str, template: str) -> str:
    text = (HERE / template).read_text(encoding="utf-8")
    for key, which in (("{{AUTO}}", "auto"), ("{{GUIDED}}", "guided"), ("{{OFF}}", "off")):
        table = subprocess.check_output(
            [sys.executable, "-I", str(HERE / "tables.py"), lang, which], text=True
        ).rstrip("\n")
        text = text.replace(key, table)
    if "{{" in text:
        raise SystemExit(f"unfilled placeholder in {template}")
    return text


def main() -> int:
    check = "--check" in sys.argv[1:]
    stale = []
    for lang, template, out in TARGETS:
        text = render(lang, template)
        path = ROOT / out
        if check:
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                stale.append(out)
        else:
            path.write_text(text, encoding="utf-8")
            print(f"wrote {out}")
    if stale:
        print("out of date: " + ", ".join(stale) + " — run python3 tools/readme/render.py", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
