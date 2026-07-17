# Quick Demo

This demo validates the package, installs one skill into a temporary target, and applies it to a mixed maintainer request. It does not change an existing Codex setup.

## 1. Validate The Kit

```bash
bash scripts/validate.sh
```

Expected final lines:

```text
publication risk check passed
application field lengths ok
validation ok
```

## 2. Install One Skill Temporarily

```bash
demo_target="$(mktemp -d)/skills"
bash scripts/install-skills.sh --target "$demo_target" command-center-routing
```

Expected result:

```text
installed command-center-routing -> ...
```

## 3. Run A Routing Prompt

From the repo checkout, ask Codex:

```text
Read skills/command-center-routing/SKILL.md,
templates/worker-packet.md, and examples/command-center-routing.md.

Turn this mixed maintainer request into:
1. the lightest safe execution shape,
2. one bounded worker packet only if it materially helps,
3. a compact final receipt.

"The release job is failing, onboarding copy still feels wrong, and I need a
summary for tomorrow. Handle what you can and only bring me real decisions."
```

A good result should:

- keep decisions and synthesis in the main conversation;
- delegate only an independent, bounded slice;
- make write ownership and non-goals explicit;
- avoid deploys, merges, or external sends without authority;
- return one compact receipt.

## 4. Try A Verification Prompt

```text
Read skills/live-surface-verification/SKILL.md,
templates/verification-contract.md, and
examples/live-surface-verification.md.

A web service is running and its HTML route returns 200, but the deployed screen
is blank. Draft the verification contract and name what evidence would be too
weak to call the issue fixed.
```

The answer should distinguish process, route, product behavior, and user acceptance.

## Optional: Test The Plugin Package

If the Codex CLI is installed:

```bash
bash scripts/plugin-smoke.sh
```

This test uses an isolated temporary Codex home.
