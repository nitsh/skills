---
name: verification-driven-specification
description: Turns features, bugs, and requests into independently verifiable requirements and issues. Use when work lacks acceptance criteria, a feature is described without observable expectations, or the user asks to convert a request into verifiable issues. Skip tiny changes whose expected result is already obvious.
license: MIT
---

# Verification-driven specification

Write requirements that another person or agent can verify without reading the implementation plan.

## Activate when

- A feature, bug, or request cannot yet be independently verified.
- The user asks for issues, acceptance criteria, a spec, or a definition of done.
- Implementation should not start until expected behaviour is clear enough to check.

## Do not activate when

- The expected result is already obvious and local, such as correcting a misspelled label.
- An existing issue already contains sufficient observable acceptance criteria.

## Structure

Use the sections that help. Omit empty ceremony.

- Context
- Current behaviour
- Desired behaviour
- Scope
- Out of scope
- Preconditions
- Actions
- Expectations
- Invariants
- Failure scenarios
- Verification procedure
- Definition of done

Prefer Given / When / Then for behavioural requirements.

Example:

```
Given a document has an unpublished modification
When an authorised editor publishes the document
Then readers can access the new published version
And the previous draft state is no longer presented as unpublished
```

Prefer externally observable behaviour over implementation prescriptions. Acceptance criteria that restate the intended code are not sufficient.

For existing UI behaviour, include relevant screenshots when available. For backend systems, include representative requests, responses, traces, or state transitions when useful.

Break large work into independently verifiable increments. Each increment should be reviewable on its own.

Templates: repository `templates/requirement.md` and `templates/issue.md` when available.

## Exit

Stop when a verifier could determine pass or fail without asking the author what they meant.

## Failure modes

- Specifying internal method names instead of observable behaviour
- Missing failure scenarios and invariants
- One oversized issue that cannot be verified until everything is done
- Acceptance criteria that merely repeat the title
