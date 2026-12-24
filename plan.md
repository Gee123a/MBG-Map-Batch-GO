# MBG-Map-Batch-GO Plan

Updated 2026-12-24. Product rules are in [docs/PRD.md](./docs/PRD.md); this file does not repeat them. Where a personal plan conflicts with this one, this one wins.

## Build status

- `wes` (`4c22e9e`, 18 commits ahead of `main`): all feature branches merged. `flutter analyze` clean, `flutter test` 122/122. `main` (`20b1cb3`) waits for the team's OK.
- In `wes`: SA with swap move (start temperature 500), B1 cooks all routes together, H1–H4 evaluation tool (24 scenarios × 5 seeds), kitchen and school form with saved data, blank map fix, default fleet `3 × 800`, one-screen UI only (three old screens removed).
- Not in `wes` yet: `alp-fixes-docs` (evaluation draft, form spec, demo script, journals).
- **Not yet checked on a physical phone:** map tiles, OSRM road lines, bottom sheet drag, large text, run time for 20 schools (H4).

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
  - [x] School coordinates
  - [ ] OpenRouteService matrix: the file still holds the Haversine estimate. Ivan runs `scripts/fetch_ors_matrix.py` with an own key. Only affects the 4 real scenarios (R1–R4); the 20 synthetic ones always use Haversine.
- [x] 21–22 Dec — flutter_map, markers, colored routes (Nicholas) — needs 19–20 Dec coordinates
- [x] 23–26 Dec — matrix as JSON, synthetic data, k-means (Ivan) — needs 19–20 Dec
- [x] 27–30 Dec — Simulated Annealing, cooking schedule backward from serve time (Wesley) — needs 23–26 Dec matrix
- [x] 31 Dec–3 Jan — Bayesian Network for portion risk, cost function, connected to SA (Nicholas) — needs 27–30 Dec SA
- [x] 4–6 Jan — baselines, one each (see split below)
  - [x] B1 greedy nearest-neighbour routes (Ivan) — needs 23–26 Dec data
  - [x] B2 SA routes only, distance cost (Nicholas) — needs 27–30 Dec SA
  - [x] B3 routes then schedule, two separate stages (Wesley) — needs 27–30 Dec SA
- [ ] 7–12 Jan — AI integration, Android and iOS test, evaluation (all) — needs all of the above

### Before the demo (13 Jan)
- [ ] OSRM road lines while the app runs: keep as display only and say so in the report, or turn off (Nicholas)
- [ ] Cooking time: keep 60 minutes per route, or use kitchen capacity and queueing (Wesley) — before the final evaluation
- [ ] Merge `alp-fixes-docs` into `wes`, remove mentions of the old screens
- [ ] Final evaluation with the new SA, then update `docs/EVALUATION.md` — needs the matrix and the cooking time decision
- [ ] H4 run time on a physical phone
- [ ] Merge `wes` into `main`
- [ ] Report, slides, clean zip under 20 MB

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
- 2026-12-24 — All feature branches merged into `wes` (`4c22e9e`); see Build status.
