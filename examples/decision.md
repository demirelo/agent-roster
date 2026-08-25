# Decision Example

## Prompt

```text
$agent-roster sol, terra, luna | decide whether our API should use
cursor pagination or offset pagination. Use the requirements in ADR-draft.md.
Consensus must be qualified. State the conditions under which the rejected
option would become preferable.
```

## Expected flow

1. Each seat reads the same requirements and forms an independent recommendation.
2. The lead separates factual claims, workload assumptions, and preference trade-offs.
3. Seats cross-examine the disputed assumptions, such as stable ordering, random access, and data growth.
4. Each seat revises its recommendation before seeing the proposed decision.
5. The lead drafts the decision and asks every seat to accept, accept with a caveat, or reject.
6. The final answer includes the decision, decisive evidence, caveats, and any unresolved dissent.

Agreement alone is insufficient if the chosen design violates a stated requirement.
