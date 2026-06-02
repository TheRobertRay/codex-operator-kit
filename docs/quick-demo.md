# Quick Demo

This demo shows the smallest useful path through Codex Operator Kit from a repo checkout: validate the public package, install one skill into a temporary target, then use a maintainer workflow prompt on a sanitized example.

## 1. Validate The Kit

```bash
bash scripts/validate.sh
```

Expected result:

```text
publication risk check passed
application field lengths ok
validation ok
```

## 2. Install One Skill Into A Temporary Target

```bash
demo_target="$(mktemp -d)/skills"
bash scripts/install-skills.sh --target "$demo_target" conversation-capture-receipts
```

Expected result:

```text
installed conversation-capture-receipts -> ...
```

The installer replaces same-named skill directories in the target. Using a temporary target keeps the demo separate from an existing Codex setup.

## 3. Run A Maintainer Prompt

From the repo checkout in Codex, use this prompt. It asks Codex to read the skill file directly, so the temp install above can stay isolated from your real setup.

```text
Read skills/conversation-capture-receipts/SKILL.md and examples/conversation-capture-receipt.md. Explain the reusable receipt pattern in plain language. Then draft a fresh no-write receipt for this rough input:

"I think the agent fixed the bug, but I do not know what changed, what was verified, or whether it touched anything private. I need a clear receipt before I merge."
```

A good answer should produce a no-write receipt that separates:

- what was caught
- what is still uncertain
- what would need verification before a merge
- what should stay private or out of public release notes

## 4. Try The Other Maintainer Workflows

Use the same pattern with:

- `skills/oss-maintainer-triage/SKILL.md` and `examples/issue-triage.md`
- `skills/milestone-review/SKILL.md` and `examples/pr-review-gate.md`
- `docs/workflows.md` for release readiness and publication-risk gates

The point is not to adopt a framework. The point is to make agent-assisted maintenance more reviewable, more honest about uncertainty, and safer to publish.
