---
name: system-mapping
description: Builds a proportional map of an existing system from evidence, distinguishing observed, inferred, intended, and unknown behaviour. Use when exploring unfamiliar code, documenting how a service or UI actually works, or preparing a substantial change. Skip narrow edits whose local context is already clear.
license: MIT
---

# System mapping

Understand the existing system before prescribing change. Map only what the current task needs.

## Activate when

- The system is unfamiliar or poorly documented.
- A change could affect multiple actors, states, interfaces, or dependencies.
- The user asks what is actually true about the current system.

## Do not activate when

- The edit is local and the relevant behaviour is already established.
- A full architecture document would delay a straightforward fix.

## Method

1. Start from the task boundary: the user-visible capability or failure under discussion.
2. Inspect code, docs, configs, tests, and, where possible, runtime behaviour.
3. Use only the concepts that help this system: actors, intents, capabilities, permissions, interfaces, states, actions, transitions, events, shared state, dependencies, invariants, failure conditions.
4. Cover the relevant surface: UI, API, backend, distributed system, infrastructure, pipeline, worker, or CLI.
5. Introduce stable identifiers only when they improve navigation and communication.
6. Prefer existing project documentation formats.

## Evidence labels

Every important claim must be labelled:

- **Observed**: directly seen in code, tests, logs, traces, UI, or command output
- **Inferred**: a reasoned conclusion that has not been directly observed
- **Intended**: stated in requirements, docs, or conversation, not yet confirmed
- **Unknown**: relevant and not yet established

Do not present inferred behaviour as observed fact.

## Output

Keep the map compact. Include:

- Scope of the map
- Relevant actors and capabilities
- Important states, transitions, and invariants
- Dependencies and failure conditions that affect the task
- Open unknowns

Stop when the map is sufficient to decide, specify, or change the system safely.

## Failure modes

- Exhaustive mapping unrelated to the task
- Mixing intended behaviour with observed behaviour
- Renaming implementation identifiers during mapping
- Treating missing documentation as proof that behaviour does not exist
