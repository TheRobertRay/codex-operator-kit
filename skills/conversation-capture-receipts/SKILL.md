---
name: conversation-capture-receipts
description: Use when Codex needs to process rough dictated notes, chat messages, inbox dumps, or stream-of-consciousness user input into a human-useful no-write receipt before deciding whether to create memory, tasks, issues, calendar items, or other durable records. Helps preserve meaning, emotional weight, decisions, and open loops while keeping write actions gated.
---

# Conversation Capture Receipts

## Goal

Turn messy human input into a receipt that proves understanding before taking action. The receipt should help the user feel accurately heard, not merely routed.

## Default Stance

Start in no-write mode unless the user clearly approved a specific durable write. Treat capture as understanding first, persistence second.

## Receipt Shape

Use this structure:

1. `What I caught` - two to four plain sentences naming the core point in the user's language.
2. `Meaning cards` - one to three short cards that preserve why the input matters.
3. `Possible next moves` - safe actions first, write-requiring actions clearly marked.
4. `Clarifying question` - only when the answer changes risk, destination, credentials, cost, or user-facing consequences.

## Meaning Cards

Create cards for signals such as:

- emotional weight or personal stakes
- a decision the user is circling
- context that should shape future work
- a task that is implied but not yet approved
- a risk, trust boundary, or possible false interpretation

Keep cards short. Do not convert every sentence into metadata.

## Write Boundaries

Before creating memory, tasks, issues, calendar events, outbound messages, or external writes:

1. Name the target surface.
2. State the exact proposed record or action.
3. Ask for approval unless the user already gave explicit permission for that surface.

If the input contains ambiguous dates, meetings, people, or commitments, do not create calendar or task records until the missing facts are grounded.

## Output Contract

Prefer concise receipts:

```markdown
## What I caught
...

## Meaning cards
- **Decision:** ...
- **Context:** ...

## Possible next moves
- Safe: ...
- Needs approval: ...
```

Do not expose internal routing labels, private project names, hidden classifier output, or long audit trails unless the user asks for implementation details.
