#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.12"
# dependencies = []
# ///
"""Rebuild ~/.claude/settings.json and ~/.codex/config.toml from this repo.

The repo holds the shared base. The home files are regular files, not
symlinks, because Claude Code and Codex write machine state into them.
Each run regenerates a home file from the repo base and carries over only
the machine-local keys listed below; everything else in the home file is
replaced. The diff shows what would be lost: if a change made on this
machine (e.g. via /model) should be kept, copy it into the repo first.

The previous home file is kept as <file>.bak.
"""

import argparse
import difflib
import json
import os
import re
import shutil
import sys
import tomllib
from collections.abc import Callable
from pathlib import Path

DOTFILES = Path(__file__).resolve().parent
HOME = Path.home()

# --- machine-local keys (kept from the home file) ---------------------------
CLAUDE_KEEP = ("autoMode",)  # top-level keys
CODEX_KEEP = ("projects", "tui.model_availability_nux")  # tables, with subtables

CODEX_MARKER = "# --- machine-local (kept by sync.py) ---"

type Builder = Callable[[str, str | None], str]


# --- claude: JSON ------------------------------------------------------------


def build_claude(base_text: str, home_text: str | None) -> str:
    settings = json.loads(base_text)
    home = json.loads(home_text) if home_text else {}
    for key in CLAUDE_KEEP:
        if key in home:
            settings[key] = home[key]
    return json.dumps(settings, indent=2, ensure_ascii=False) + "\n"


# --- codex: TOML (tomllib reads only, so kept tables are emitted by hand) ----


def toml_key(key: str) -> str:
    return key if re.fullmatch(r"[A-Za-z0-9_-]+", key) else json.dumps(key)


def toml_value(value: object) -> str:
    match value:
        case bool():
            return "true" if value else "false"
        case int() | float():
            return repr(value)
        case str():
            return json.dumps(value, ensure_ascii=False)
        case list():
            return "[" + ", ".join(toml_value(v) for v in value) + "]"
    raise SystemExit(f"error: unsupported value in a kept table: {value!r}")


def emit_table(path: list[str], table: dict, lines: list[str]) -> None:
    scalars = {k: v for k, v in table.items() if not isinstance(v, dict)}
    if scalars:
        lines += ["", "[" + ".".join(toml_key(p) for p in path) + "]"]
        lines += [f"{toml_key(k)} = {toml_value(v)}" for k, v in scalars.items()]
    for key, value in table.items():
        if isinstance(value, dict):
            emit_table([*path, key], value, lines)


def lookup(data: dict, dotted: str) -> object | None:
    for part in dotted.split("."):
        if not isinstance(data, dict) or part not in data:
            return None
        data = data[part]
    return data


def build_codex(base_text: str, home_text: str | None) -> str:
    base = tomllib.loads(base_text)
    home = tomllib.loads(home_text) if home_text else {}
    lines: list[str] = []
    for dotted in CODEX_KEEP:
        if lookup(base, dotted) is not None:
            raise SystemExit(
                f"error: [{dotted}] is machine-local; remove it from codex/config.toml"
            )
        table = lookup(home, dotted)
        if isinstance(table, dict) and table:
            emit_table(dotted.split("."), table, lines)

    out = base_text.rstrip("\n") + "\n"
    if lines:
        out += "\n" + CODEX_MARKER + "\n".join(lines) + "\n"
    tomllib.loads(out)  # never write anything Codex could not parse
    return out


# --- sync ------------------------------------------------------------------


def confirm(prompt: str) -> bool:
    if not sys.stdin.isatty():
        print(f"{prompt}(no terminal to ask; rerun with --yes)")
        return False
    try:
        return input(prompt).strip().lower() in ("y", "yes")
    except EOFError:
        print()
        return False


def sync(name: str, base: Path, home: Path, build: Builder, mode: str) -> bool:
    """Return True if the home file differs from the rebuilt one."""
    home_text = home.read_text(encoding="utf-8") if home.exists() else None
    new_text = build(base.read_text(encoding="utf-8"), home_text)

    if home_text == new_text and not home.is_symlink():
        print(f"{name}: up to date")
        return False

    print(f"=== {name}: {home}")
    if home.is_symlink():
        print(f"(symlink -> {os.readlink(home)}; will become a regular file)")
    if home_text is None:
        print("(new file)")
        sys.stdout.write(new_text)
    else:
        sys.stdout.writelines(
            difflib.unified_diff(
                home_text.splitlines(keepends=True),
                new_text.splitlines(keepends=True),
                f"{home} (current)",
                f"{home} (new)",
            )
        )

    if mode == "check":
        return True
    if mode == "ask" and not confirm(f"Write {home}? [y/N] "):
        print("skipped")
        return True

    home.parent.mkdir(parents=True, exist_ok=True)
    backup = home.with_name(home.name + ".bak")
    if home.exists():
        shutil.copy2(home, backup)  # follows a symlink: backs up the content
    tmp = home.with_name(home.name + ".new")
    tmp.write_text(new_text, encoding="utf-8")
    tmp.replace(home)  # replaces a symlink itself instead of writing through it
    print(f"written (previous: {backup})")
    return True


def main() -> int:
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    group = parser.add_mutually_exclusive_group()
    group.add_argument(
        "--check", action="store_const", const="check", dest="mode",
        help="show the diff only; exit 1 if any file would change",
    )
    group.add_argument(
        "--yes", action="store_const", const="yes", dest="mode",
        help="write without asking",
    )
    mode = parser.parse_args().mode or "ask"

    changed = [
        sync("claude", DOTFILES / "claude/settings.json",
             HOME / ".claude/settings.json", build_claude, mode),
        sync("codex", DOTFILES / "codex/config.toml",
             HOME / ".codex/config.toml", build_codex, mode),
    ]
    return 1 if mode == "check" and any(changed) else 0


if __name__ == "__main__":
    sys.exit(main())
