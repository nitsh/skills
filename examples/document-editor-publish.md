# Example: document editor publish flow

Fictional system: a document editor with drafts and published versions.

## Ambiguous request

"Editors should be able to publish documents."

## Decision facilitation

Facts the agent can inspect: whether drafts already exist, who can currently edit, and what readers currently see.

Decision for the human:

### Decision

Should readers see unpublished edits?

### Recommendation

No. Keep drafts private until an authorised editor publishes.

### Question

Keep drafts private until publish? Yes / no / another rule.

## Verifiable requirement

```
Given a document has an unpublished modification
When an authorised editor publishes the document
Then readers can access the new published version
And the previous draft state is no longer presented as unpublished
```

## Verification

A passing unit test for the publish function is not enough. A verifier should publish through the same interface an editor uses and then open the reader view.
