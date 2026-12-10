#!/usr/bin/env bash
# Recreate .github/skills/<name> and .agents/skills/<name> as relative
# symlinks to skills/<name>. Edit skills/ (source of truth), then run this
# before commit.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"

link_tree() {
  local dest="$1"
  mkdir -p "$dest"
  find "$dest" -mindepth 1 -maxdepth 1 -type l -delete
  local skill_md name
  for skill_md in "$root"/skills/*/SKILL.md; do
    [[ -f "$skill_md" ]] || continue
    name="$(basename "$(dirname "$skill_md")")"
    ln -s "../../skills/$name" "$dest/$name"
  done
}

link_tree "$root/.github/skills"
link_tree "$root/.agents/skills"
