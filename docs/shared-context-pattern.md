# Shared Context Without Transcript Copying

Multiple agents often fail for a simple reason: each surface knows a different version of reality. Copying every transcript into every prompt creates a different failure: bloat, stale context, privacy risk, and hidden instruction conflicts.

The safer pattern is a thin shared-reality layer.

## Design Goal

Let agents answer:

- What is happening now?
- What changed?
- What is blocked?
- What decision is waiting?
- How fresh is this context?
- What source should be checked before acting?

The layer should not attempt to recreate every conversation.

## Push Plus Pull

**Push meaningful transitions:**

- work started, completed, blocked, or superseded;
- a decision was accepted;
- a user action became necessary;
- a verified receipt changed current state.

**Pull bounded context:**

- begin with a compact ambient brief;
- retrieve deeper context only when the present request warrants it;
- prefer canonical sources over summaries for consequential decisions.

## Context Record

A useful record contains:

```text
id:
kind:
summary:
source:
authority:
confidence:
updated_at:
expires_at:
closure:
visibility:
```

- `source` makes provenance inspectable.
- `authority` separates direct user decisions from agent inference.
- `updated_at` and `expires_at` prevent stale context from silently persisting.
- `closure` explains when the record should be replaced or removed.
- `visibility` prevents private operational details from leaking into broad prompts.

## Priority Rules

1. The user's current input always wins.
2. Direct accepted decisions outrank agent summaries.
3. Current canonical state outranks old receipts.
4. Inference remains labeled as inference.
5. Expired or superseded state must not steer action.

## Exclusions

Do not use the shared layer to copy:

- raw transcripts;
- hidden model reasoning;
- credentials or tokens;
- private transport metadata;
- full tool logs;
- unrelated personal context;
- pending ideas presented as accepted instructions.

## Ownership

Give the shared-context layer one clear owner. Other agents may publish bounded events or query it, but schema, retention, freshness, and cleanup need a durable maintenance surface.

## Verification

Test both directions:

1. A meaningful work transition becomes retrievable by another agent with correct provenance and freshness.
2. An accepted durable decision colors a relevant new task without overriding the user's current request.
3. Expired or superseded state is excluded.
4. Raw transcript text and private metadata do not appear in the bounded brief.

The success condition is shared current reality, not maximum memory.
