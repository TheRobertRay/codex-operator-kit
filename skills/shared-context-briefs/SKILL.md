---
name: shared-context-briefs
description: Design or review bounded cross-agent context using provenance, authority, freshness, expiry, and current-input priority instead of copying raw conversations into every agent prompt.
---

# Shared Context Briefs

Use this workflow when several agents, chats, or execution surfaces need a consistent view of current work without sharing full transcripts.

## Goal

Share enough current reality for another agent to act intelligently:

- active work;
- recent verified changes;
- accepted decisions;
- blockers;
- pending user actions;
- provenance and freshness.

Do not attempt to recreate every conversation.

## Push And Pull

Push only meaningful transitions such as started, completed, blocked, superseded, accepted, or waiting.

Pull in two stages:

1. a compact ambient brief;
2. deeper targeted retrieval only when the present task warrants it.

## Record Contract

Every item should identify:

- summary;
- source;
- authority;
- confidence;
- updated time;
- expiry or closure condition;
- visibility boundary.

Label inference as inference. Do not present an agent summary as a direct user decision.

## Priority Rules

1. Current user input wins.
2. Direct accepted decisions outrank derived summaries.
3. Canonical current state outranks old receipts.
4. Expired or superseded context does not steer action.
5. Consequential decisions should resolve back to the canonical source.

## Exclusions

Do not include raw transcripts, hidden reasoning, credentials, full tool logs, private transport metadata, or unrelated personal context.

## Verification

Test that:

- another agent can retrieve a meaningful transition with correct provenance;
- accepted durable context colors a relevant task without overriding current input;
- expired state disappears;
- raw or private material is absent from the brief.

Use `docs/shared-context-pattern.md` for the architecture and record shape.
