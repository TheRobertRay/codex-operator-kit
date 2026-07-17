#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required=(
  "README.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "LICENSE"
  ".codex-plugin/plugin.json"
  ".agents/plugins/marketplace.json"
  ".github/PULL_REQUEST_TEMPLATE.md"
  ".github/ISSUE_TEMPLATE/config.yml"
  ".github/ISSUE_TEMPLATE/workflow-improvement.yml"
  "docs/install-and-use.md"
  "docs/maintenance-model.md"
  "docs/operator-field-guide.md"
  "docs/quick-demo.md"
  "docs/publication-risk.md"
  "docs/shared-context-pattern.md"
  "docs/workflows.md"
  "docs/codex-for-oss-application.md"
  "examples/bounded-loop.md"
  "examples/command-center-routing.md"
  "examples/conversation-capture-receipt.md"
  "examples/issue-triage.md"
  "examples/live-surface-verification.md"
  "examples/pr-review-gate.md"
  "examples/release-readiness.md"
  "skills/bounded-agent-loops/SKILL.md"
  "skills/command-center-routing/SKILL.md"
  "skills/conversation-capture-receipts/SKILL.md"
  "skills/live-surface-verification/SKILL.md"
  "skills/oss-maintainer-triage/SKILL.md"
  "skills/milestone-review/SKILL.md"
  "skills/shared-context-briefs/SKILL.md"
  "templates/AGENTS.md"
  "templates/verification-contract.md"
  "templates/worker-packet.md"
  "scripts/install-skills.sh"
  "scripts/check-publication-risk.sh"
  "scripts/plugin-smoke.sh"
)

for path in "${required[@]}"; do
  if [[ ! -s "$root/$path" ]]; then
    echo "missing or empty: $path" >&2
    exit 1
  fi
done

if grep -RInE 'TODO|TBD|PLACEHOLDER|your repo here|lorem ipsum' "$root" \
  --exclude-dir=.git \
  --exclude='validate.sh'; then
  echo "placeholder text found" >&2
  exit 1
fi

for skill in "$root"/skills/*/SKILL.md; do
  grep -q '^---$' "$skill" || { echo "missing front matter: $skill" >&2; exit 1; }
  skill_name="$(basename "$(dirname "$skill")")"
  grep -q "^name: $skill_name$" "$skill" || { echo "skill name does not match directory: $skill" >&2; exit 1; }
  grep -q '^description:' "$skill" || { echo "missing description: $skill" >&2; exit 1; }
  grep -q '^##' "$skill" || { echo "missing sections: $skill" >&2; exit 1; }
done

for script in "$root"/scripts/*.sh; do
  bash -n "$script"
done

"$root/scripts/check-publication-risk.sh"

listed_skills="$("$root/scripts/install-skills.sh" --list)"
discovered_skills="$(find "$root/skills" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort)"
if [[ "$listed_skills" != "$discovered_skills" ]]; then
  echo "installer skill list does not match skills directory" >&2
  exit 1
fi

"$root/scripts/install-skills.sh" --dry-run >/dev/null

install_tmp="$(mktemp -d)"
trap 'rm -rf "$install_tmp"' EXIT
while IFS= read -r -d '' skill_dir; do
  skill_name="$(basename "$skill_dir")"
  if ! grep -q -- "- \`$skill_name\`" "$root/docs/install-and-use.md"; then
    echo "install guide is missing skill: $skill_name" >&2
    exit 1
  fi
  if ! grep -q -- "\`$skill_name\`" "$root/README.md"; then
    echo "README is missing skill: $skill_name" >&2
    exit 1
  fi

  "$root/scripts/install-skills.sh" --target "$install_tmp/skills" "$skill_name" >/dev/null
  if [[ ! -s "$install_tmp/skills/$skill_name/SKILL.md" ]]; then
    echo "installer smoke test failed for: $skill_name" >&2
    exit 1
  fi
done < <(find "$root/skills" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)

if "$root/scripts/install-skills.sh" --target "$install_tmp/skills" command-center-routing >/dev/null 2>&1; then
  echo "installer replaced an existing skill without --force" >&2
  exit 1
fi
"$root/scripts/install-skills.sh" --force --target "$install_tmp/skills" command-center-routing >/dev/null

if "$root/scripts/install-skills.sh" --target "$install_tmp/skills" ../bad >/dev/null 2>&1; then
  echo "installer accepted an invalid skill name" >&2
  exit 1
fi
if "$root/scripts/install-skills.sh" --target "$install_tmp/skills" unknown-skill >/dev/null 2>&1; then
  echo "installer accepted an unknown skill" >&2
  exit 1
fi

python3 - "$root" <<'PY'
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])

manifest = json.loads((root / ".codex-plugin/plugin.json").read_text())
if manifest.get("name") != "codex-operator-kit":
    raise SystemExit("unexpected plugin name")
if manifest.get("skills") != "./skills/":
    raise SystemExit("plugin skills path must be ./skills/")
if not manifest.get("description"):
    raise SystemExit("plugin description is required")

changelog = (root / "CHANGELOG.md").read_text()
version_match = re.search(r"^## ([0-9]+\.[0-9]+\.[0-9]+) -", changelog, flags=re.M)
if not version_match or manifest.get("version") != version_match.group(1):
    raise SystemExit("plugin version does not match latest changelog entry")

marketplace = json.loads((root / ".agents/plugins/marketplace.json").read_text())
if marketplace.get("name") != "robert-ray-oss":
    raise SystemExit("unexpected marketplace name")
plugins = marketplace.get("plugins", [])
entry = next((row for row in plugins if row.get("name") == "codex-operator-kit"), None)
if not entry:
    raise SystemExit("marketplace is missing codex-operator-kit")
if entry.get("source") != {"source": "local", "path": "./"}:
    raise SystemExit("marketplace must load the plugin from the repository root")
if entry.get("policy", {}).get("installation") != "AVAILABLE":
    raise SystemExit("marketplace installation policy must be AVAILABLE")
if entry.get("policy", {}).get("authentication") != "ON_INSTALL":
    raise SystemExit("marketplace authentication policy must be ON_INSTALL")
if not entry.get("category"):
    raise SystemExit("marketplace category is required")

application = (root / "docs/codex-for-oss-application.md").read_text()
headings = [
    "Why this repository qualifies, 500 characters max:",
    "How API credits would be used, 500 characters max:",
    "Anything else, 500 characters max:",
]
for heading in headings:
    pattern = re.escape(heading) + r"\n\n```text\n(.*?)\n```"
    match = re.search(pattern, application, flags=re.S)
    if not match:
        raise SystemExit(f"application field missing: {heading}")
    answer = match.group(1)
    if len(answer) > 500:
        raise SystemExit(f"application field exceeds 500 chars ({len(answer)}): {heading}")
print("application field lengths ok")
PY

echo "validation ok"
