# Compatibility

Verified against official documentation and local CLI help on 2026-12-31. Re-check vendor docs before relying on a path that this file marks as unverified.

Skills in this repository follow the open Agent Skills specification: a directory containing `SKILL.md` with `name` and `description` frontmatter. See [agentskills.io/specification](https://agentskills.io/specification).

## Discovery paths

| Agent | Project | User / global | Source |
| --- | --- | --- | --- |
| Codex | `.agents/skills/` | `~/.agents/skills/` | [Codex skills docs](https://developers.openai.com/codex/skills) |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` | [Claude Code skills docs](https://code.claude.com/docs/en/skills) |
| Cursor | `.agents/skills/`, `.cursor/skills/` | `~/.agents/skills/`, `~/.cursor/skills/` | [Cursor skills docs](https://cursor.com/docs/skills) |
| GitHub Copilot | `.github/skills/`, `.claude/skills/`, `.agents/skills/` | `~/.copilot/skills/`, `~/.agents/skills/` | [GitHub Copilot skills docs](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills) |
| Goose | `.agents/skills/` | `~/.agents/skills/` | [Goose skills docs](https://goose-docs.ai/docs/guides/context-engineering/using-skills/) |
| Orca-hosted agents | Depends on the hosted agent; Orca also uses agent-neutral `skills/<name>/SKILL.md` for managed agents | Same | [Orca skills docs](https://orca.dev/docs/cli/skills) |

Cursor also loads Claude and Codex compatibility directories. Goose also discovers `.goose/skills/` and `.claude/skills/` for backward compatibility. Prefer `.agents/skills/` when installing for multiple agents.

## Installation mechanisms

### Portable skills CLI

Verified locally with `npx skills` 1.13.1:

```bash
npx skills add nitsh/skills --list
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -a cursor -a codex -a claude-code -y
npx skills list
npx skills update
npx skills remove decision-driven
```

Private GitHub repositories use existing Git, GitHub CLI, or SSH authentication. The CLI can pin `owner/repo@<sha>`. Default method is symlink; `--copy` is available. `skills add` has no `--dry-run`; use `--list` to preview available skills, then install. Dry-run exists on `skills install`, `skills migrate`, and this repository's `scripts/skills.sh`.

Supported `--agent` values are documented by the skills CLI, including `cursor`, `codex`, `claude-code`, `github-copilot`, and `goose`. Orca is not a skills CLI agent target. Install into the directories of the agent Orca is hosting.

### GitHub CLI

Verified locally with `gh` 2.103.3. `gh skill` is preview:

```bash
gh skill install nitsh/skills decision-driven --agent cursor --scope user
gh skill list
gh skill update --all
```

`gh skill install` copies files and injects provenance metadata into `SKILL.md` frontmatter. Prefer `npx skills` or `scripts/skills.sh` when unmodified skill files matter.

### This repository's installer

`scripts/skills.sh` supports global and project scope, selected skills, update, list, uninstall, dry-run, conflict detection, symlink or copy, and isolated target directories. It does not modify unrelated repositories.

## Codex note

Codex CLI 0.176.0 and later may omit skill descriptions from the initial skill list. Skill names in this repository are therefore task-descriptive.

## Unverified claims

This file does not claim that every agent implements every optional frontmatter field. Original skills use only `name`, `description`, and `license`.
