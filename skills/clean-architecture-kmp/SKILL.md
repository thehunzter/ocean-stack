---
name: clean-architecture-kmp
description: "Place new KMP code in domain, data, and presentation. Use for /clean-architecture-kmp, a new KMP feature, or 'clean architecture'."
---

# Clean architecture for KMP

This skill is KMP layering. Types, signatures, and which shape to pick belong to `../architecture/SKILL.md`. Load that first when the shape is still open.

## Layers

Keep names the repo already uses (`presentation/` vs `presenter/`). Default:

```
presentation  ViewModel, screen, UI state
     ↓
domain        repository interfaces, immutable models
     ↑
data          Default*Repository, entities, DTOs, DataSources
```

- **domain** — no Room, Ktor, Android `Context`, Compose.
- **data** — no ViewModels or Compose.
- **presentation** — no `HttpClient`, `@Dao`, `@Entity`, Ktor DTOs.

New feature code goes in **commonMain**. Use **expect/actual** only for platform facts: database path, HTTP engine, `Context`, permissions, file I/O. Do not copy business logic into both `androidMain` and `iosMain`.

## Where new code lives

- Feature owns remote or local IO → `{feature}/domain`, `{feature}/data`, `{feature}/presentation`.
- Shared HTTP client, database, Result types → `core/` or shared `data/`, not inside the feature.
- UI-only screen → presentation only; reuse the host ViewModel.

Reuse the repo's Result type, repository style, and package names. Extend an existing app-wide repository instead of splitting the app. On a new project, one repository per feature.

Do not add UseCases unless two ViewModels share one action.

## Boundaries (not tutorials)

- **Koin** — bind domain interfaces in the shared module; `viewModelOf` for presentation; platform module for expect/actual.
- **Room** — entities and DAOs stay in data. Domain sees models, not `@Entity`.
- **Ktor** — client and DTOs stay in data. Domain sees the repository interface.

ViewModels depend on domain interfaces. Composables do not call `HttpClient` or `*Dao`.
