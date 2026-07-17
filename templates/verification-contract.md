# Verification Contract

## Failing Surface

- User or maintainer:
- Exact path:
- Expected:
- Observed:
- Reproduction:

## Owning Layer

- Configuration, process, route, product behavior, or user acceptance:
- Evidence that this layer owns the failure:

## Proposed Change

- Smallest durable repair:
- Explicit non-goals:

## Primary Verifier

- Command or action:
- Passing result:
- Why it exercises the failed layer:

## Near-Miss Check

- Adjacent failure this check catches:
- Command or action:

## Stop Boundary

- Credentials, destructive changes, external sends, production writes, or unclear rollback that require escalation:

## Completion States

- **Complete:** primary verifier and near-miss check pass.
- **Acceptance pending:** repair applied, but the real user path still needs an authorized action.
- **Blocked:** the boundary prevents safe continuation.
