#!/usr/bin/env python3
"""List Home Assistant core requirements and available Python package recipes."""

import re
import sys
import tomllib
from pathlib import Path


tree = Path(__file__).resolve().parents[1]
source = Path(sys.argv[1]) if len(sys.argv) > 1 else tree.parent / "home-assistant-core-2026.9.3"
requirements = tomllib.loads((source / "pyproject.toml").read_text())["project"]["dependencies"]
recipes = {}
for parent in (tree / "package/ha-native", tree / "feeds/packages/lang/python"):
    for makefile in parent.glob("*/Makefile"):
        name = makefile.parent.name.lower().removeprefix("python-").replace("_", "-")
        match = re.search(r"^PKG_VERSION\s*:?=\s*(.*)$", makefile.read_text(errors="replace"), re.M)
        recipes.setdefault(name, []).append(f"{makefile.parent.name}={match.group(1) if match else '?'}")
for requirement in requirements:
    name = re.split(r"[<=>; ]", requirement)[0].lower().replace("_", "-")
    print(f"{requirement}: {', '.join(recipes.get(name, [])) or 'NO MATCH'}")
