# Consensus Protocol

Read this when the task needs more detail than the core workflow in `SKILL.md`.

## Resolve seats

Create a stable seat for every roster entry, including repeated models. Record the requested model, resolved model, role, and budget. Do not count the lead, judge, or editor as a voting seat unless the user placed that model in the roster.

If a harness substitutes a model because of availability or policy, disclose the substitution before accepting its contribution. If exact roster composition was material, pause for the user rather than silently continuing.

Use the harness's native isolated-agent or teammate mechanism. Give each seat a self-contained brief. Do not rely on inherited chat history, and do not permit seats to create unrequested sub-rosters.

## Independent position packet

Ask each seat for a compact packet:

```yaml
seat: stable identifier
resolved_model: exact model actually used
position: proposed answer, decision, or artifact
claims: material claims the result depends on
evidence: tests, sources, observations, or calculations
assumptions: unresolved premises
confidence: low | medium | high, with a short basis
failure_modes: strongest ways this could be wrong
blockers: missing inputs or capabilities
```

Confidence is a calibration aid, not a vote weight. Do not ask for hidden chain-of-thought.

## Comparison matrix

The lead builds a neutral matrix before revealing peer positions:

| Issue | Positions | Evidence | Best falsifier | Status |
| --- | --- | --- | --- | --- |
| Distinct claim or choice | Which seats support each option | Direct support and source quality | Test, counterexample, or missing fact that would decide it | agreed, disputed, or unknown |

Separate these categories:

- factual disagreement;
- different assumptions or definitions;
- value or preference trade-off;
- implementation trade-off;
- uncertainty caused by missing evidence;
- merely different wording.

Do not flatten different assumptions into a majority answer.

## Cross-examination

Send each seat only the disagreements it can help resolve. Good packets contain a conflicting claim, its evidence, and the question that would discriminate between positions. Ask for one or more of:

- a counterexample;
- a falsifying or regression test;
- source verification;
- an assumption check;
- a concrete repair;
- a trade-off statement with conditions under which each option wins.

Avoid pasting persuasive transcripts, full peer artifacts, or model identities when identity is irrelevant. Anonymize positions when practical to reduce prestige and anchoring effects.

Each seat then returns a revised position, evidence that changed its mind, remaining objections, and updated confidence.

## Consensus rules

Use the rule the user chose. Otherwise use qualified consensus.

- **Qualified consensus:** every seat accepts or accepts with a non-material caveat; no material evidence-backed objection remains.
- **Unanimity:** every seat accepts without a material caveat.
- **Supermajority:** useful for preferences or reversible choices, but never converts a factual claim into truth.
- **Judge:** the named judge decides after addressing every material objection; preserve rejected minority reasoning.
- **Verifier threshold:** deterministic tests or thresholds decide; agent agreement cannot override a failure.

Under the default rule, an objection is material only when it:

1. names a specific claim, assumption, constraint, requirement, risk, or value choice;
2. explains how it could change the decision or output;
3. provides checkable evidence, a falsifiable rationale, or an explicit value conflict; and
4. states what evidence, test, repair, or owner decision could resolve it.

Time-box deliberation in proportion to task risk. Unresolved material factual objections trigger verification or an uncertainty-marked `no consensus`; a vote cannot erase them. Route unresolved value or preference conflicts to the user or another named decision owner. Use a supermajority fallback only when it was declared in advance for low-stakes, reversible, latency-sensitive work and no material factual objection remains.

The lead's materiality rulings must be reasoned, logged, and reviewable. When practical, use an independent or rotating facilitator and allow a disputed ruling to escalate to the verifier or decision owner.

For the late consensus check, circulate the proposed result and require:

```yaml
verdict: accept | accept-with-caveat | reject
objection: specific remaining issue, or none
evidence: support for the objection
required_change: smallest change that would resolve it
```

A bare rejection does not block consensus, but an evidence-backed material rejection does. The lead may run one focused repair round, then must either verify consensus or report no consensus. An unavailable seat has not accepted; report the incomplete check rather than counting silence as assent.

## Task patterns

### Create

Use independent concepts, plans, or claim maps first. Choose an evidence-backed structure, assign one lead to produce the coherent artifact, then run the late consensus check.

### Improve or review

Keep the original artifact fixed during independent review. Consolidate findings into an issue ledger, make one controlled revision, and compare it with the original for regressions.

### Diagnose or decide

Generate independent hypotheses or options. Spend deliberation on discriminating tests and decision-relevant evidence rather than rhetorical debate.

### Implement

For alternatives, keep implementations isolated until comparison. For cooperative work, assign disjoint ownership and share interface contracts and blockers. Do not let multiple seats overwrite the same files.

## Final report

Report the actual roster, decision rule, comparison matrix, decisive evidence, information disclosed between seats, objection resolution, verification results, and minority position. State `no consensus` plainly when the bar was not met.
