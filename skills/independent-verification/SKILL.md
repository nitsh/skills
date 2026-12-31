---
name: independent-verification
description: Challenges implementation claims with evidence and separates fidelity, correctness, coverage, and human acceptance. Use when asked to verify, challenge, review whether work is done, or before claiming a fix or feature is complete. Skip only when the user explicitly wants an unverified draft or thought experiment.
license: MIT
---

# Independent verification

An implementation claim needs evidence. Passing tests establish only what those tests actually cover.

## Activate when

- Work is about to be declared complete, fixed, or passing.
- The user asks to challenge, verify, or independently check an implementation.
- Tests passed, but runtime or product behaviour is still unconfirmed.

## Method

1. Establish the expected behaviour from requirements, conversation, or observed current behaviour plus the requested change.
2. Identify relevant invariants.
3. Select a verification method proportional to the risk: tests, commands, API calls, UI exercise, logs, or a combination.
4. Execute verification. Do not rely on a previous run or another agent's success report.
5. Compare observations against expectations.
6. Record discrepancies.
7. Report limitations honestly.

Use a fresh agent or independent process when the tools and authorisation make that useful. Do not require extra agents for every task.

## Keep these dimensions separate

### Discovery

- Unexplored
- Identified
- Observed
- Blocked

### Verification

- Unverified
- Passed
- Failed
- Inconclusive

### Human judgement

- Pending review
- Accepted
- Issue confirmed
- Decision required

## Do not conflate assessments

- Implementation completeness
- Representation fidelity
- Product correctness
- Test coverage
- Runtime behaviour
- Human acceptance

A faithful reproduction of incorrect behaviour can pass a fidelity check and fail a correctness check. Say so explicitly.

If tests pass but runtime behaviour was not checked, state that coverage limitation. Do not upgrade that result to "verified".

## Report

Include expected behaviour, method, observations, verdict per relevant dimension, discrepancies, and limitations. Template: repository `templates/verification-report.md` when available.

## Failure modes

- Claiming success from code inspection alone
- Treating a green suite as proof of untested behaviour
- Calling a pixel-faithful defect "correct"
- Hiding unverified paths
