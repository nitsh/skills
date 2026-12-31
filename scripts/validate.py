#!/usr/bin/env python3
"""Validate skill structure, frontmatter, uniqueness, and internal references."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NAME_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
LINK_RE = re.compile(r"\[[^\]]+\]\(([^)]+)\)")
FRONTMATTER_RE = re.compile(r"\A---\n(.*?)\n---\n", re.S)

REQUIRED_EVALS = [f"{i:02d}-" for i in range(1, 16)]


def parse_frontmatter(text: str) -> dict[str, str]:
    match = FRONTMATTER_RE.match(text)
    if not match:
        raise ValueError("missing YAML frontmatter")
    data: dict[str, str] = {}
    for raw in match.group(1).splitlines():
        if not raw.strip() or raw.strip().startswith("#"):
            continue
        if ":" not in raw:
            raise ValueError(f"invalid frontmatter line: {raw}")
        key, value = raw.split(":", 1)
        data[key.strip()] = value.strip().strip('"').strip("'")
    return data


def skill_dirs() -> list[Path]:
    dirs: list[Path] = []
    for base in (ROOT / "skills",):
        if not base.exists():
            continue
        for path in sorted(base.iterdir()):
            if path.is_dir() and (path / "SKILL.md").exists():
                dirs.append(path)
    return dirs


def check_skill(path: Path, names: dict[str, Path], errors: list[str]) -> None:
    skill_md = path / "SKILL.md"
    text = skill_md.read_text(encoding="utf-8")
    try:
        meta = parse_frontmatter(text)
    except ValueError as exc:
        errors.append(f"{skill_md}: {exc}")
        return

    name = meta.get("name", "")
    description = meta.get("description", "")
    if not name:
        errors.append(f"{skill_md}: missing name")
    elif name != path.name:
        errors.append(f"{skill_md}: name {name!r} does not match directory {path.name!r}")
    elif not NAME_RE.match(name) or len(name) > 64:
        errors.append(f"{skill_md}: invalid name {name!r}")
    if name in names:
        errors.append(f"duplicate skill name {name!r}: {names[name]} and {path}")
    elif name:
        names[name] = path

    if not description:
        errors.append(f"{skill_md}: missing description")
    elif len(description) > 1024:
        errors.append(f"{skill_md}: description exceeds 1024 characters")

    line_count = text.count("\n") + (0 if text.endswith("\n") else 1)
    if line_count > 500:
        errors.append(f"{skill_md}: {line_count} lines exceeds 500")

    for link in LINK_RE.findall(strip_fenced_code(text)):
        if link.startswith(("http://", "https://", "mailto:")):
            continue
        target = (path / link.split("#", 1)[0]).resolve()
        if not target.exists():
            errors.append(f"{skill_md}: broken relative link {link}")
        else:
            try:
                target.relative_to(path.resolve())
            except ValueError:
                # Links outside the skill directory are allowed for repository docs,
                # but installed skills should keep intra-skill links one level deep.
                pass


def strip_fenced_code(text: str) -> str:
    return re.sub(r"```.*?```", "", text, flags=re.S)


def check_markdown_links(errors: list[str]) -> None:
    for path in ROOT.rglob("*.md"):
        if any(part.startswith(".") for part in path.parts):
            continue
        text = strip_fenced_code(path.read_text(encoding="utf-8"))
        for link in LINK_RE.findall(text):
            if link.startswith(("http://", "https://", "mailto:")):
                continue
            target = (path.parent / link.split("#", 1)[0]).resolve()
            if not str(target).startswith(str(ROOT)):
                errors.append(f"{path}: link escapes repository: {link}")
            elif not target.exists():
                errors.append(f"{path}: broken relative link {link}")


def check_upstream_attribution(errors: list[str]) -> None:
    notices = (ROOT / "THIRD_PARTY_NOTICES.md").read_text(encoding="utf-8")
    manifest = json.loads((ROOT / "dependencies" / "upstream-skills.json").read_text(encoding="utf-8"))
    for item in manifest.get("adopted", []):
        vendored = ROOT / item["vendored_path"]
        if not vendored.exists():
            errors.append(f"missing vendored skill {item['vendored_path']}")
        license_file = vendored / "LICENSE"
        if not license_file.exists():
            errors.append(f"missing upstream license for {item['name']}")
        if item["revision"] not in notices or item["name"] not in notices:
            errors.append(f"THIRD_PARTY_NOTICES.md missing attribution for {item['name']}")
        selection = (ROOT / "docs" / "skill-selection.md").read_text(encoding="utf-8")
        if item["revision"] not in selection:
            errors.append(f"docs/skill-selection.md missing pinned revision for {item['name']}")


def check_evaluations(errors: list[str]) -> None:
    eval_dir = ROOT / "tests" / "evaluations"
    files = [p.name for p in eval_dir.glob("*.md")]
    for prefix in REQUIRED_EVALS:
        if not any(name.startswith(prefix) for name in files):
            errors.append(f"missing evaluation scenario starting with {prefix}")
    for path in eval_dir.glob("[0-9][0-9]-*.md"):
        text = path.read_text(encoding="utf-8")
        for heading in ("## Input", "## Expected behaviour", "## Unacceptable behaviour", "## Success criteria"):
            if heading not in text:
                errors.append(f"{path}: missing {heading}")


def main() -> int:
    errors: list[str] = []
    names: dict[str, Path] = {}
    dirs = skill_dirs()
    if not dirs:
        errors.append("no skills found")
    for path in dirs:
        check_skill(path, names, errors)
    check_markdown_links(errors)
    check_upstream_attribution(errors)
    check_evaluations(errors)

    required = [
        ROOT / "README.md",
        ROOT / "AGENTS.md",
        ROOT / "LICENSE",
        ROOT / "THIRD_PARTY_NOTICES.md",
        ROOT / "docs" / "philosophy.md",
        ROOT / "docs" / "glossary.md",
        ROOT / "docs" / "skill-selection.md",
        ROOT / "docs" / "workflows.md",
        ROOT / "docs" / "compatibility.md",
    ]
    for path in required:
        if not path.exists():
            errors.append(f"missing required file {path.relative_to(ROOT)}")

    if errors:
        print("Validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1
    print(f"Validation passed for {len(dirs)} skills.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
