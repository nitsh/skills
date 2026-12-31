# Skills

Portable AI engineering skills for decision-making, domain understanding, autonomous execution, and independent verification.

## What this repository is

A small, agent-independent pack of engineering skills. It captures reusable collaboration methodology: how to spend human attention on real decisions, establish shared language, inspect reality before changing it, specify work that can be verified, and keep knowledge compounding across projects.

The primary metric is human attention required per verified outcome.

## What problem it solves

Coding agents are fast. Unstructured collaboration still wastes human attention on research the agent could do, questions that are not decisions, and completion claims without evidence. These skills keep agents autonomous inside agreed boundaries and reserve the human for intent, values, product judgement, risk, and irreversible commitments.

## Start here

Default configuration:

1. `decision-driven`
2. `independent-verification`

Add skills only when the work needs them:

| Work | Add |
| --- | --- |
| General software engineering | `decision-driven`, `independent-verification`, `scope-and-triage` |
| Product development | `decision-driven`, `domain-modeling`, `verification-driven-specification`, `independent-verification` |
| Backend and distributed systems | `causal-analysis`, `independent-verification`, `system-mapping` |
| Existing codebase exploration | `empirical-discovery`, `system-mapping`, `causal-analysis` |
| Verification and quality assurance | `independent-verification`, `verification-driven-specification` |

`domain-modeling` is adopted unchanged from an upstream MIT skill and lives in `skills/domain-modeling/`.

## Install selected skills

Preview this repository's skills:

```bash
npx skills add nitsh/skills --list
```

Install the default pair for Cursor, Codex, and Claude Code:

```bash
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -a cursor -a codex -a claude-code -y
```

Install globally:

```bash
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -g -a cursor -a codex -a claude-code -y
```

Private repositories use existing Git, GitHub CLI, or SSH authentication.

This repository also ships a relocatable installer with dry-run, conflict detection, and isolated targets:

```bash
bash scripts/skills.sh list
bash scripts/skills.sh install --project --skill decision-driven --skill independent-verification --dry-run
bash scripts/skills.sh install --project --skill decision-driven --skill independent-verification
bash scripts/skills.sh install --global --skill decision-driven --copy
```

The installer writes to `.agents/skills/` for project scope and `~/.agents/skills/` for global scope unless `--target` is set. It prefers symlinks. Use `--copy` where symlinks are unsuitable. It will not overwrite a conflicting skill unless `--force` is set.

Do not install every skill by default.

## Use

Invoke a skill by name, or describe the task in language that matches its description.

```
Help me identify the key decisions before implementing this feature.
Investigate the existing system and establish what is actually true.
Develop a shared vocabulary for this domain.
Convert this feature into independently verifiable issues.
Challenge this implementation and verify its behaviour.
Extract reusable engineering practices from this conversation.
```

A typo fix should remain a typo fix. See `docs/workflows.md`.

## Update

```bash
npx skills update
bash scripts/skills.sh update --project
```

Refresh the adopted `domain-modeling` skill by following `docs/skill-selection.md`.

## Uninstall

```bash
npx skills remove decision-driven independent-verification
bash scripts/skills.sh uninstall --project --skill decision-driven --skill independent-verification
```

Uninstall removes only the named skills. Pre-existing unrelated skills and configuration are left in place.

## Contribute a skill

Read `CONTRIBUTING.md`. Prefer improving an existing skill. Validate with:

```bash
python3 scripts/validate.py
python3 scripts/privacy_scan.py
bash scripts/test-install.sh
```

## Promote project learnings safely

Use `knowledge-compounding`. Extract the transferable principle, remove project details, check for an existing skill, and promote only after an explicit request. Do not copy project instructions into this repository.

## Compatibility

See `docs/compatibility.md` for verified discovery paths and installer behaviour across Codex, Claude Code, Cursor, GitHub Copilot, Goose, and Orca-hosted agents.

## License

Original material is MIT licensed. See `LICENSE` and `THIRD_PARTY_NOTICES.md`.
