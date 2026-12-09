# Word a skill prompt

Origin: pstack `skills/poteto-help/references/prompting.md` (goal + done check). This file is the Ocean Stack cut for **writing skills**. Do not paste that pstack file here or into a new `SKILL.md`.

A prompt states the intent and a check for done. House style in `../SKILL.md` supplies the steps.

## Put in

- The **goal**. Name the workflow the skill should cover.
- The **done check**. It can pass or fail. "Make it better" is not a check.
- What the skill must decide (layers, path, trigger phrases). Leave the how to the authoring skill.

## Leave out

- A section outline or tutorial for the agent to copy.
- A paste of another plugin's skill.
- A list of skills or steps. Name a skill only to override one choice.

## SKILL.md shape the prompt is asking for

The resulting file is `skills/<name>/SKILL.md`. Folder name equals YAML `name`. YAML has `name` and `description` (third person: what + when, include `/<name>`). Body: only prose that changes a decision.

## Good

```
/create-skill write a skill for <workflow>. Done when...
```

```
/create-skill write a skill for Koin wiring in KMP. Done when skills/koin-kmp/SKILL.md exists, ocean-mode links it, and README names /koin-kmp.
```

```
/ocean-mode write a skill for expect/actual file I/O. Done when the skill says where new code lives and does not include a Ktor tutorial.
```

## Bad

```
write me a skill
```

```
/create-skill make the architecture skill better
```

```
/create-skill write a skill for Room. Copy pstack, add a full API tutorial, and list every section first.
```
