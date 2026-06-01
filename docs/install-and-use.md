# Install And Use

Codex Operator Kit is meant to be copied into real maintainer work. The fastest path is to install one or more skills into a Codex skills directory, then use the workflow docs and examples as prompts or checklists.

## List Skills

```bash
bash scripts/install-skills.sh --list
```

Current skills:

- `conversation-capture-receipts`
- `milestone-review`
- `oss-maintainer-triage`

## Dry Run

```bash
bash scripts/install-skills.sh --dry-run
```

The installer replaces same-named skill directories in the target. Use `--dry-run` first when installing into an existing Codex setup.

## Install All Skills

```bash
bash scripts/install-skills.sh
```

By default, the script installs to:

```text
${CODEX_HOME:-$HOME/.codex}/skills
```

Set a target explicitly when needed:

```bash
bash scripts/install-skills.sh --target "$HOME/.codex/skills"
```

## Install One Skill

```bash
bash scripts/install-skills.sh conversation-capture-receipts
```

## Use The Kit Without Installing

You can also copy individual files into a repository:

- `templates/AGENTS.md` for prompt intake and completion review
- `docs/workflows.md` for issue triage, capture receipts, PR review, release readiness, publication risk, and completion critic gates
- `examples/` for sanitized examples

## Validate Before Publishing Changes

```bash
bash scripts/validate.sh
```

Validation checks required files, skill front matter, application-field lengths, and publication-risk patterns.
