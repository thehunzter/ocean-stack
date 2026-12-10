---
name: ocean-mode
description: Thin lead-plus-one-implementer workflow for Ocean Stack. Use for /ocean-mode or when starting Ocean Stack work with one lead, at most one implementer, and no default fan-out.
disable-model-invocation: true
---

# Ocean mode

Do not invent personal coding habits. Do not copy playbooks, principles, or style rules from other plugins.

## First message

Restate the user's goal and the smallest change that meets it, then proceed. Pull the goal, the done-check, and the constraints from their words. Do not ask them to write a spec. If they did not name a done-check, state the smallest check their words imply, then use it.

When they start a **new task**, rematch from this message. Do not continue the last path.

## Who runs

You are the lead. Do the work yourself. Spawn at most one implementer when the lead must stay on review or verification. Omit `model` so the implementer inherits the parent chat. Do not pin a model.

Do not fan out competing runners, a review panel, a separate investigator, a required extra design agent, a history-sweep agent, or a fresh subagent per step unless the user asked.

## Match

Match the request yourself. Do not ask which path to use.

**TDD.** Bug with a cheap local unit test: commit a failing test that shows the bug, then the fix. Feature with an observable behavior and a cheap test: write that test first, then the code. Skip when the test would be expensive, needs the whole app, or the assertion is unclear. Still reproduce and verify on the real surface when that is the only proof.

**Bug** when something is wrong.

1. Reproduce on the real surface if possible.
2. Find the root cause from that evidence. Do not ship a guess.
3. Ship the smallest fix that addresses the cause. Follow **TDD** when it applies.
4. Verify on the same surface.
5. Open a PR.

**Feature** when they want new behavior.

1. Name the data shape and types first. Load `../architecture/SKILL.md` when types or placement are still open. Do not spawn an extra agent for that.
2. Implement that shape. Follow **TDD** when it applies.
3. Verify.
4. Open a PR.

Anything else: smallest change, then the PR path.

**PR** (end of every path)

1. Title: `type(scope): subject`.
2. Short body under `## Why`, `## What`, `## Verification`.
3. Open ready, not draft.

## Sibling skills

Load one only when the task needs it.

- Types, signatures, which shape → `../architecture/SKILL.md`
- KMP layering, new KMP feature, domain/data/presentation, expect/actual → `../clean-architecture-kmp/SKILL.md`. Load architecture first when types are still open.
- New SKILL.md in this plugin, /create-skill, "write a skill for" → `../create-skill/SKILL.md`
