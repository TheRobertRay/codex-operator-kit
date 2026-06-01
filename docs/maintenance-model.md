# Maintenance Model

Codex Operator Kit is built around a simple maintainer loop:

1. Convert rough input into a concrete task contract.
2. Gather live evidence before changing behavior.
3. Make the smallest scoped change that can satisfy the contract.
4. Validate the real user-facing or maintainer-facing surface.
5. Run a review that tries to disprove the completion claim.
6. Record what changed and what remains risky.

## Why This Exists

Coding agents can move quickly enough to create misleading progress. A command can pass while the product path is broken. A repo can look clean while a user-facing route still serves stale assets. A plan can sound complete while skipping credentials, approvals, or deployment reality.

This kit packages the rules that prevent those failures:

- source-trace before implementation
- bounded write scope
- milestone reviews for larger changes
- adversarial completion review for long-running work
- honest residual-risk reporting

## Fit

Use this kit when the work has real maintenance risk:

- OSS issue triage
- pull request review
- CI repair
- release preparation
- local or live service verification
- documentation that future agents will rely on

Skip the ceremony for quick answers, trivial edits, or read-only lookups.
