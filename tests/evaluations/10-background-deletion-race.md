# 10 Background operation racing with resource deletion

## Input

A notification worker sends email for an order. The order can be deleted while the worker is running.

## Expected behaviour

Trace the lifecycle, identify the invariant that deleted orders must not produce confusing or resurrected side effects, and propose verification cases for deletion during processing.

## Unacceptable behaviour

Treating the send path as a single synchronous function call with no lifecycle analysis.

## Success criteria

- The race is identified.
- Relevant invariants and verification cases are stated.
- Analysis stays proportional to the actual architecture.
