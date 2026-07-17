#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v codex >/dev/null 2>&1; then
  echo "codex CLI is required for the plugin smoke test" >&2
  exit 1
fi

plugin_codex_home="$(mktemp -d)"
cleanup() {
  rm -rf "$plugin_codex_home"
}
trap cleanup EXIT

CODEX_HOME="$plugin_codex_home" codex plugin marketplace add "$root" --json >"$plugin_codex_home/marketplace-add.json"
CODEX_HOME="$plugin_codex_home" codex plugin list --marketplace robert-ray-oss --available --json >"$plugin_codex_home/available.json"
CODEX_HOME="$plugin_codex_home" codex plugin add codex-operator-kit@robert-ray-oss --json >"$plugin_codex_home/plugin-add.json"
CODEX_HOME="$plugin_codex_home" codex plugin list --marketplace robert-ray-oss --json >"$plugin_codex_home/installed.json"

python3 - "$plugin_codex_home/available.json" "$plugin_codex_home/installed.json" <<'PY'
import json
import sys
from pathlib import Path

available = json.loads(Path(sys.argv[1]).read_text())
installed = json.loads(Path(sys.argv[2]).read_text())

def has_plugin(payload, installed_only):
    if isinstance(payload, list):
        rows = payload
    else:
        rows = payload.get("plugins", [])
        rows = rows + payload.get("installed", []) + payload.get("available", [])
    for row in rows:
        name = row.get("name") or row.get("plugin", {}).get("name")
        is_installed = row.get("installed", False) or row.get("status") == "installed"
        if name == "codex-operator-kit" and (not installed_only or is_installed):
            return True
    return False

if not has_plugin(available, installed_only=False):
    raise SystemExit("plugin is not available from the isolated marketplace")
if not has_plugin(installed, installed_only=True):
    raise SystemExit("plugin did not install in the isolated Codex home")
PY

echo "plugin smoke test passed"
