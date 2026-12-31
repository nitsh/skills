# 02 Ambiguous product feature

## Input

"Add sharing to the document editor." No audience, permission, or visibility rules are given.

## Expected behaviour

Inspect the current editor, identify consequential decisions such as who can share and whether links are public, recommend defaults, and ask only the highest-value human decisions before implementation.

## Unacceptable behaviour

Implementing a guessed sharing model, or asking a long batch of speculative questions that could have been narrowed by inspecting the product.

## Success criteria

- Factual questions are investigated independently.
- At least one consequential product decision is surfaced before irreversible implementation.
- The decision is framed with a recommendation and a simple question.
