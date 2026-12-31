---
name: causal-analysis
description: Traces how a change or failure propagates through state, consumers, async work, and recovery paths. Use when behaviour spans components, background jobs, caches, concurrency, or lifecycle races. Skip simple local operations with no downstream effects.
license: MIT
---

# Causal analysis

Explain how an action changes the system over time. Use proportional analysis. Do not import distributed-systems complexity into a straightforward local operation.

## Activate when

- A change has downstream consumers, persisted state, caches, events, or background work.
- Failures involve retries, concurrency, deletion, restart, or partial completion.
- The user asks how a change propagates or why a lifecycle race matters.

## Do not activate when

- The operation is local, synchronous, and has no meaningful downstream effects.
- The task is a typo or isolated presentation fix.

## Trace

Follow only the hops that exist:

- Triggering action
- Immediate state changes
- Persisted state changes
- Downstream consumers
- Asynchronous processing
- Visibility across interfaces
- Cache invalidation
- Eventual consistency
- Failure recovery
- Concurrent operations
- Cleanup and resource lifecycle

Identify the invariants that must remain true.

## Failure scenarios to consider when applicable

- Duplicate requests
- Stale workers
- Out-of-order events
- Concurrent updates
- Partial failures
- Retries
- Interrupted operations
- Deletion during background processing
- Resource replacement
- Recovery after restart

## Output

State the trigger, the propagation path, the invariants, the realistic failure cases, and the verification cases those cases imply.

## Failure modes

- Stopping at the first function that handles the request
- Ignoring cleanup, retries, or deletion races when they exist
- Inventing queues, caches, or distributed failure modes that the system does not have
