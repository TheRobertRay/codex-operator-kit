# Repository Agent Contract

## Intake

- Treat rough input as intent.
- Distill ambiguous requests into goal, constraints, output, and stop rules.
- Ask only when the answer changes risk, cost, credentials, placement, approvals, or external side effects.
- Otherwise proceed with stated assumptions and validate.

## Implementation

- Prefer existing project patterns.
- Keep edits scoped.
- Preserve unrelated user changes.
- Use structured APIs where available.
- Avoid new abstractions unless they remove real complexity.

## Validation

- Run the smallest meaningful check after each material change.
- For UI or live routes, verify the actual surface, not just service health.
- For docs or application packets, verify links, limits, and public visibility.

## Completion

- For substantial work, run a critic pass before claiming done.
- Document residual risk plainly.
- Do not hide blockers behind optimistic wording.
