# Bounded Worker Packet

## Objective

State one concrete outcome.

## Exact Scope

- Files, services, issues, or documents the worker owns.
- Whether the slice is read-only or write-capable.

## Allowed Changes

- List the exact mutation surface.

## Non-Goals

- Name adjacent work that must not be touched.

## Required Inputs

- Sources to read before acting.

## Proof Budget

- One authoritative signal by default.
- Add stronger proof only for a named risk.

## Stop Conditions

Stop on:

- ambiguity that changes the outcome;
- overlapping write ownership;
- unexpected credentials, cost, or external side effects;
- broadened scope;
- repeated failure without a new signal;
- destructive or hard-to-reverse action not already approved.

## Receipt

Return:

- outcome;
- files or surfaces changed;
- validation result;
- blocker or residual risk;
- exact next action, if any.
