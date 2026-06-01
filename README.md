# Codex Operator Kit

Reusable prompt contracts, review gates, and maintenance workflows for running coding agents on real repositories without losing source-of-truth discipline.

This repository is intentionally small. It packages field-tested operator patterns into files that other maintainers can copy into their own repos:

- `AGENTS.md` prompt intake contract for ambiguous or dictated tasks
- conversation capture receipts for rough chat, voice notes, and inbox dumps
- maintainer triage skill for evidence-first issue and PR review
- milestone review skill for substantial implementation work
- application packet template for programs that evaluate OSS maintainer signal
- validation and publication-risk scripts that check for broken placeholders, missing sections, and private-context leaks
- public examples for issue triage, PR review, and release-readiness gates

## Current Status

Codex Operator Kit was published on 2026-06-01 as a public OSS workspace for Codex operator workflows. The first release is intentionally compact: copyable contracts, skills, examples, and validation checks that can be reused by maintainers.

## Who This Is For

This kit is for maintainers who use coding agents to:

- triage issues and pull requests without skipping evidence
- delegate bounded subtasks to subagents
- run adversarial completion checks before claiming work is done
- keep user-facing summaries separate from machine artifacts
- avoid false-pass paths during deployment, cleanup, and trust-sensitive changes

## Quick Start

Copy the contract into a repository:

```bash
cp templates/AGENTS.md AGENTS.md
```

Copy one or more skills into your local Codex skills directory:

```bash
bash scripts/install-skills.sh --dry-run
bash scripts/install-skills.sh
```

Validate this repository:

```bash
bash scripts/validate.sh
```

Run the publication-risk scanner directly:

```bash
bash scripts/check-publication-risk.sh
```

## Repository Map

- `templates/AGENTS.md` - compact global intake and completion-review contract
- `skills/conversation-capture-receipts/SKILL.md` - no-write receipt workflow for messy human input
- `skills/oss-maintainer-triage/SKILL.md` - issue, PR, and bounty-style evidence triage
- `skills/milestone-review/SKILL.md` - milestone and adversarial completion review workflow
- `docs/maintenance-model.md` - the operating model behind the kit
- `docs/install-and-use.md` - installer and adoption guide
- `docs/workflows.md` - copyable maintainer workflows
- `docs/publication-risk.md` - how to screen workflow packs before publishing
- `examples/` - sanitized example packets and receipts
- `docs/codex-for-oss-application.md` - application packet and field-ready answers
- `scripts/validate.sh` - local validation checks
- `scripts/install-skills.sh` - install all or selected skills into a Codex skills directory
- `scripts/check-publication-risk.sh` - conservative private-context leak scanner

## Maintenance Posture

The project is maintained as a practical operator kit rather than a framework. New additions should be small, copyable, and tied to a maintenance workflow that has been used in real work.

## License

MIT. See `LICENSE`.
