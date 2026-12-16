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

Timeline from the proposal (2.3):

- [ ] 17–18 Dec — Flutter skeleton, 3 screens (Wesley)
- [ ] 19–20 Dec — school coordinates, travel-time matrix via OpenRouteService (Ivan)
- [ ] 21–22 Dec — flutter_map, markers, colored routes (Nicholas)
- [ ] 23–26 Dec — matrix as JSON, synthetic data, k-means (Ivan)
- [ ] 27–30 Dec — Simulated Annealing, cooking schedule backward from serve time (Wesley)
- [ ] 31 Dec–3 Jan — Bayesian Network for portion risk, cost function, connected to SA (Nicholas)
- [ ] 4–6 Jan — one comparison each: B1 greedy, B2 SA routes only, B3 routes then schedule
- [ ] 7–12 Jan — AI integration, Android and iOS test, evaluation (all)

### Hands-on checks (the biggest gap)
- [ ] Full run on Android and on iOS, noting every confusing moment.

## Done
- 2026-12-16 — AI-dev template files added (branch `setup/ai-dev-template`)
