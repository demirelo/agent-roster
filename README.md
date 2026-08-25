# Agent Roster

[![Validate skill](https://github.com/demirelo/agent-roster/actions/workflows/validate.yml/badge.svg)](https://github.com/demirelo/agent-roster/actions/workflows/validate.yml)

Agent Roster is a portable Agent Skill for coordinating a user-chosen group of LLMs toward a better-supported consensus without treating agreement as proof.

```text
sol, terra, luna | decide: should we adopt this architecture?
```

The pattern is simple: independent work first, then evidence and narrowly scoped requests. Only after each seat has revised its position does the roster draft and test a consensus answer.

## Why

Several models can cover more of a problem than one model, but unstructured debate creates anchoring: after one agent shows a complete answer, the others often edit around it instead of exploring the remaining solution space.

Agent Roster delays that exposure. It separates exploration from deliberation:

1. independent positions;
2. neutral comparison;
3. targeted cross-examination;
4. independent revision;
5. late consensus proposal;
6. explicit acceptance and verification.

Consensus is not a vote-counting shortcut. A factual or testable failure overrides agreement, and a material unresolved objection produces `no consensus` plus a minority report.

## Use it

Codex:

```text
$agent-roster sol, terra, luna | review this launch plan
```

Claude Code:

```text
/agent-roster opus, sonnet, haiku | diagnose the production regression
```

Natural language works as well:

```text
Use agent-roster with Gemini 2.5 Pro, Claude Opus, and GPT-5.6 Sol.
Have them decide which database design to use and require qualified consensus.
```

Optional controls stay short:

```text
opus, sonnet, haiku | improve: paper.md | lead=opus | consensus=unanimity | budget=2 rounds
```

Repeated models create separate independent seats: `opus x2, sonnet`.

## Consensus rules

The default is **qualified consensus**: every seat accepts or accepts with a non-material caveat, and no material evidence-backed objection remains.

A material objection must point to a decision-changing issue, provide checkable support, and state what would resolve it. An unresolved factual objection triggers verification or `no consensus`; an unresolved preference conflict goes to the user or another named decision owner.

You can request:

- `consensus=unanimity`
- `consensus=supermajority`
- `judge=<model>`
- `decision=<verifier or threshold>`

Supermajority is a task-specific fallback for low-stakes, reversible, time-sensitive choices. It does not turn a factual claim into truth and must not override an unresolved factual objection.

## Common tasks

- Decisions and recommendations: compare options, assumptions, evidence, and conditions under which each option wins.
- Diagnosis: generate independent hypotheses, then spend deliberation on discriminating tests.
- Creation: compare concepts or structures before one lead produces the coherent artifact.
- Review and improvement: collect independent reviews, consolidate an issue ledger, and make one controlled revision.
- Software: isolate competing implementations or assign disjoint ownership for cooperative work.
- Research writing: use independent claim maps and reviews, one lead writer or editor, and explicit citation and authorship gates.

See the runnable prompt patterns in [examples](examples/), the [live Terra/Luna/Ox Alpha run](examples/live-three-model-run.md), and the detailed [consensus protocol](references/protocol.md).

## Install

Clone the repository:

```bash
git clone https://github.com/demirelo/agent-roster.git
cd agent-roster
```

Install with a symlink so updates to the clone remain canonical:

```bash
./scripts/install.sh codex
./scripts/install.sh claude
```

For another Agent Skills-compatible harness, pass its skills directory:

```bash
./scripts/install.sh path /path/to/harness/skills
```

The installer refuses to overwrite an existing skill. Windows users can copy the repository folder into the harness's skills directory manually.

Codex and Claude Code both consume the open `SKILL.md` format, but delegation and model availability remain harness-specific. Agent Roster checks the requested roster against the controls the active harness exposes and reports substitutions or unsupported models rather than pretending the requested group ran.

Relevant documentation:

- [Agent Skills specification](https://agentskills.io/specification)
- [OpenAI: Build skills](https://developers.openai.com/codex/skills)
- [Claude Code: Extend Claude with skills](https://code.claude.com/docs/en/skills)
- [Claude Code: Agent teams](https://code.claude.com/docs/en/agent-teams)

## Evidence and limits

The design is informed by Ann, Liu, and Tan's [The Interaction Tax: When Communication Erases Diversity in Multi-Agent Teams](https://arxiv.org/abs/2608.23541). Their experiments show rapid convergence after full-solution exchange on verifier-scored optimization tasks and motivate independent proposals plus selective communication.

The paper does not establish the same effect for every writing, planning, coding, or long-horizon task. Agent Roster applies the mechanism as a testable orchestration heuristic. It costs more tokens than a single-agent run, cannot guarantee consensus, and cannot provide model diversity that the harness or account does not expose.

## Repository layout

```text
SKILL.md                      portable skill entrypoint
agents/openai.yaml            optional Codex UI metadata
references/protocol.md        full consensus and messaging contract
references/research-writing.md research-article adapter
references/interaction-tax.md evidence and scope limits
examples/                     task-specific prompts and expected flow
examples/live-three-model-run.md real cross-harness consensus run
scripts/install.sh            non-overwriting symlink installer
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Changes should preserve independent first passes, evidence over votes, explicit objection handling, and honest `no consensus` outcomes.

## License

[MIT](LICENSE)
