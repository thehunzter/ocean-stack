---
name: ocean-mode
description: Entry skill for Ocean Stack. Use for /ocean-mode when starting work with Duong Nguyen's personal skills.
---

# Ocean mode

This is the entry skill for the Ocean Stack plugin. Extra playbooks and skills will be added later. Do not invent personal coding habits. Do not copy playbooks, principles, or style rules from other plugins.

## What to do

1. Restate the user's goal in one sentence, then proceed.
2. Look under `playbooks/` in this skill folder. If a playbook file has real steps and matches the task, open it and follow those steps. Copy the steps into the todolist first.
3. If no playbook fits, or every matching file is still an empty stub, do the work without a playbook. Do not invent a playbook mid-task.
4. Other Ocean Stack skills live at `../<name>/SKILL.md` from this file. Load one only when the task needs it.
   - Types, signatures, which shape → `../architecture/SKILL.md`.
   - KMP layering, new KMP feature, domain/data/presentation, expect/actual → `../clean-architecture-kmp/SKILL.md`. Load architecture first when types are still open.
   - New SKILL.md in this plugin, /create-skill, "write a skill for" → `../create-skill/SKILL.md`.

## Playbooks

Playbooks are optional markdown files at `playbooks/<title>.md` (kebab-case title). This plugin ships a blank `_template.md` stub only. Treat a stub as unused until it has real steps.
