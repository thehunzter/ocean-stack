---
name: build-feature
description: "Builds one feature under a /goal, with SWE-2.1 as the lead, paid helper subagents for side work, and a free fallback when quota runs out. Names the data shape and state owners first and ends with a ready PR. Use for /build-feature or when asked to build a feature."
disable-model-invocation: true
---

# Build feature

## First message

Restate the goal and the smallest change that meets it, then proceed. Pull the goal, the done-check, and the constraints from the user's words. If they did not name a done-check, state the smallest check their words imply, then use it.

When they start a **new task**, rematch from this message. Do not continue the last path.

## Goal

Pin the feature with `/goal <goal>. Done when <done-check>.` before tracing. Run it yourself when the harness lets you. Otherwise put that exact line first in your reply for the user to paste, then keep working.

Under an active goal, report complete only when the done-check passes on the real surface. Report blocked when you need the user. `/goal resume` continues after an interrupt.

## Trace

Before any code, trace the subsystem the change touches. Name the data shape, the types, and who owns each piece of state.

Load `../architecture/SKILL.md` yourself. For KMP layers, load `../clean-architecture-kmp/SKILL.md`. Do not spawn a separate design agent.

When several shapes are honestly valid, pick one. Name the rejected alternative in one line, then proceed. Do not fan out.

## Who runs

You are the lead, on SWE-2.1 (`swe`). If the chat runs on another model, ask the user to switch with `/model swe` in your first reply. Do the core change, the trace, and the final verify yourself.

Hand side work to `ocean-stack:fast-helper` so it runs in parallel: tests for code you wrote, fixtures, wiring, docs, lint fixes, searching call sites. One self-contained task per helper, with the files and the done-check in the prompt. Run independent helpers in the background. Review each helper's diff before you build on it.

When a helper fails with a quota, usage-limit, or credit error, rerun the same prompt on `ocean-stack:free-helper` and use only free-helper for the rest of the goal. If free-helper is unavailable too, do the work yourself.

Plugin subagents load only in Devin Desktop and Devin CLI. Elsewhere, do side work yourself.

Do not spawn competing runners on the same task, a review panel, or a design agent unless the user asked.

## Test

Observable behavior with a cheap local test: write the test first, then the code. Skip when the test is expensive, needs the whole app, or the assertion is unclear.

## Verify

Verify on the real surface. Compile-only is not done.

## PR

Small ordered commits.

1. Title: `type(scope): subject`.
2. Short body under `## Why`, `## What`, `## Verification`.
3. Open ready, not draft.
