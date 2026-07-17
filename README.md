# Codex Operator Kit

[![validate](https://github.com/TheRobertRay/codex-operator-kit/actions/workflows/validate.yml/badge.svg)](https://github.com/TheRobertRay/codex-operator-kit/actions/workflows/validate.yml)
[![release](https://img.shields.io/github/v/release/TheRobertRay/codex-operator-kit?label=release)](https://github.com/TheRobertRay/codex-operator-kit/releases/latest)
[![license](https://img.shields.io/github/license/TheRobertRay/codex-operator-kit)](LICENSE)

## Make Codex reliable after the demo

Codex Operator Kit is an installable plugin for maintainers who want coding
agents to move quickly without losing the task, colliding on writes, or calling
work complete before the real user path passes.

It turns hard-won operator patterns into small workflows you can use today:
understand the request, route the work, bound autonomy, verify the result, and
return a receipt a human can trust.

## What changes for you

| Without the kit | With the kit |
| --- | --- |
| A rough request quietly becomes the wrong task | Intent is reflected back before consequential work begins |
| Several agents edit the same surface or wait on the user to relay context | Every write lane has one owner, explicit non-goals, and a clean handoff |
| A command passes, so the work is declared finished | The check exercises the layer and user path that actually failed |
| Autonomous work keeps expanding | Every loop has a verifier, stop rule, and approval boundary |
| Private operating context leaks into public examples | Reusable lessons are sanitized before publication |

The result is not more agent ceremony. It is less babysitting, fewer false
finishes, and a clearer next honest action.

## Start in 60 seconds

Install the complete plugin:

```bash
codex plugin marketplace add TheRobertRay/codex-operator-kit --ref main
codex plugin add codex-operator-kit@robert-ray-oss
```

Then give Codex a mixed maintainer request:

```text
Use Codex Operator Kit to turn this into the lightest safe execution shape.
Delegate only independent work, name the real verifier, and bring me back one
compact receipt:

"The release job is failing, onboarding copy still feels wrong, and I need a
summary for tomorrow. Handle what you can and only bring me real decisions."
```

A good result separates the work, assigns one owner per write lane, avoids
inventing authority, and identifies the proof needed before anything is called
done. The [Quick Demo](docs/quick-demo.md) runs the same idea without changing
your existing Codex setup.

## Choose the failure you are seeing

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

## One kit, one maintenance loop

The seven workflows belong together because they cover one continuous job:

```text
understand → route → bound → verify → review → share
```

Install the whole plugin for the complete loop, or copy one skill when a
repository only needs a single guardrail. This is intentionally a toolkit—not a
new agent framework, background service, or replacement for maintainer judgment.

## Install and verify

Verify the plugin installation:

```bash
codex plugin list --marketplace robert-ray-oss
```

See [Install And Use](docs/install-and-use.md) for the standalone-skill path, safe temporary installs, updates, and removal.

## Try one skill without changing your setup

Clone the repo and run:

```bash
bash scripts/validate.sh
demo_target="$(mktemp -d)/skills"
bash scripts/install-skills.sh --target "$demo_target" command-center-routing
```

The installer writes only to the temporary target. The full
[Quick Demo](docs/quick-demo.md) includes routing and live-verification prompts.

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

## How it works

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

Repository validation checks required assets, skill metadata, documentation
coverage, standalone installation, plugin and marketplace structure, and common
publication risks:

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
- `scripts/validate.sh` - repository checks
- `scripts/plugin-smoke.sh` - isolated plugin installation check
- `scripts/install-skills.sh` - standalone skill installer
- `scripts/check-publication-risk.sh` - private-context scanner

## Project Status

Codex Operator Kit is an early public OSS project maintained through visible issues, pull requests, releases, CI, and public validation. Public adoption is still early, so the project makes no claim of broad usage.

New contributions should stay small, copyable, grounded in a repeated maintenance failure, and accompanied by a way to validate the improvement.

## License

MIT. See [LICENSE](LICENSE).
