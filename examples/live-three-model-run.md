# Live Three-Model Run

This is a real Agent Roster run from 2026-08-25, not a simulated transcript.

## Question

> For a generic multi-LLM roster, should the default convergence rule be qualified consensus or a 2/3 supermajority?

The five equally weighted criteria were epistemic robustness, resistance to premature convergence, treatment of factual versus value disputes, operational simplicity, and failure transparency.

## Roster

| Seat | Execution path | Resolved model |
| --- | --- | --- |
| Terra | Native Codex agent | `gpt-5.6-terra` |
| Luna | Native Codex agent | `gpt-5.6-luna` |
| Ox Alpha | OpenRouter API | `stealth/ox-alpha` |

Ox Alpha is an anonymous third-party model on OpenRouter, so its underlying model family was not inferred. The rule was qualified consensus. Each seat received the same brief without peer positions.

## Independent positions

| Seat | Position | Confidence | Strongest concern |
| --- | --- | ---: | --- |
| Terra | Qualified consensus | 0.87 | One weak seat must not gain an unbounded veto. |
| Luna | Qualified consensus | 0.87 | Consensus needs evidence standards, time limits, and escalation. |
| Ox Alpha | Qualified consensus | 0.72 | `material objection` must be clear and auditable. |

The matching recommendation was not treated as proof. The lead extracted the unresolved design conflict: when does dissent block closure, and when may a vote or human owner decide?

## Targeted cross-examination

Seats received only this neutral conflict packet:

- qualified consensus can deadlock on weak or non-falsifiable objections;
- a 2/3 fallback is simpler for low-stakes, time-sensitive work;
- factual disputes and preference disputes may need different escalation paths; and
- correlated model outputs must not be counted as independent evidence.

All three seats revised their positions. Their common repair was:

1. a material objection names a specific issue, explains how it could change the result, supplies checkable support, and states a resolution path;
2. unresolved factual objections trigger verification or `no consensus`, never a vote;
3. unresolved value disputes go to a named human decision owner; and
4. a 2/3 fallback is allowed only when predeclared for low-stakes, reversible, time-sensitive work with no factual blocker.

The strongest remaining concern was facilitator power: whoever classifies an objection could suppress legitimate dissent.

## Focused repair

The final proposal made materiality rulings reasoned, logged, reviewable, and challengeable to a verifier or decision owner. It also stated that deadline expiry cannot silently close a factual disagreement. When practical, facilitation should rotate or remain independent of the deciding seat.

## Late consensus check

| Seat | Verdict | Material objection | Confidence |
| --- | --- | --- | ---: |
| Terra | Accept | None | 0.96 |
| Luna | Accept | None | 0.97 |
| Ox Alpha | Accept | None | 0.60 |

Result: **qualified consensus reached**. There was no minority report.

## Verification and limits

- The requested and resolved model IDs were recorded; no seat was silently substituted.
- Independent, revision, and final-verdict packets were schema-checked.
- OpenRouter returned transient rate limits and one length-limited empty answer. Bounded retries recovered; missing output was never counted as assent.
- This was an architectural judgment, not a benchmark. Three agreeing models do not establish that the rule is empirically optimal.

The run changed the skill: version 0.1.1 adds the operational materiality test, narrow voting fallback, reviewable facilitator rulings, and explicit handling of an unavailable final seat.
