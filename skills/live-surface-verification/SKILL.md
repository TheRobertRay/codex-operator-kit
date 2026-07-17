---
name: live-surface-verification
description: Diagnose and verify user-visible software failures by tracing the exact failing path, identifying its owning layer, applying the smallest durable repair, and proving the original surface works.
---

# Live Surface Verification

Use this workflow when a service, application route, integration, automation, or user-facing workflow is broken, stale, or untrusted.

## Verification Ladder

Treat these as different evidence layers:

1. **Configuration:** the intended setting or code exists.
2. **Process:** the expected service or worker is running.
3. **Route:** the API, file, bundle, or network path responds.
4. **Product behavior:** the visible workflow produces the right result.
5. **User acceptance:** the original user-observed failure no longer reproduces.

A lower layer cannot prove a higher one. A running process does not prove the route, and a healthy route does not prove the user workflow.

## Failure Contract

Record:

- who sees the failure;
- where they see it;
- expected behavior;
- observed behavior;
- exact reproduction path;
- safest stopping condition.

## Triage Flow

1. Start read-only: current version, status, logs, routes, assets, and relevant configuration.
2. Identify the exact owner of the failure: component, route, worker, service, or log emitter.
3. Avoid broad restarts or rewrites until ownership is known.
4. Repair the smallest durable layer that owns the failure.
5. Exercise the original failing path.
6. Run one adjacent check that would catch a near-miss.

## False-Pass Review

Before calling the repair complete, ask:

- Could stale assets still be served even though the build passed?
- Could one worker be healthy while a different worker emits the error?
- Could the API be correct while the visible copy or interaction is wrong?
- Could a config readback be correct before the process reloads it?
- Could the smoke test bypass authentication, caching, or the real client path?

## Verification Contract

Use `templates/verification-contract.md` to define the proof path before mutation.

## Completion Receipt

Report:

- root cause and owning layer;
- exact change;
- original path exercised;
- adjacent check;
- residual risk;
- rollback or recovery note when relevant.

Do not call the task fixed when the repair is only applied and acceptance is still pending.
