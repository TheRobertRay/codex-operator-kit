# Example: Command Center Routing

## Intake

```text
The release job is failing, the onboarding copy still feels wrong, and I also need a summary for tomorrow. Handle what you can and only bring me real decisions.
```

## Route

- Main conversation: preserve priorities, synthesize results, and own user decisions.
- Bounded worker A: read-only CI failure diagnosis.
- Bounded worker B: copy review against the approved onboarding goal.
- Direct work: draft the summary after the other evidence returns.

The workers have disjoint ownership. Neither can deploy, merge, or send the summary.

## Receipt

```text
Release: diagnosed. The packaging step is reading the old output directory; no deploy was attempted.

Onboarding: the first screen asks for three choices before explaining value. Recommended change: show the outcome first and defer configuration.

Tomorrow's summary: drafted from verified results and ready for review.

Decision needed: approve the output-directory fix and the onboarding order change? Recommendation: yes to both.
```

## Why This Works

The user sees one compact decision surface. Exploration logs stay out of the main conversation, write ownership is clear, and no worker invents external authority.
