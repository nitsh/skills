# Example: inventory reservation race

Fictional system: an inventory management service with a background reservation worker.

## Observation

A reservation can be created, then the item can be deleted before the worker finishes.

## Causal questions

- What state is persisted when reservation starts?
- What does the worker read later?
- What happens if the item is deleted mid-flight?
- Are retries able to recreate a reservation for a deleted item?

## Invariants

- A deleted item must not reappear because a stale worker completed.
- A reservation must not remain active for a missing item.

## Verification cases

- Delete the item after reservation starts and before the worker completes.
- Retry the worker after deletion.
- Confirm the reader API no longer offers the item.
