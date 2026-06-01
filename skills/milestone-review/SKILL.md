---
name: milestone-review
description: Run milestone and adversarial completion reviews for substantial coding-agent work.
---

# Milestone Review

Use this skill for substantial implementation, production-sensitive repair, migration, refactor, public documentation, or long-running autonomous work.

## Milestone Loop

1. State the milestone and validation surface.
2. Make the scoped change.
3. Run the smallest meaningful test or live check.
4. Review the diff against the original goal.
5. Fix blockers before moving to the next milestone.

## Review Questions

- Does the change satisfy the stated goal, or only make progress toward it?
- What would make this look successful while still being broken?
- Did validation exercise the user-facing or maintainer-facing surface?
- Were unrelated files, state, secrets, or user changes touched?
- Are there hidden costs, credentials, approvals, or external side effects?

## Completion Review

Before final completion on long-running work, challenge:

- success criteria
- constraints
- verification evidence
- hidden assumptions
- likely regressions
- false-pass paths
- residual risk

Do not declare completion until blockers are fixed, explicitly accepted, or escalated.
