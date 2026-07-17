---
name: command-center-routing
description: Route rough intake, mixed workstreams, delegated tasks, and status updates through one main agent conversation while keeping implementation noise, ownership, and user decisions under control.
---

# Command Center Routing

Use this workflow when one conversation is the user's main intake and decision surface, but the work may need scratch execution, bounded workers, or durable owner threads.

## Operating Model

- The main conversation owns intake, priorities, decisions, synthesis, and final receipts.
- A bounded worker owns one independent read, implementation, test, or review slice.
- A visible owner thread owns a durable workstream that benefits from its own context or independent continuation.
- The user should not need to understand or manage this topology unless they ask.

## Routing Gate

Keep work in the current conversation when it is self-contained, a quick decision, or a compact synthesis.

Use one bounded worker when:

- the slice is independent and large enough to repay handoff cost;
- the worker can receive exact scope and stop rules;
- its raw logs would distract from the main decision surface.

Use a visible owner thread when:

- the work is likely to span turns or resume later;
- independent progress needs to remain inspectable;
- durable project context materially improves future work;
- concurrent work must be monitored separately.

Do not create a worker or thread merely because a task is long. Coordination overhead must earn its cost.

## Ownership Rules

1. Give each write-capable lane disjoint file, service, or workflow ownership.
2. Keep one authoritative write-capable turn active per owner.
3. Before retrying an ambiguous handoff, inspect the target. The original may already have landed.
4. After a complete handoff, monitor read-only. Intervene only for new facts, a real blocker, changed risk, contradictory evidence, or clearly stale work.
5. Preserve the owner's verifier and stopping rule. Do not weaken proof just to close the main conversation faster.

## Worker Packet

Every delegated slice should contain:

- objective;
- exact scope;
- allowed changes;
- non-goals;
- required inputs;
- proof budget;
- stop conditions;
- receipt shape.

Use `templates/worker-packet.md` as a copyable packet.

## Receipt Contract

Bring the user a compact receipt containing:

- state: done, running, blocked, waiting, or parked;
- what changed;
- why it matters;
- verification evidence;
- residual uncertainty;
- the exact decision or action owed by the user, if any;
- a recommended default when a decision is needed.

Do not make the user open a worker thread or read implementation logs to understand the result.

## Stop Rules

Stop routing and ask when a missing choice changes architecture, taste, credentials, cost, external side effects, destructive scope, or the definition of success.
