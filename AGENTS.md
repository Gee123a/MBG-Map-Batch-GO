# AGENTS.md — Rules for AI agents (MBG-Map-Batch-GO)

> Read this before changing any file. Flutter app for ALP team 6 (school meal batch cooking / route planning, MBG). Success bar: working Android and iOS app that meets the proposal in the Google Doc.

## 1. Team & ownership

| Member | Owns (folders / files) |
|---|---|
| Ivan (coordinator) | `lib/data/` (school coordinates, travel-time matrix, JSON, k-means), shared config, `lib/main.dart` |
| Wesley | `lib/app/` navigation (3 screens), `lib/scheduling/` (Simulated Annealing, cooking schedule) |
| Nicholas (Niki) | `lib/map/` (flutter_map, markers, colored routes), `lib/risk/` (Bayesian Network, cost function) |

- Work only inside your own folders. Ask the owner before changing theirs.
- **Single-integrator rule:** only the coordinator edits `lib/main.dart` and `pubspec.yaml`. Others deliver self-contained pieces the integrator wires in.

## 2. Shared contracts (single source of truth)

Things other parts depend on. Renaming or changing them breaks someone else, often without an error.

1. **Constants:** none yet. Add here when first defined.
2. **Names / IDs looked up at runtime:** none yet.
3. **Events / APIs:** none yet.
4. **Paths loaded by code:** none yet.

## 3. Guardrails

1. No placeholder data in the final build. Synthetic data must be labeled as synthetic.
2. Each member's branch: `ivan`, `nik`, `wes`. Merge `origin/main` before starting.
3. Don't commit generated / large local files (build/, .dart_tool/, Pods) — already in `.gitignore`.
4. No secrets in code or commits. OpenRouteService API key goes in a local, untracked file.
5. Commits: no AI attribution lines; no pushes to `main` unless asked.

## 4. Agent roles (by model)

- **Executors** (write code and docs, fix QA findings): Claude Haiku 5.5, Gemini 4 Hydrogen.
- **QA only** (review, find bugs, check against plan.md; never edit): Claude Sonnet 5.5, Gemini 4 Neon.
- **QA fixes**: only Haiku or Hydrogen. QA posts the file and line; an executor fixes it.
- Each agent names its model in its first chat message.
- One owner per folder (section 1). Executors work on their own branch and push only when asked.

## 5. Commands

- Update first: `git fetch && git merge origin/main`
- Install deps: `flutter pub get`
- Run: `flutter run` (Chrome or Android device; iOS needs full Xcode)
- Test: `flutter analyze && flutter test` — must pass before you say "done".
- Build: `flutter build apk` (Android), `flutter build ios` (iOS, needs Xcode)
