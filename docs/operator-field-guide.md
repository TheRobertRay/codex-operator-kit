# Operator Field Guide

Codex Operator Kit is a set of small workflows, not a new agent framework. Pick the narrowest asset that matches the failure mode.

| Situation | Start here | What it prevents |
| --- | --- | --- |
| Rough notes or dictated intake may be misunderstood | `conversation-capture-receipts` | Accidental tasks, writes, and flattened meaning |
| One main chat must coordinate several workstreams | `command-center-routing` | Context pollution, duplicate owners, and user relay work |
| A task needs autonomous iteration | `bounded-agent-loops` | Open-ended runs with no verifier or stop condition |
| An issue, PR, bounty, or application claim needs evidence | `oss-maintainer-triage` | Inflated claims and implementation before the failure is concrete |
| A substantial milestone needs a skeptical review | `milestone-review` | False completion and unexamined regressions |
| A live route or workflow is broken | `live-surface-verification` | Treating process health or config readback as product proof |
| Several agents need a shared view of current work | `shared-context-briefs` | Transcript copying, stale context, and provenance loss |
| Private operator knowledge should become public material | `docs/publication-risk.md` | Leaking paths, hostnames, credentials, or private project context |

## The Default Maintenance Loop

1. Turn rough input into a concrete outcome.
2. Select the lightest execution shape.
3. Give every delegated slice an exact packet.
4. Make the smallest scoped change.
5. Verify the layer that actually failed.
6. Challenge the completion claim when the risk justifies it.
7. Return a compact receipt.
8. Extract a reusable skill only after the workflow repeats.

## Execution Shapes

### Direct work

Use for ordinary self-contained tasks. Keep planning implicit and verify with one relevant signal.

### Bounded worker

Use for an independent read, implementation, test, or review slice. Supply a complete packet and keep the main conversation focused on decisions.

### Visible owner thread

Use when durable context, independent continuation, or separate monitoring materially improves the result.

### Bounded loop

Use only when a verifier can reject failure and a stop rule prevents endless work.

## A Good Packet

Copy `templates/worker-packet.md`. The essential properties are disjoint ownership, explicit non-goals, a proof budget, and stop conditions.

## A Good Proof

Copy `templates/verification-contract.md`. Name the failed layer and require the final check to exercise the real user or maintainer path.

## When To Turn A Pattern Into A Skill

Create a skill when:

- the same workflow has repeated;
- the trigger can be described clearly;
- the instructions reduce a known failure mode;
- the workflow is useful without private context;
- a user can validate the result.

Keep `AGENTS.md` short and repository-specific. Put reusable task workflows in skills so they load only when relevant.
