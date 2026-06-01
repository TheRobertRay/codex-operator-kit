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
  "docs/maintenance-model.md"
  "docs/publication-risk.md"
  "docs/workflows.md"
  "docs/codex-for-oss-application.md"
  "examples/conversation-capture-receipt.md"
  "examples/issue-triage.md"
  "examples/pr-review-gate.md"
  "examples/release-readiness.md"
  "skills/conversation-capture-receipts/SKILL.md"
  "skills/oss-maintainer-triage/SKILL.md"
  "skills/milestone-review/SKILL.md"
  "templates/AGENTS.md"
  "scripts/check-publication-risk.sh"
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
  grep -q '^description:' "$skill" || { echo "missing description: $skill" >&2; exit 1; }
  grep -q '^##' "$skill" || { echo "missing sections: $skill" >&2; exit 1; }
done

"$root/scripts/check-publication-risk.sh"

python3 - "$root/docs/codex-for-oss-application.md" <<'PY'
import re
import sys
from pathlib import Path

text = Path(sys.argv[1]).read_text()
blocks = re.findall(r"```text\n(.*?)\n```", text, flags=re.S)
limited = blocks[3:6]
for index, block in enumerate(limited, start=1):
    if len(block) > 500:
        raise SystemExit(f"application answer {index} exceeds 500 chars: {len(block)}")
print("application field lengths ok")
PY

echo "validation ok"
