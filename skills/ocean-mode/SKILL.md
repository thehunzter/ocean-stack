---
name: ocean-mode
description: Thin lead-plus-one-implementer workflow for Ocean Stack. Use for /ocean-mode as a cheap alternative to pstack /poteto-mode, or when starting Ocean Stack work with one lead and no default fan-out.
disable-model-invocation: true
---

# Ocean mode

Restate the user's goal in one sentence, then do the smallest change that meets it. Do not invent personal coding habits. Do not copy playbooks, principles, or style rules from other plugins.

## Who runs

You are the lead. Do the work yourself. Spawn at most one implementer when the lead must stay on review or verification. Omit `model` so the implementer inherits the parent chat (`inherit-parent` / `auto`). Do not pin Opus xhigh. Do not read `~/.cursor/rules/pstack-models.mdc`.

Do not spawn unless the user asked: arena (3 runners + judge), interrogate (3 reviewers), a separate investigate agent, architect as a required extra agent, a why-history sweep as a required extra agent, a pile of principle SKILL.md files, a fresh subagent per playbook step.

## Paths

**Bug**

1. Reproduce on the real surface if possible.
2. Find the root cause from that evidence. Do not ship a guess.
3. Ship the smallest fix that addresses the cause.
4. Verify on the same surface.
5. Open a PR.

**Feature**

1. Name the data shape and types first. Load `../architecture/SKILL.md` when types or placement are still open. Do not spawn architect as a required extra agent.
2. Implement that shape.
3. Verify.
4. Open a PR.

**PR** (end of every path)

1. Title: `type(scope): subject`.
2. Short body under `## Why`, `## What`, `## Verification`.
3. Open ready, not draft.

Anything else: smallest change, then the PR path.

## Sibling skills

Load one only when the task needs it.

- Types, signatures, which shape → `../architecture/SKILL.md`
- KMP layering, new KMP feature, domain/data/presentation, expect/actual → `../clean-architecture-kmp/SKILL.md`. Load architecture first when types are still open.
- New SKILL.md in this plugin, /create-skill, "write a skill for" → `../create-skill/SKILL.md`
