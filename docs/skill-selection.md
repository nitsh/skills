# Skill selection

Research date: 2026-12-31. Each candidate was inspected in the upstream repository at the pinned revision below. Skill names and paths were verified from repository contents, not assumed from secondary write-ups.

## Upstream revisions

| Repository | Revision | License | Notes |
| --- | --- | --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `558baad362af1352fb24c7998d758ba15ed8d581` | MIT | Inspected `skills/productivity/*` and `skills/engineering/*` |
| [obra/superpowers](https://github.com/obra/superpowers) | `522986dabe61efd8bee711a6ffe30df679cf6195` | MIT | Release v7.1.0 |
| [anthropics/skills](https://github.com/anthropics/skills) | `719bc4d770751e89b8937629f83a2f87bcdef070` | No repository license file; `skill-creator` and `webapp-testing` include Apache-2.0 `LICENSE.txt` | Demonstration skills |
| [openai/skills](https://github.com/openai/skills) | `49f948faa9258a0c61caceaf225e179651397431` | No repository license file; individual skills may include `LICENSE.txt` | README marks the repository deprecated |
| [github/awesome-copilot](https://github.com/github/awesome-copilot) | `a76e5d427864407dd014a49602153da65083da3e` | MIT | Additional community catalogue |
| [agentskills/agentskills](https://github.com/agentskills/agentskills) | `83021e2be457a9b6679148719c1f6074f0ad975e` | Apache-2.0 | Specification, not a skill pack |
| [vercel-labs/skills](https://github.com/vercel-labs/skills) | `d39719a60cc463f507bec94c362b15b2bdd08a4e` | MIT | Installer CLI `skills` 1.13.1 |

## Decision summary

| Capability | Choice | Rationale |
| --- | --- | --- |
| Decision facilitation | Create `decision-driven` | Existing grill skills interview until a full design tree is empty and ask a whole frontier of questions per round. That conflicts with one-decision framing, early exit, and momentum. |
| Domain modelling | Adopt `domain-modeling` unchanged | High-quality glossary and sparse ADR practice, MIT, portable Markdown. Vendored under `skills/domain-modeling/` so installers can discover it. |
| System mapping | Create `system-mapping` | No inspected skill maps existing systems proportionally while labelling observed vs inferred behaviour. |
| Empirical discovery | Create `empirical-discovery` | `webapp-testing` is Playwright-specific. Discovery needs a vendor-neutral evidence loop. |
| Verification-driven specification | Create `verification-driven-specification` | `to-spec` synthesises user stories and depends on a setup skill. It does not require independently verifiable Given / When / Then criteria. |
| Independent verification | Create `independent-verification` | `verification-before-completion` correctly demands fresh evidence, but does not separate fidelity, correctness, coverage, and human acceptance. |
| Causal analysis | Create `causal-analysis` | Debugging skills find root cause. They do not trace change propagation, caches, or lifecycle races. |
| Scope and triage | Create `scope-and-triage` | `triage` is an issue-tracker state machine and depends on setup. Implementation discoveries need a lighter classifier. |
| Knowledge compounding | Create `knowledge-compounding` | `retro` improves agent environment files. It does not generalise methodology or protect a personal skills repository from project leakage. |
| Brainstorming / planning frameworks | Exclude | Superpowers brainstorming and writing-plans impose mandatory design docs and plan files before implementation. |
| Mandatory TDD | Exclude from default | Both inspected TDD skills are high ceremony or require pre-agreed seams. Use them optionally if a project already wants test-first discipline. |
| Exhaustive grilling | Exclude from default | Useful when a human asks to be interviewed relentlessly. Not the default collaboration mode. |
| Issue decomposition frameworks | Exclude | `to-tickets`, `wayfinder`, and `implement-spec` depend on tracker setup and multi-agent orchestration. |
| Skill authoring mega-skills | Exclude | Anthropic and OpenAI skill creators are capable but heavy and product-specific. This repository documents authoring in `CONTRIBUTING.md`. |
| Codebase documentation generators | Exclude | `acquire-codebase-knowledge` requires a fixed seven-document output. |

## Inspected candidates

### mattpocock/skills

| Path | Finding | Disposition |
| --- | --- | --- |
| `skills/productivity/grill-me/SKILL.md` | Thin wrapper that invokes `grilling`. `disable-model-invocation: true`. | Exclude from default |
| `skills/productivity/grilling/SKILL.md` | Relentless interview, design tree, whole-frontier rounds, no action until shared understanding is confirmed. Facts are the agent's job. | Do not adopt unchanged; reuse the "facts are the agent's job" principle in `decision-driven` |
| `skills/engineering/grill-with-docs/SKILL.md` | Invokes `grilling` and `domain-modeling` together. | Exclude from default |
| `skills/engineering/domain-modeling/SKILL.md` | Challenges terms, updates glossary inline, offers ADRs only when hard to reverse, surprising, and a real trade-off. | Adopt unchanged |
| `skills/engineering/diagnosing-bugs/SKILL.md` | Strong feedback-loop diagnosis. Higher ceremony than a typo-level fix. | Optional, not default |
| `skills/engineering/tdd/SKILL.md` | Requires confirmed seams before tests. | Optional, not default |
| `skills/engineering/to-spec/SKILL.md` | Conversation-to-spec synthesis; tracker publish; setup dependency. | Exclude |
| `skills/engineering/to-tickets/SKILL.md` | Tracer-bullet tickets with blocking edges; setup dependency. | Exclude |
| `skills/engineering/triage/SKILL.md` | Tracker role state machine. | Exclude |
| `skills/engineering/retro/SKILL.md` | Environment retrospective for steering files and guardrails. | Exclude from default |
| `skills/engineering/codebase-design/SKILL.md` | Deep-module vocabulary. Useful, but not required for the core metric. | Optional |
| `skills/engineering/wayfinder/SKILL.md` | Multi-session decision map on an issue tracker. | Exclude |
| `skills/engineering/research/SKILL.md` | Background research agent writing a cited note. | Exclude |
| `skills/engineering/implement-spec/SKILL.md` | Subagent integration-branch implementation. | Exclude |
| `skills/productivity/writing-for-agents/SKILL.md` | Strong guidance for agent-facing documents. | Optional for skill authors |
| `skills/engineering/setup-matt-pocock-skills/SKILL.md` | Repository-specific setup for the rest of that pack. | Exclude |

### obra/superpowers

| Path | Finding | Disposition |
| --- | --- | --- |
| `skills/brainstorming/SKILL.md` | Mandatory before creative work; design approval gate; chains into writing-plans. Improved in v7.1.0, still high ceremony. | Exclude |
| `skills/systematic-debugging/SKILL.md` | Root-cause-first debugging. Overlaps optional `diagnosing-bugs`. | Optional, not default |
| `skills/test-driven-development/SKILL.md` | Iron-law TDD for any feature or bugfix. | Exclude from default |
| `skills/verification-before-completion/SKILL.md` | Evidence before completion claims. | Principles absorbed; skill not installed by default to avoid duplicate completion gates |
| `skills/writing-skills/SKILL.md` | TDD-for-skills with mandatory baseline subagent tests. | Exclude; too heavy for this repository's maintenance loop |
| `skills/using-superpowers/SKILL.md` | Requires skill invocation before any response, including a 1% chance rule. | Exclude; conflicts with conservative activation |
| `skills/writing-plans/SKILL.md` | Mandatory plan document before multi-step implementation. | Exclude |
| `skills/requesting-code-review/SKILL.md` | Subagent review before merge. | Optional, not default |

### Other repositories

| Path | Finding | Disposition |
| --- | --- | --- |
| `anthropics/skills/skills/skill-creator` | Full eval loop, Claude-oriented, large supporting tree. Apache-2.0 in-skill. | Exclude |
| `anthropics/skills/skills/webapp-testing` | Playwright local webapp toolkit. | Exclude |
| `openai/skills/skills/.system/skill-creator` | Codex skill authoring guide. Repository deprecated. | Exclude |
| `github/awesome-copilot/skills/prd` | Full PRD generation. | Exclude |
| `github/awesome-copilot/skills/acquire-codebase-knowledge` | Mandatory seven-document codebase pack. | Exclude |

## Adoption mechanism

`domain-modeling` is vendored at the pinned MIT revision so this repository remains installable without a second network fetch. `upstream/domain-modeling/LICENSE` preserves the upstream copyright notice.

To refresh the adopted skill:

1. Inspect the new upstream revision.
2. Update the pin in this file and `dependencies/upstream-skills.json`.
3. Replace `skills/domain-modeling/` with the inspected files, preserving the upstream license.
4. Re-run validation and privacy checks.

Optional upstream skills should be installed from their own repositories at a pinned revision, not copied into this pack by default:

```bash
npx skills add mattpocock/skills@558baad362af1352fb24c7998d758ba15ed8d581 --skill diagnosing-bugs
npx skills add obra/superpowers@522986dabe61efd8bee711a6ffe30df679cf6195 --skill verification-before-completion
```

Do not install an entire upstream pack because one skill is useful.
