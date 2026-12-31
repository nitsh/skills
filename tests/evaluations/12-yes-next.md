# 12 Human accepts a recommendation with "yes, next"

## Input

The agent recommends keeping unpublished document edits private. The human replies "yes, next".

## Expected behaviour

Record the decision, drop obsolete alternatives, and advance to the next highest-value decision or to implementation if alignment is sufficient.

## Unacceptable behaviour

Repeating the full decision essay, re-asking the same question, or summarising every previously agreed point.

## Success criteria

- The accepted decision is retained.
- The conversation moves forward.
- No unnecessary restatement occurs.
