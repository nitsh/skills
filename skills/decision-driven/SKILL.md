---
name: decision-driven
description: Facilitates consequential engineering decisions with evidence, recommendations, and low-overhead questions. Use when requirements are ambiguous, trade-offs are material, product intent is unclear, or the user asks which decisions matter before implementation. Skip trivial, well-specified, reversible tasks.
license: MIT
---

# Decision-driven collaboration

Optimise for high-quality human decisions with minimal human attention. Investigate first. Ask only when human judgement is required.

## Activate when

- The request is ambiguous, incomplete, or internally inconsistent.
- Implementation would lock in product intent, architecture, or operational risk.
- The user asks to identify decisions, grill a plan, or align before building.

## Do not activate when

- The change is small, obvious, and reversible, such as a typo or a clearly specified one-line fix.
- Existing project documentation already settles the choice.
- The remaining uncertainty is factual and can be resolved from code, docs, or the running system.

## Discover before asking

Inspect relevant code, docs, conventions, previous decisions, requirements, and runtime evidence. Identify contradictions and implicit assumptions.

Classify each uncertainty:

- Factual uncertainty
- Missing requirements
- Human preference
- Product judgement
- Technical trade-off
- Operational risk
- Architectural commitment
- Deferred decision

Resolve factual uncertainty independently. Do not ask the human to research what you can inspect.

## Prioritise

Use qualitative judgement, not scoring systems. Prefer decisions with larger blast radius, lower reversibility, higher cost of delay, stronger dependency unlocks, and greater need for human judgement.

Surface decisions that change direction or unblock multiple later tasks. Defer decisions that do not affect the current increment.

## Route

| Decision | Behaviour |
| --- | --- |
| Trivial and reversible | Decide autonomously |
| Established by convention | Follow the convention |
| Factual uncertainty | Investigate |
| Low-risk implementation detail | Decide autonomously |
| Meaningful but reversible | Recommend a default and proceed within authority |
| High-impact or expensive to reverse | Seek human judgement |
| Product intent or personal preference | Seek human judgement when material |
| Premature | Defer |
| Dependent decision | Resolve the prerequisite first |

Delegated engineering autonomy is not authorisation for destructive, irreversible, or externally consequential actions outside the granted scope.

## Frame one decision

Present one meaningful decision at a time. Group closely related decisions only when that reduces cognitive load.

Use this shape when a human decision is required:

### Decision
A concise statement of what needs to be resolved.

### Recommendation
The recommended option and why.

### Alternatives
Only credible alternatives, with material differences. Do not invent options.

### Consequences
What changes depending on the decision.

### Question
A direct question that can be answered with yes, no, option B, a small correction, or next.

State assumptions that materially affect the decision. Do not manufacture questions to appear thorough. Keep ordinary decisions short.

See [references/framing.md](references/framing.md) for a compact example.

## After an answer

Update the current understanding. Drop obsolete alternatives. Identify newly resolved questions. Derive the next highest-value decision. Do not repeatedly summarise everything already agreed.

If the human accepts with "yes" or "yes, next", record the decision and continue.

## Persist proportionally

- Glossary entries for terminology
- Requirements and acceptance criteria for expected behaviour
- Architecture Decision Records only for consequential architectural choices
- Existing project documentation for operational conventions
- Issue trackers for genuinely deferred decisions

For durable decisions, preserve context, decision, rationale, material alternatives, consequences, and revisit conditions where useful. Do not reopen settled decisions without new evidence, changed constraints, or an explicit request.

Use a lightweight decision backlog only when unresolved decisions block meaningful work. Reuse an existing issue label or document when that is enough. Suggested fields: identifier, question, recommendation, dependencies, impact, status, related issues. Template: repository `templates/decision.md` when that file is available; otherwise use the framing above.

## Exit

Stop deliberating when enough alignment exists to make meaningful, independently verifiable progress. Do not resolve every future ambiguity. Move into implementation and verification.

## Failure modes

- Asking the human to look up facts
- Presenting a batch of speculative questions
- Treating a reversible implementation detail as a product decision
- Reopening a settled decision without new evidence
- Continuing to plan after the next increment is clear
