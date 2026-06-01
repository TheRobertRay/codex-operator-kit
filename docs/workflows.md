# Workflows

These workflows are intentionally short. They are meant to be copied into issue templates, PR review prompts, release checklists, or local Codex skills.

## Issue Triage Gate

Use when a maintainer needs to decide whether an issue is actionable.

1. Confirm the reported version, environment, and reproduction path.
2. Search for duplicates and related regressions.
3. Identify whether the issue is a bug, support request, enhancement, or unclear report.
4. State the smallest next action: reproduce, ask for missing evidence, link duplicate, accept, or close.
5. Do not assign implementation work until the failure mode is concrete.

## Conversation Capture Receipt

Use when a chat agent receives rough dictated input, a messy inbox dump, or a long context note.

1. Start in no-write mode unless the user already approved a write path.
2. Produce `What I caught` before routing details so the user can tell whether the agent understood the point.
3. Add one to three `Meaning cards` that preserve emotional weight, decisions, open loops, or context value.
4. Separate safe next actions from write-requiring actions such as memory, task, calendar, issue, or outbound-message changes.
5. Ask one narrow clarification only when the next action changes risk, destination, credentials, cost, or user-facing consequences.

## Pull Request Review Gate

Use before approving or merging a PR.

1. Read the stated problem and changed files.
2. Compare the diff against the issue or acceptance criteria.
3. Check for tests that would fail before the change and pass after it.
4. Look for hidden behavior changes, new public API contracts, and migration cost.
5. Leave review comments only where they change correctness, safety, maintainability, or user experience.

## Release Readiness Gate

Use before tagging a release or publishing a package.

1. Confirm the changelog matches merged changes.
2. Run the documented validation path.
3. Check install, upgrade, and rollback notes.
4. Confirm no private paths, credentials, or internal hostnames were introduced.
5. Record known residual risks in the release notes.

## Publication Risk Gate

Use before moving a workflow, skill, prompt, or example from private work into a public repo.

1. Identify the source context and name the public audience for the extracted workflow.
2. Remove private project names, account details, local paths, hostnames, tokens, and customer or collaborator context.
3. Replace private specifics with generic examples that still preserve the maintainer decision.
4. Run `bash scripts/check-publication-risk.sh` and inspect every finding before release.
5. Record what was intentionally generalized so future maintainers know what changed.

## Completion Critic

Use before declaring a long-running agent task complete.

1. Restate the original goal and stop condition.
2. List the actual validation evidence.
3. Name what could still be broken even if the checks passed.
4. Fix blockers or record residual risk.
5. Only then mark the task done.
