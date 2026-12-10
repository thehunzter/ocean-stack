---
name: build-feature
description: "Builds one feature after naming the data shape and state owners, with at most one implementer and a ready PR. Use for /build-feature or when asked to build a feature."
disable-model-invocation: true
---

# Build feature

## First message

Restate the goal and the smallest change that meets it, then proceed. Pull the goal, the done-check, and the constraints from the user's words. If they did not name a done-check, state the smallest check their words imply, then use it.

When they start a **new task**, rematch from this message. Do not continue the last path.

## Trace

Before any code, trace the subsystem the change touches. Name the data shape, the types, and who owns each piece of state.

Load `../architecture/SKILL.md` yourself. For KMP layers, load `../clean-architecture-kmp/SKILL.md`. Do not spawn a separate design agent.

When several shapes are honestly valid, pick one. Name the rejected alternative in one line, then proceed. Do not fan out.

## Who runs

You are the lead. Do a small change yourself. Spawn at most one implementer. Omit `model` so the implementer inherits the parent chat.

Do not spawn competing runners, a review panel, or a fresh agent per step unless the user asked.

## Test

Observable behavior with a cheap local test: write the test first, then the code. Skip when the test is expensive, needs the whole app, or the assertion is unclear.

## Verify

Verify on the real surface. Compile-only is not done.

## PR

Small ordered commits.

1. Title: `type(scope): subject`.
2. Short body under `## Why`, `## What`, `## Verification`.
3. Open ready, not draft.
