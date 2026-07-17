# Maintenance Model

Codex Operator Kit is built around a simple maintainer loop:

1. Convert rough input into a concrete task contract.
2. Select the lightest execution shape and assign one owner per write lane.
3. Gather live evidence before changing behavior.
4. Make the smallest scoped change that can satisfy the contract.
5. Validate the real user-facing or maintainer-facing surface.
6. Run a review that tries to disprove the completion claim when the risk earns it.
7. Record what changed and what remains risky.
8. Promote a repeated public-safe pattern into a skill only after it proves useful.

## Why This Exists

Coding agents can move quickly enough to create misleading progress. A command can pass while the product path is broken. A repo can look clean while a user-facing route still serves stale assets. A plan can sound complete while skipping credentials, approvals, or deployment reality.

This kit packages the rules that prevent those failures:

- source-trace before implementation
- bounded write scope
- disjoint worker ownership
- verifier-driven loops with stop conditions
- provenance, freshness, and expiry for shared context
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
