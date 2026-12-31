# Workflows

Compose the minimum skills needed. A small, obvious change stays small.

## Ambiguous feature

1. `decision-driven`
2. `domain-modeling` if terminology is unstable
3. `verification-driven-specification`
4. Implementation
5. `independent-verification`

## Existing system investigation

1. `empirical-discovery`
2. `system-mapping`
3. `causal-analysis` if behaviour propagates
4. Findings and decisions

## Straightforward bug fix

1. Reproduce
2. Diagnose
3. Fix
4. Verify with `independent-verification`

## Significant architectural change

1. Existing system exploration
2. Decision prioritisation
3. Human alignment
4. Decision record
5. Incremental implementation
6. Verification

## Completed productive workflow

1. Retrospective
2. Knowledge classification
3. Generalisation
4. Skill improvement, only after explicit promotion

## Responsibility boundaries

| Skill | Owns | Does not own |
| --- | --- | --- |
| `decision-driven` | Human decisions and routing | Exhaustive design interviews |
| `domain-modeling` | Shared vocabulary and sparse ADRs | System-wide architecture maps |
| `system-mapping` | Proportional models of existing systems | Runtime scenario execution |
| `empirical-discovery` | Observing current behaviour | Fixing what it finds |
| `verification-driven-specification` | Verifiable requirements and issues | Implementation |
| `independent-verification` | Challenging completion claims | Writing the original spec |
| `causal-analysis` | Propagation, invariants, lifecycle races | Local typo fixes |
| `scope-and-triage` | Discoveries during implementation | Issue-tracker process design |
| `knowledge-compounding` | Routing reusable learnings | Silent global skill updates |

## Activation

Keep automatic activation conservative. Skills must not repeatedly invoke one another or form circular dependencies. If two skills apply, use the one that matches the current bottleneck, then continue.
