---
name: knowledge-compounding
description: Extracts reusable engineering knowledge from completed work and routes it to the right destination without leaking project-specific details. Use after a productive workflow, repeated corrections, a recurring solved problem, or when the user asks to generalise a practice. Do not run automatically after routine tasks.
license: MIT
---

# Knowledge compounding

Leave the next similar task easier to understand, modify, and verify. Do not create documentation for its own sake. Do not silently change shared global behaviour during routine project work.

## Activate when

- A recurring engineering problem has been solved.
- The human repeatedly corrects agent behaviour.
- A useful verification workflow emerges.
- A significant misunderstanding reveals missing terminology.
- A reusable decision-making pattern emerges.
- A particularly productive collaboration is identified.
- The user explicitly asks to generalise a workflow.

## Classify the knowledge

| Knowledge | Destination |
| --- | --- |
| Product-specific terminology | Project glossary |
| Project architecture | Project documentation |
| Project-specific verification | Project-local skill |
| Durable design decision | Project ADR |
| Reusable engineering methodology | Personal skills repository |
| Temporary task context | Current conversation or task |

## Promote a reusable skill

Only when the knowledge is methodology, not project context:

1. Identify the transferable principle.
2. Remove all project-specific context.
3. Check for existing equivalent skills.
4. Prefer improving an existing skill over creating another.
5. Write generic instructions.
6. Add fictional examples where beneficial.
7. Add behavioural evaluation scenarios.
8. Inspect for sensitive information.
9. Review the change for portability.

Do not copy project instructions into a personal skills repository. Do not modify shared skills unless the user explicitly asks to promote the learning.

## Promotion workflow

1. Draft the proposed skill or skill change in the current project or conversation.
2. Show the transferable principle and the removed project details.
3. Ask for explicit approval before writing to the personal skills repository.
4. After approval, apply the change, validate structure, and re-check privacy.

## Exit

Stop when each useful learning has a destination, or when nothing durable was learned.

## Failure modes

- Promoting project jargon into shared skills
- Creating a new skill that duplicates an existing one
- Writing a retrospective that changes nothing
- Updating global agent behaviour without an explicit request
