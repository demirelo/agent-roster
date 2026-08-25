# Evidence and Scope

This protocol is informed by [The Interaction Tax: When Communication Erases Diversity in Multi-Agent Teams](https://arxiv.org/abs/2608.23541) by Summer Eunhyung Ann, Haokun Liu, and Chenhao Tan.

The study tests 11 verifier-scored optimization tasks under matched budgets. Different model families found structurally different candidates, while full-solution exchange made candidates more similar after one round. Independent proposal generation preserved diversity. Critique helped most when it identified a concrete, locally repairable violation.

Important limits:

- The main benchmark used five seeds per condition.
- The diversity factorial covered three tasks and was sensitive to one influential task.
- The study does not establish the same effect for open-ended writing, planning, dialogue, or long-horizon software work.
- It does not directly determine which low-bandwidth communication channel is best.

Use independent first passes and late integration as a default heuristic, not a universal law. Compare against a single-agent or independent-sampling baseline when cost or quality matters.
