# Diagnosis and Software Examples

## Diagnose a regression

```text
/agent-roster opus, sonnet, haiku | diagnose why p95 latency doubled after
release 1.8. Use traces/, metrics.csv, and the deployment diff. Require a
discriminating test before consensus.
```

The first pass should produce independent hypotheses. Cross-examination should exchange observations and proposed tests, not complete peer narratives. Consensus follows the test evidence.

## Compare implementation designs

```text
$agent-roster sol, terra, luna | design an idempotent webhook processor for
the constraints in REQUIREMENTS.md | judge=sol | consensus=judge
```

The lead keeps design proposals independent, builds a trade-off matrix, and asks for failure cases. The judge must address every material objection before deciding.

## Cooperative implementation

```text
$agent-roster sol, terra, luna | implement the approved webhook design.
Assign disjoint file ownership, share interface contracts, and require the
full test suite before qualified consensus.
```

This is a cooperative task, so dependency messages are allowed. Workers should not overwrite the same files, and passing tests override votes.
