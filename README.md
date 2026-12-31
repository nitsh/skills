# Skills

Portable AI engineering skills for decision-making, domain understanding, autonomous execution, and independent verification.

These skills teach a coding agent how to collaborate: spend human attention on real decisions, inspect the system before changing it, write work that can be checked, and keep useful knowledge for the next task.

Repository: [https://github.com/nitsh/skills](https://github.com/nitsh/skills)

## Quick start

1. Install Node.js 22.20 or later if you want the `npx skills` installer.
2. From the project where you want the skills, preview this pack:

```bash
npx skills add nitsh/skills --list
```

3. Install the default pair for your agent. Replace the `-a` values with the agents you use:

```bash
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -a cursor -a codex -a claude-code -y
```

4. Open a new agent chat and try:

```
Help me identify the key decisions before implementing this feature.
```

Do not install every skill unless you want the full pack.

## What to install

Start with these two:

| Skill | Use it for |
| --- | --- |
| `decision-driven` | Ambiguous work, trade-offs, and decisions that need human judgement |
| `independent-verification` | Checking whether a claimed fix or feature is actually done |

Add more only when the work needs them:

| If you are doing this | Add |
| --- | --- |
| General software engineering | `scope-and-triage` |
| Product development | `domain-modeling`, `verification-driven-specification` |
| Backend or distributed systems | `causal-analysis`, `system-mapping` |
| Exploring an existing codebase | `empirical-discovery`, `system-mapping`, `causal-analysis` |
| Verification and QA | `verification-driven-specification` |

Install the full recommended set for a kind of work:

```bash
# Product development
npx skills add nitsh/skills --skill decision-driven --skill domain-modeling --skill verification-driven-specification --skill independent-verification -y

# Existing codebase exploration
npx skills add nitsh/skills --skill empirical-discovery --skill system-mapping --skill causal-analysis -y
```

## Install

### Project install

Use this when the skills should live with one repository:

```bash
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -y
```

This writes skills into the current project, usually `.agents/skills/`.

### Global install

Use this when the skills should be available in every project on your machine:

```bash
npx skills add nitsh/skills --skill decision-driven --skill independent-verification -g -y
```

### Choose agents

If the installer does not detect your agent, name it:

```bash
npx skills add nitsh/skills --skill decision-driven -a cursor -y
npx skills add nitsh/skills --skill decision-driven -a claude-code -y
npx skills add nitsh/skills --skill decision-driven -a codex -y
npx skills add nitsh/skills --skill decision-driven -a github-copilot -y
npx skills add nitsh/skills --skill decision-driven -a goose -y
```

Orca is not a `skills` CLI agent target. Install into the directories of the agent Orca is hosting.

### Confirm the install

```bash
npx skills list
```

Then start a new agent session. Most agents load skills at session start.

### Other install methods

GitHub CLI, preview:

```bash
gh skill install nitsh/skills decision-driven --agent cursor --scope project
```

Clone this repository and use the bundled installer:

```bash
git clone https://github.com/nitsh/skills.git
cd skills
bash scripts/skills.sh list
bash scripts/skills.sh install --project --skill decision-driven --skill independent-verification --dry-run
bash scripts/skills.sh install --project --skill decision-driven --skill independent-verification
```

The bundled installer prefers symlinks. Add `--copy` if your environment cannot use them. It will not overwrite a conflicting skill unless you pass `--force`.

Manual install: copy a skill folder such as `skills/decision-driven/` into your agent's skills directory. Common locations:

| Agent | Project | Global |
| --- | --- | --- |
| Cursor | `.agents/skills/` or `.cursor/skills/` | `~/.agents/skills/` or `~/.cursor/skills/` |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.agents/skills/` |
| GitHub Copilot | `.github/skills/` or `.agents/skills/` | `~/.copilot/skills/` or `~/.agents/skills/` |
| Goose | `.agents/skills/` | `~/.agents/skills/` |

## Use

You can name a skill, or describe the task in ordinary language.

```
Help me identify the key decisions before implementing this feature.
Investigate the existing system and establish what is actually true.
Develop a shared vocabulary for this domain.
Convert this feature into independently verifiable issues.
Challenge this implementation and verify its behaviour.
Extract reusable engineering practices from this conversation.
```

A small obvious change should stay small. A typo fix does not need a planning workflow.

Typical compositions:

- Ambiguous feature: decide, clarify terms if needed, write verifiable requirements, implement, verify
- Existing system: observe, map, analyse cause and effect, then report findings
- Bug fix: reproduce, diagnose, fix, verify

See [docs/workflows.md](docs/workflows.md) for the full set.

## Update

```bash
npx skills update
```

If you installed with the bundled script from a clone:

```bash
git pull
bash scripts/skills.sh update --project
```

## Uninstall

```bash
npx skills remove decision-driven independent-verification
```

Or, from a clone:

```bash
bash scripts/skills.sh uninstall --project --skill decision-driven --skill independent-verification
```

Uninstall removes only the named skills.

## Skill catalogue

| Skill | What it does |
| --- | --- |
| [decision-driven](skills/decision-driven/SKILL.md) | Finds the decisions that matter and asks only when human judgement is required |
| [domain-modeling](skills/domain-modeling/SKILL.md) | Builds shared vocabulary and records sparse architecture decisions |
| [system-mapping](skills/system-mapping/SKILL.md) | Maps the current system and separates observed behaviour from inference |
| [empirical-discovery](skills/empirical-discovery/SKILL.md) | Observes running behaviour and records evidence without silently fixing it |
| [verification-driven-specification](skills/verification-driven-specification/SKILL.md) | Turns requests into independently verifiable requirements |
| [independent-verification](skills/independent-verification/SKILL.md) | Challenges completion claims and separates fidelity from correctness |
| [causal-analysis](skills/causal-analysis/SKILL.md) | Traces how a change or failure propagates through the system |
| [scope-and-triage](skills/scope-and-triage/SKILL.md) | Keeps implementation scoped when extra issues appear |
| [knowledge-compounding](skills/knowledge-compounding/SKILL.md) | Extracts reusable methodology without leaking project details |

`domain-modeling` is adopted unchanged from an upstream MIT skill. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Compatibility

These skills follow the open Agent Skills format. See [docs/compatibility.md](docs/compatibility.md) for verified agent paths and installer notes.

## Contribute

Read [CONTRIBUTING.md](CONTRIBUTING.md). Prefer improving an existing skill over adding a new one.

To promote a project learning, use `knowledge-compounding`. Remove project-specific details before proposing a change to this repository.

## License

Original material is MIT licensed. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
