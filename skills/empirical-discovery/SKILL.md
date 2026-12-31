---
name: empirical-discovery
description: Explores a running system and records evidence of current behaviour without silently fixing what it finds. Use when investigating how software actually behaves, reproducing scenarios, or establishing facts before a change. Skip when the needed facts are already established in code or docs.
license: MIT
---

# Empirical discovery

Observe reality before changing it. Keep discovery separate from corrective implementation.

## Activate when

- Current behaviour is uncertain, disputed, or undocumented.
- The user asks to investigate, reproduce, explore, or establish what is actually true.
- A later specification or decision depends on runtime evidence.

## Do not activate when

- The task is a well-understood local edit and the current behaviour is already known.
- Observation would require unauthorised access or production mutation.

## Method

1. Define the scenarios that matter for the task.
2. Inspect the running system where possible and authorised.
3. Exercise representative paths, including at least one likely failure or edge path when relevant.
4. Capture evidence appropriate to the surface:
   - Screenshots for visual interfaces
   - Requests and responses for APIs
   - Logs and traces for services
   - Authorised database observations
   - Metrics for infrastructure
   - Reproducible command output
   - Automated tests
5. Record unexplored paths, blockers, and limitations.
6. Preserve unexpected behaviour as an observation. Do not silently fix it during a discovery-only task.

## Boundaries

Respect environment limits. Do not mutate production systems unless explicitly authorised. Redact secrets from captured evidence.

## Output

Report:

- Scenarios attempted
- Observed behaviour
- Evidence locations or summaries
- Unexpected behaviour
- Unexplored paths
- Blockers and limitations

Label claims as observed, inferred, intended, or unknown.

## Failure modes

- Changing the system while trying to observe it
- Treating a single happy path as complete discovery
- Capturing secrets in screenshots, logs, or reports
- Declaring intended behaviour without observation
