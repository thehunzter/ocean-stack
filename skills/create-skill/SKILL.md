---
name: create-skill
description: "Write a new SKILL.md in the Ocean Stack plugin using this house style. Use for /create-skill or 'write a skill for'. Does not replace Cursor's built-in create-skill."
---

# Create skill (Ocean Stack)

This is house style for skills in this plugin. Cursor's built-in create-skill still exists. When both load, follow this file for path, frontmatter, and landing. Do not write into `~/.cursor/skills-cursor/`.

When wording the request that creates a skill, read [references/prompting.md](references/prompting.md).

## Write

1. Create `skills/<name>/SKILL.md`. Folder name equals frontmatter `name` (lowercase kebab-case, max 64 chars).
2. YAML: `name` and `description` only, unless the user asked for more. `description` is third person, one YAML scalar: what the skill does and when to use it. Include `/<name>` and the trigger phrases.
3. Body: only prose that changes a decision. Tell the agent what to do. Skip reasons. No tutorials. No copied skills from other plugins.
4. Point at sibling skills by relative path (`../<name>/SKILL.md`). Do not paste them.

## Land

5. If ocean-mode should load this skill for a class of tasks, add one sibling line in `../ocean-mode/SKILL.md`.
6. Add one line to `README.md` naming `/<name>`.
7. Validate: frontmatter has `name` and `description`; every linked path exists; no broken `../` skill links.
8. Run `scripts/sync-github-skills.sh` so `.github/skills/<name>` points at `skills/<name>`.
9. Commit and push to `main`. If `main` is protected, open a PR instead.
