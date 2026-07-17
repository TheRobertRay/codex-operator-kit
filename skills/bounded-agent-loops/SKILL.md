---
name: bounded-agent-loops
description: Design or run verifier-driven agent loops with explicit goals, state, stop conditions, proof budgets, and approval boundaries; avoid open-ended autonomy when failure cannot be rejected.
---

# Bounded Agent Loops

Use a loop only when the agent can act end to end against a real verifier.

## Fit Gate

A loop is a good fit when most of these are true:

- the work is multi-step, repeated, or likely to need more than one attempt;
- bad output can be rejected by tests, logs, screenshots, artifacts, or a concrete rubric;
- the agent has the tools and context to perform the whole cycle;
- completion is objective enough that the user does not need to grade every pass;
- the expected value justifies the extra state and review cost.

Otherwise, use a normal prompt or a short manual workflow.

## Loop Contract

Define:

- **Goal:** exact outcome.
- **Inputs:** sources that must be read first.
- **Non-goals:** files, systems, data, people, or side effects to avoid.
- **Verifier:** command, artifact, live check, or rubric that can reject failure.
- **State:** compact record of attempts and next action.
- **Stop:** success plus hard caps for time, iterations, cost, or no-progress passes.
- **Approval boundary:** credentials, payments, destructive actions, external sends, production writes, or broad access.
- **Receipt:** final evidence and residual risk.

If the only verifier is model self-grading, label it weak and do not schedule the loop unattended.

## Iteration Order

1. Discover current state and the latest failure signal.
2. Select one focused next action.
3. Make the smallest change likely to improve the verifier.
4. Run the verifier.
5. Record what changed, what passed or failed, and the next move.
6. Continue, stop, or ask only when the contract requires it.

## Proof Budget

- Ordinary reversible work: direct readback or one authoritative signal.
- Moderate-risk work: one targeted test, lint, build, route check, or artifact review.
- Consequential or hard-to-detect failure: stronger live proof or an independent review.

More proof is not automatically better. Every check should answer a material risk.

## Compact State

```text
objective:
iteration:
changed:
verification:
failed_or_weak:
next:
blockers:
```

## Stop Rules

Stop when:

- the verifier passes;
- a hard cap is reached;
- progress stalls for two consecutive iterations;
- the approval boundary is hit;
- the task changes direction;
- new evidence makes the original goal invalid.

The final receipt must distinguish complete, applied-but-acceptance-pending, and blocked.
