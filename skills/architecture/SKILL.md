---
name: architecture
description: "Sketch types, signatures, module boundaries, and where new code lives before implementation. Use for /architecture, 'architect this', design before code, or deciding file placement."
---

# Architecture

Do this before writing implementation.

1. Name the modules, types, and files the change touches, and the path where new code lives. Reuse an existing home. Add a layer only when nothing current owns the job.
2. Sketch two shapes. Each names types, signatures, module boundaries, and file placement. Stop there. No implementation.
3. Pick the shape with one owner per piece of state and the smaller caller surface. State the pick in one sentence.
4. Code only that shape. A second owner or a repeated workaround means redesign, not a patch.

Optional: if the repo already documents layers (for example a KMP `shared` / platform split), place code on that map. Do not invent a map the repo does not have.
