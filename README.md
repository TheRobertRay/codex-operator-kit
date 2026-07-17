# Codex Operator Kit

[![validate](https://github.com/TheRobertRay/codex-operator-kit/actions/workflows/validate.yml/badge.svg)](https://github.com/TheRobertRay/codex-operator-kit/actions/workflows/validate.yml)
[![release](https://img.shields.io/github/v/release/TheRobertRay/codex-operator-kit?label=release)](https://github.com/TheRobertRay/codex-operator-kit/releases/latest)
[![license](https://img.shields.io/github/license/TheRobertRay/codex-operator-kit)](LICENSE)

Small, reusable workflows for running coding agents on real repositories without losing ownership, evidence, or source-of-truth discipline.

The kit packages the operator patterns that tend to matter after the first impressive demo: turning rough input into the right task, coordinating workers without duplicate writes, bounding autonomous loops, proving the real user-facing path, and extracting public lessons without leaking private context.

It is intentionally a toolkit, not an agent framework.

## What You Can Use Today

| Maintainer problem | Use this | Outcome |
| --- | --- | --- |
| Rough input may become the wrong task or write | `conversation-capture-receipts` | A human-readable understanding receipt before persistence |
| One main conversation coordinates several lanes | `command-center-routing` | Clear ownership, bounded workers, and compact user decisions |
| Autonomous work needs a real finish line | `bounded-agent-loops` | Goal, verifier, state, stop conditions, and approval boundary |
| An issue, PR, bounty, or application claim needs evidence | `oss-maintainer-triage` | Conservative claims and the smallest grounded next action |
| Substantial work may look complete while still failing | `milestone-review` | A review against false-pass paths and residual risk |
| A live route or workflow is broken | `live-surface-verification` | Proof through the exact layer and user path that failed |
| Several agents need the same current reality | `shared-context-briefs` | Provenance, freshness, expiry, and current-input priority |
| Private workflow knowledge needs to become public | publication-risk gate | Sanitized examples without private paths, hosts, or credentials |

The [Operator Field Guide](docs/operator-field-guide.md) helps choose the smallest workflow. The [shared-context pattern](docs/shared-context-pattern.md) covers safe context exchange between several agents without copying raw transcripts.

## Install As A Codex Plugin

The plugin bundles all skills and is the recommended install path for current Codex versions.

```bash
codex plugin marketplace add TheRobertRay/codex-operator-kit --ref main
codex plugin add codex-operator-kit@robert-ray-oss
```

Verify the install:

```bash
codex plugin list --marketplace robert-ray-oss
```

See [Install And Use](docs/install-and-use.md) for the standalone-skill path, safe temporary installs, updates, and removal.

## Try It Without Changing Your Setup

Clone the repo and run:

```bash
bash scripts/validate.sh
demo_target="$(mktemp -d)/skills"
bash scripts/install-skills.sh --target "$demo_target" command-center-routing
```

Then ask Codex:

```text
Read skills/command-center-routing/SKILL.md and examples/command-center-routing.md.
Turn this mixed maintainer request into the lightest safe execution shape, one
bounded worker packet if useful, and a compact final receipt:

"The release job is failing, onboarding copy still feels wrong, and I need a
summary for tomorrow. Handle what you can and only bring me real decisions."
```

The full [Quick Demo](docs/quick-demo.md) stays inside a temporary target.

## Copyable Assets

### Skills

- `conversation-capture-receipts`
- `command-center-routing`
- `bounded-agent-loops`
- `oss-maintainer-triage`
- `milestone-review`
- `live-surface-verification`
- `shared-context-briefs`

### Templates

- [Bounded Worker Packet](templates/worker-packet.md)
- [Verification Contract](templates/verification-contract.md)
- [Repository Agent Contract](templates/AGENTS.md)

### Worked Examples

- [Conversation capture receipt](examples/conversation-capture-receipt.md)
- [Command Center routing](examples/command-center-routing.md)
- [Bounded documentation loop](examples/bounded-loop.md)
- [Issue triage](examples/issue-triage.md)
- [PR review gate](examples/pr-review-gate.md)
- [Live-surface verification](examples/live-surface-verification.md)
- [Release readiness](examples/release-readiness.md)

## Maintenance Model

The core loop is simple:

1. Convert rough input into a concrete outcome.
2. Select the lightest execution shape.
3. Give delegated work exact scope and stop rules.
4. Make the smallest change that can satisfy the outcome.
5. Verify the layer that actually failed.
6. Challenge completion when the risk justifies it.
7. Return a compact receipt.
8. Promote repeated, public-safe patterns into skills.

Read [Maintenance Model](docs/maintenance-model.md) for the full rationale.

## Validation

Repository validation checks required assets, skill metadata, documentation coverage, standalone installation, plugin and marketplace structure, application field limits, and common publication risks:

```bash
bash scripts/validate.sh
```

When the Codex CLI is installed, exercise an isolated marketplace and plugin install:

```bash
bash scripts/plugin-smoke.sh
```

The smoke test uses a temporary Codex home and does not alter the user's configured marketplaces or installed plugins.

## Repository Map

- `.codex-plugin/plugin.json` - plugin manifest
- `.agents/plugins/marketplace.json` - repo marketplace
- `skills/` - reusable Codex workflows
- `templates/` - copyable contracts
- `examples/` - sanitized worked examples
- `docs/operator-field-guide.md` - workflow selector
- `docs/shared-context-pattern.md` - provenance, freshness, and expiry architecture
- `docs/publication-risk.md` - public/private extraction gate
- `docs/codex-for-oss-application.md` - conservative application packet
- `scripts/validate.sh` - repository checks
- `scripts/plugin-smoke.sh` - isolated plugin installation check
- `scripts/install-skills.sh` - standalone skill installer
- `scripts/check-publication-risk.sh` - private-context scanner

## Project Status

Codex Operator Kit is an early public OSS project maintained through visible issues, pull requests, releases, CI, and public validation. Public adoption is still early, so the project makes no claim of broad usage.

New contributions should stay small, copyable, grounded in a repeated maintenance failure, and accompanied by a way to validate the improvement.

## License

MIT. See [LICENSE](LICENSE).
