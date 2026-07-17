# Install And Use

Codex Operator Kit can be installed as one plugin or copied as individual skills.

## Recommended: Plugin Install

Add the repository marketplace:

```bash
codex plugin marketplace add TheRobertRay/codex-operator-kit --ref main
```

Install the plugin:

```bash
codex plugin add codex-operator-kit@robert-ray-oss
```

Verify:

```bash
codex plugin list --marketplace robert-ray-oss
```

The plugin bundles every skill in the repository. Restart the Codex app if the new plugin does not appear immediately.

### Update

Refresh the marketplace snapshot:

```bash
codex plugin marketplace upgrade robert-ray-oss
```

Remove and add the plugin again when a local Codex version requires reinstalling to pick up a changed plugin manifest:

```bash
codex plugin remove codex-operator-kit@robert-ray-oss
codex plugin add codex-operator-kit@robert-ray-oss
```

### Remove

```bash
codex plugin remove codex-operator-kit@robert-ray-oss
codex plugin marketplace remove robert-ray-oss
```

## Standalone Skills

List the included skills:

```bash
bash scripts/install-skills.sh --list
```

Current skills:

- `bounded-agent-loops`
- `command-center-routing`
- `conversation-capture-receipts`
- `live-surface-verification`
- `milestone-review`
- `oss-maintainer-triage`
- `shared-context-briefs`

### Dry Run

```bash
bash scripts/install-skills.sh --dry-run
```

The default standalone target is:

```text
$HOME/.agents/skills
```

Set a different target:

```bash
bash scripts/install-skills.sh --target "$HOME/.agents/skills"
```

### Install One Skill

```bash
bash scripts/install-skills.sh command-center-routing
```

### Install All Skills

```bash
bash scripts/install-skills.sh
```

The installer stops if a same-named skill already exists. Review the existing copy, then explicitly replace it when intended:

```bash
bash scripts/install-skills.sh --force command-center-routing
```

## Temporary Evaluation

Install into a temporary directory without touching an existing Codex setup:

```bash
demo_target="$(mktemp -d)/skills"
bash scripts/install-skills.sh --target "$demo_target" command-center-routing
```

Read the installed `SKILL.md` directly in a prompt or point a temporary Codex configuration at that directory.

## Use Without Installing

Codex can read a repository skill directly:

```text
Read skills/live-surface-verification/SKILL.md and
templates/verification-contract.md. Turn this bug report into a verification
contract, then identify the cheapest proof that exercises the failing layer.
```

The templates and examples are normal Markdown and can also be copied into issue templates, review prompts, or repository instructions.

## Validate The Package

Run the repository checks:

```bash
bash scripts/validate.sh
```

Run an isolated real plugin install when the Codex CLI is available:

```bash
bash scripts/plugin-smoke.sh
```

The smoke test creates a temporary Codex home, adds the local marketplace there, installs the plugin, verifies it, and removes the temporary state.
