# Example: notification service scope control

Fictional system: a notification service.

## Current task

Send an email when an order is confirmed.

## Discovery during implementation

The email template contains a typo. The retry queue also lacks a dead-letter path.

## Classification

- Template typo in the confirmation email: small adjacent correction if it is in the same template being changed.
- Missing dead-letter path: separate actionable issue, unless confirmation mail is currently being lost because of it.
- Unrelated SMS provider refactor: out of scope.

## Capture

If the dead-letter gap is real, file a separate issue with observed retry behaviour and a verification procedure. Do not silently redesign the queue as part of the email task.
