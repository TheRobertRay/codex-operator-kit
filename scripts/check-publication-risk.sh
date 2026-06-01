#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
status=0

scan() {
  local label="$1"
  local pattern="$2"

  if grep -RInE "$pattern" "$root" \
    --exclude-dir=.git \
    --exclude='check-publication-risk.sh'; then
    echo "publication risk found: $label" >&2
    status=1
  fi
}

scan "absolute local paths" '(/Users/|/home/|/var/root/|/private/tmp/)'
scan "credential-like tokens" '(sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9_]{20,}|github_pat_[A-Za-z0-9_]{20,}|xox[baprs]-[A-Za-z0-9-]{20,}|AKIA[0-9A-Z]{16})'
scan "private network or tunnel hostnames" '(tail[0-9a-z.-]*\.ts\.net|tailscale|ngrok-free\.app|trycloudflare\.com|localhost([/:[:space:]]|$)|127\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}|10\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}|192\.168\.[0-9]{1,3}\.[0-9]{1,3}|172\.(1[6-9]|2[0-9]|3[0-1])\.[0-9]{1,3}\.[0-9]{1,3}|[A-Za-z0-9.-]+\.local([/:[:space:]]|$))'
scan "environment file references" '(^|[^A-Za-z0-9_])\.env([^A-Za-z0-9_]|$)'

if [[ -n "${FORBIDDEN_TERMS:-}" ]]; then
  IFS=',' read -r -a terms <<< "$FORBIDDEN_TERMS"
  for term in "${terms[@]}"; do
    term="${term#"${term%%[![:space:]]*}"}"
    term="${term%"${term##*[![:space:]]}"}"
    [[ -z "$term" ]] && continue
    if grep -RInF "$term" "$root" \
      --exclude-dir=.git \
      --exclude='check-publication-risk.sh'; then
      echo "publication risk found: forbidden term '$term'" >&2
      status=1
    fi
  done
fi

if [[ "$status" -ne 0 ]]; then
  echo "publication risk check failed" >&2
  exit "$status"
fi

echo "publication risk check passed"
