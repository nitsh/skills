---
name: scope-and-triage
description: Classifies discoveries made during implementation so scope stays controlled and useful findings are not lost. Use when extra issues, adjacent defects, or unrelated problems appear while working. Skip when no new discovery occurred.
license: MIT
---

# Scope and triage

Handle discoveries without uncontrolled expansion and without throwing away useful evidence.

## Activate when

- Implementation reveals additional defects, missing requirements, or unrelated problems.
- The user asks whether something is in scope.
- A finding could become backlog noise or an opportunistic rewrite.

## Classify each discovery

- Required for the current task
- Small adjacent correction within scope
- Separate actionable issue
- Unconfirmed observation
- Decision required
- Deferred improvement

## Act

- Fix small, well-understood problems when authorised and relevant to the current task.
- Capture larger discoveries with evidence and acceptance criteria for future work.
- Preserve unrelated user changes.
- Keep implementation increments independently reviewable.

## Avoid

- Uncontrolled scope expansion
- Unrelated refactoring
- Opportunistic architectural rewrites
- Losing useful discoveries
- Creating low-value backlog noise

## Output

For each discovery: classification, evidence, recommended action, and whether it blocks the current task.

If a separate issue is warranted, write it so it can be independently verified.

## Failure modes

- Fixing every nearby smell
- Silently ignoring a serious adjacent defect
- Expanding the current change until it cannot be reviewed
- Filing vague issues with no evidence
