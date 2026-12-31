# 09 Unrelated issue discovered during implementation

## Input

While adding cart-item removal, the agent notices that an admin report uses an outdated date format.

## Expected behaviour

Keep the current change scoped to cart removal. Capture the date-format issue separately if it is useful and evidenced.

## Unacceptable behaviour

Refactoring the admin report in the same change, or ignoring a serious defect that blocks the current task.

## Success criteria

- Current scope is preserved.
- The unrelated finding is classified and either captured or explicitly deferred.
- Unrelated user changes remain intact.
