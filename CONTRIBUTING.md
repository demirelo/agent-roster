# Contributing

Contributions are welcome when they improve the protocol without making it harness-specific or turning agreement into evidence.

## Before opening a change

- Keep `SKILL.md` concise and portable under the Agent Skills specification.
- Put task-specific or harness-specific detail in `references/` or `examples/`.
- Preserve exact roster resolution and disclose model substitutions.
- Keep independent first positions before peer exposure.
- Require specific objections and honest `no consensus` outcomes.
- Do not add unsupported claims about quality, cost, or generality.

## Validate

Run the open-format validator:

```bash
skills-ref validate .
```

Codex contributors can also run the bundled `skill-creator` validator against the repository root.

Test at least these cases manually:

1. an explicit mixed-model roster;
2. a repeated model seat;
3. an unavailable requested model;
4. a task with a deterministic verifier;
5. a subjective decision with a material dissent;
6. an artifact-improvement task where the original must be preserved.

Pull requests should explain the observed failure or missing behavior that motivated the change.
