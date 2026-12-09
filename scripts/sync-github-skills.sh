#!/usr/bin/env bash
# Recreate .github/skills/<name> as relative symlinks to skills/<name>.
# Edit skills/ (source of truth), then run this before commit.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="$root/.github/skills"
mkdir -p "$dest"
find "$dest" -mindepth 1 -maxdepth 1 -type l -delete
for skill_md in "$root"/skills/*/SKILL.md; do
  name="$(basename "$(dirname "$skill_md")")"
  ln -s "../../skills/$name" "$dest/$name"
done
