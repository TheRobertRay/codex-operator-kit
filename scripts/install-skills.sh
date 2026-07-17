#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${CODEX_SKILLS_DIR:-$HOME/.agents/skills}"
dry_run=0
list_only=0
force=0
skills=()

usage() {
  cat <<'USAGE'
Usage: bash scripts/install-skills.sh [--target DIR] [--dry-run] [--force] [--list] [skill...]

Installs Codex Operator Kit skills into a Codex skills directory.

Examples:
  bash scripts/install-skills.sh --list
  bash scripts/install-skills.sh --dry-run
  bash scripts/install-skills.sh conversation-capture-receipts
  bash scripts/install-skills.sh --target "$HOME/.agents/skills"
  bash scripts/install-skills.sh --force command-center-routing
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || { echo "--target requires a directory" >&2; exit 2; }
      target="$2"
      shift 2
      ;;
    --dry-run)
      dry_run=1
      shift
      ;;
    --force)
      force=1
      shift
      ;;
    --list)
      list_only=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      skills+=("$1")
      shift
      ;;
  esac
done

available=()
while IFS= read -r -d '' skill_dir; do
  available+=("$(basename "$skill_dir")")
done < <(find "$root/skills" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)

if [[ "$list_only" -eq 1 ]]; then
  printf '%s\n' "${available[@]}"
  exit 0
fi

if [[ "${#skills[@]}" -eq 0 ]]; then
  skills=("${available[@]}")
fi

for skill in "${skills[@]}"; do
  if [[ ! "$skill" =~ ^[a-z0-9-]+$ ]]; then
    echo "invalid skill name: $skill" >&2
    echo "skill names must use lowercase letters, numbers, and hyphens" >&2
    exit 1
  fi
  if [[ ! -d "$root/skills/$skill" ]]; then
    echo "unknown skill: $skill" >&2
    echo "available skills:" >&2
    printf '  %s\n' "${available[@]}" >&2
    exit 1
  fi
done

if [[ "$dry_run" -eq 0 ]]; then
  collisions=()
  for skill in "${skills[@]}"; do
    if [[ -e "$target/$skill" ]]; then
      collisions+=("$target/$skill")
    fi
  done

  if [[ "${#collisions[@]}" -gt 0 && "$force" -eq 0 ]]; then
    echo "existing skill directories found; rerun with --force to replace them:" >&2
    printf '  %s\n' "${collisions[@]}" >&2
    exit 1
  fi

  mkdir -p "$target"
fi

for skill in "${skills[@]}"; do
  src="$root/skills/$skill"
  dst="$target/$skill"
  if [[ "$dry_run" -eq 1 ]]; then
    if [[ -e "$dst" && "$force" -eq 0 ]]; then
      echo "would stop: existing $dst (use --force to replace)"
    elif [[ -e "$dst" ]]; then
      echo "would replace $skill -> $dst"
    else
      echo "would install $skill -> $dst"
    fi
  else
    if [[ -e "$dst" ]]; then
      echo "replacing existing $dst"
    fi
    rm -rf "$dst"
    cp -R "$src" "$dst"
    echo "installed $skill -> $dst"
  fi
done
