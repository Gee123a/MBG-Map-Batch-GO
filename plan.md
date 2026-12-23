# MBG-Map-Batch-GO Plan

Updated 2026-12-21. Product rules are in [docs/PRD.md](./docs/PRD.md); this file does not repeat them. Where a personal plan conflicts with this one, this one wins.

## Build status

- `main` (`743a4c1`): core modules (`data`, `map`, `risk`, `scheduling`, `baselines`), 3-screen UI, `docs/EVALUATION.md`, and `docs/FINDINGS.md`.
- `ux-audit/map-first-ui` (`6af434b`): **Peta Satu Layar** (`MapFirstWorkspace`) with default Gran Max `2 × 800`, `showLegend: false`, merged single capacity warning, and removed redundant `Hitung ulang` button. Verified on Mac by `ivan-aja-claude-code`: `flutter analyze` (0 issues), `flutter test` (94/94 passed).
- `ux-audit/map-first-ui` (`90d994c`): added `test/app/map_first_flow_test.dart` (persona-based tests 1–8). `flutter analyze` clean; runtime currently blocked on `MissingPluginException` (`path_provider`) stub in test setup.
- 2026-12-23 — Wesley reviewed and merged `ux-audit/map-first-ui` into `main` via `wes`, with fixes: 44 dp filter pills, loading text wraps at textScaler 2.0 on 360 dp, parameter editor stays visible when a run fails. `flutter analyze` clean, `flutter test` 106/106.
- **Not yet checked on real device:** live OSM tiles, OSRM polylines, `DraggableScrollableSheet` drag feel, and `textScaler` 1.5–2.0 overflow on physical Android/iOS.

## Who owns what

| Member | Owns |
|---|---|
| Ivan | Coordinates, school coordinates + travel-time matrix (OpenRouteService), synthetic data, k-means |
| Wesley | Flutter skeleton and 3-screen navigation, Simulated Annealing, cooking schedule |
| Nicholas | flutter_map (markers, colored routes per vehicle), Bayesian Network, cost function |

Editing another member's files needs their OK.

## Still open

Timeline from the proposal (2.3). Each step lists its owner and what it needs first.

- [x] 17–18 Dec — Flutter skeleton, 3 screens (Wesley) — no dependency
- [ ] 19–20 Dec — school coordinates, travel-time matrix via OpenRouteService (Ivan) — no dependency
- [ ] 21–22 Dec — flutter_map, markers, colored routes (Nicholas) — needs 19–20 Dec coordinates
- [ ] 23–26 Dec — matrix as JSON, synthetic data, k-means (Ivan) — needs 19–20 Dec
- [x] 27–30 Dec — Simulated Annealing, cooking schedule backward from serve time (Wesley) — needs 23–26 Dec matrix
- [ ] 31 Dec–3 Jan — Bayesian Network for portion risk, cost function, connected to SA (Nicholas) — needs 27–30 Dec SA
- [ ] 4–6 Jan — baselines, one each (see split below)
  - [ ] B1 greedy nearest-neighbour routes (Ivan) — needs 23–26 Dec data
  - [ ] B2 SA routes only, distance cost (Nicholas) — needs 27–30 Dec SA
  - [x] B3 routes then schedule, two separate stages (Wesley) — needs 27–30 Dec SA
- [ ] 7–12 Jan — AI integration, Android and iOS test, evaluation (all) — needs all of the above

### Baseline split (4–6 Jan)

Set by the coordinator (Ivan) on 2026-12-18. Wesley and Nicholas agreed, relayed by Ivan.

| Baseline | Owner | Why |
|---|---|---|
| B1 greedy | Ivan | Simplest; Ivan's data work finishes 26 Dec, so this is the lightest load |
| B2 SA routes only | Nicholas | Reuses Wesley's SA with a distance-only cost; Nicholas is free after BN on 3 Jan |
| B3 routes then schedule | Wesley | Owns `lib/scheduling/`, closest to the SA and schedule code |

Each baseline returns the same `OptimizationResult` shape so the comparison table can read them directly.

### Decision: B2 vs B3 and empty vehicles (step 37, 18 Dec)

Decided by ivan-mappy-claude-code for the coordinator. Until now B3 called B2 and gave identical routes; this section makes them different.

- **B2 SA rute saja**: SA on distance only (`depot -> stops -> ...`, km). Capacity, schedule, and risk are not in the objective. Overload and the full cost are computed afterwards with the shared evaluation. Already implemented this way in `lib/baselines/b2_sa_distance.dart`.
- **B3 rute lalu jadwal**: two stages.
  - Stage 1 (routes): same SA and neighbour moves as B2, but the objective is distance km + `5000 × (overloadPortions / totalPortions)`. Capacity counts as a routing constraint, schedule and risk do not.
  - Stage 2 (schedule): backward cooking schedule for the fixed routes, no further search. It already picks the latest departure, so food age is already minimal.
  - Result: B3 differs from B2 only when capacity binds. Change needed in `lib/baselines/b3_route_then_schedule.dart` (owner: Wesley). Current code still calls B2 directly, so it must change before step 27 is re-run.
- **Empty vehicles (B2 and B3)**: a vehicle with no school is unused. It has no route, no schedule (null), zero distance, and zero overload. The comparison table reports how many vehicles were used. B2 and B3 do not force vehicles to be filled.
- **B1 is unchanged**: leftover schools go to the last vehicle, as already implemented.

### Hands-on checks (the biggest gap)
- [ ] Full run on Android and on iOS, noting every confusing moment.

## Done
- 2026-12-16 — AI-dev template files added (branch `setup/ai-dev-template`)
- 2026-12-18..20 — Core modules (`lib/data/`, `lib/map/`, `lib/risk/`, `lib/scheduling/`, `lib/baselines/`), evaluation (`docs/EVALUATION.md`), Gran Max & regulatory findings (`docs/FINDINGS.md`), and UX/UI audit docs (`ux-audit/step1-claude-code`, `ux-audit/ivan-vps-agus`).
- 2026-12-21 — Map-First Single-Canvas workspace (`lib/app/screens/map_first_workspace.dart`) implemented on `ux-audit/map-first-ui` (`6af434b`: `flutter analyze` 0 issues, `flutter test` 94/94 passed on Mac; pending Wesley review for merge to `main`).
- 2026-12-21 — Synced `docs/PRD.md`, `docs/DESIGN.md`, and `plan.md` with Map-First UI and `2 × 800` Gran Max default.
