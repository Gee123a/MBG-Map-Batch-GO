# MBG-Map-Batch-GO Plan

Updated 2026-12-16. Product rules are in [docs/PRD.md](./docs/PRD.md); this file does not repeat them. Where a personal plan conflicts with this one, this one wins.

## Build status

- Flutter scaffold on `main` (`90b7d04`). `flutter analyze` clean, `flutter test` 1/1 passes (checked on Mac).
- **Not yet checked by hand:** everything beyond the scaffold.

## Who owns what

| Member | Owns |
|---|---|
| Ivan | Coordinates, school coordinates + travel-time matrix (OpenRouteService), synthetic data, k-means |
| Wesley | Flutter skeleton and 3-screen navigation, Simulated Annealing, cooking schedule |
| Nicholas | flutter_map (markers, colored routes per vehicle), Bayesian Network, cost function |

Editing another member's files needs their OK.

## Still open

Timeline from the proposal (2.3). Each step lists its owner and what it needs first.

- [ ] 17–18 Dec — Flutter skeleton, 3 screens (Wesley) — no dependency
- [ ] 19–20 Dec — school coordinates, travel-time matrix via OpenRouteService (Ivan) — no dependency
- [ ] 21–22 Dec — flutter_map, markers, colored routes (Nicholas) — needs 19–20 Dec coordinates
- [ ] 23–26 Dec — matrix as JSON, synthetic data, k-means (Ivan) — needs 19–20 Dec
- [ ] 27–30 Dec — Simulated Annealing, cooking schedule backward from serve time (Wesley) — needs 23–26 Dec matrix
- [ ] 31 Dec–3 Jan — Bayesian Network for portion risk, cost function, connected to SA (Nicholas) — needs 27–30 Dec SA
- [ ] 4–6 Jan — baselines, one each (see split below)
  - [ ] B1 greedy nearest-neighbour routes (Ivan) — needs 23–26 Dec data
  - [ ] B2 SA routes only, distance cost (Nicholas) — needs 27–30 Dec SA
  - [ ] B3 routes then schedule, two separate stages (Wesley) — needs 27–30 Dec SA
- [ ] 7–12 Jan — AI integration, Android and iOS test, evaluation (all) — needs all of the above

### Baseline split (4–6 Jan)

Proposed by the coordinator (Ivan) on 2026-12-18. Wesley and Nicholas have not confirmed yet.

| Baseline | Owner | Why |
|---|---|---|
| B1 greedy | Ivan | Simplest; Ivan's data work finishes 26 Dec, so this is the lightest load |
| B2 SA routes only | Nicholas | Reuses Wesley's SA with a distance-only cost; Nicholas is free after BN on 3 Jan |
| B3 routes then schedule | Wesley | Owns `lib/scheduling/`, closest to the SA and schedule code |

Each baseline returns the same `OptimizationResult` shape so the comparison table can read them directly.

### Hands-on checks (the biggest gap)
- [ ] Full run on Android and on iOS, noting every confusing moment.

## Done
- 2026-12-16 — AI-dev template files added (branch `setup/ai-dev-template`)
