# ARCHITECTURE — MBG-Map-Batch-GO

## 1. Directory structure (conflict-free ownership)
```
lib/
  main.dart                 # Ivan (single integrator, + pubspec.yaml)
  data/                     # Ivan (School, TravelMatrix, MbgDataLoader, SyntheticSchoolGenerator, KMeansClusterer, ScenarioConfig)
  app/                      # Wesley (AppShell, MapFirstWorkspace, school_form_sheets, result_parts, ScenarioRunner)
  scheduling/               # Wesley (SimulatedAnnealing, CookingSchedule)
  map/                      # Nicholas (MbgMapView, MapConfig, MapVehicleRoute)
  risk/                     # Nicholas (PortionRiskBn, MbgCostFunction)
  baselines/                # 1 orang 1 pembanding:
    baseline_result.dart    #   OptimizationResult bersama
    b1_greedy.dart          #   Ivan (B1 Greedy nearest-neighbour + evaluateRoutes)
    b2_sa_distance.dart     #   Nicholas (B2 SA rute jarak saja)
    b3_route_then_schedule.dart # Wesley (B3 SA rute + penalti muatan, lalu jadwal mundur)
    routes_cost.dart        #   Wesley (adaptor buildRoutesCost untuk SA utama)
assets/data/                # Ivan (schools.json, travel_matrix.json)
scripts/                    # Ivan (fetch_ors_matrix.py)
docs/                       # PRD, ARCHITECTURE, DESIGN, TECH_STACK
```

## 2. Single-source-of-truth constants
| Constant | Value | Defined in | Used by |
|---|---|---|---|
| `kDepotId` | `'depot'` | `lib/data/data_loader.dart` | `data`, `map`, `baselines` |
| `kSchoolsAssetPath` | `'assets/data/schools.json'` | `lib/data/data_loader.dart` | `data` |
| `kTravelMatrixAssetPath` | `'assets/data/travel_matrix.json'` | `lib/data/data_loader.dart` | `data` |
| `kTrafficJamFactor` | `1.5` | `lib/data/travel_matrix.dart` | `data`, `baselines`, `scheduling` |
| `unsafeWeight` | `100000.0` | `lib/risk/cost_function.dart` | `risk`, `scheduling`, `baselines` |
| `highRiskWeight` | `20000.0` | `lib/risk/cost_function.dart` | `risk`, `scheduling`, `baselines` |
| `overloadWeight` | `5000.0` | `lib/risk/cost_function.dart` | `risk`, `scheduling`, `baselines` |
| `arrivalLeadTimeMin` | `10.0` | `lib/risk/cost_function.dart` | `risk`, `scheduling` |
| `maxFoodAgeMin` | `240.0` | `lib/scheduling/cooking_schedule.dart` & `lib/risk/portion_risk_bn.dart` | `risk`, `scheduling` |
| `AnnealingConfig` | `500.0 → 0.05`, `20000` iter, `swapProbability = 0.5` | `lib/scheduling/annealing.dart` | `scheduling`, `baselines` |
| `applyKitchenQueue` / `CookingPlan` | antrean satu dapur `1000` porsi/jam *(asumsi tim)* | `lib/scheduling/cooking_schedule.dart` (antrean), `lib/baselines/b1_greedy.dart` (`CookingPlan`) | `scheduling`, `baselines`, `app` |
| `MapConfig.routePalette` | palet warna rute (usulan) | `lib/map/map_config.dart` | `map` |

## 3. Integration contracts
### A. `lib/data/` (dasar, tanpa import modul fitur lain)
- `School` (`id`, `name`, `lat`, `lng`, `portionCount`, `serveTimeMin`, `isSynthetic`), `MbgDataset` (`depot`, `schools`, `matrix`), `TravelMatrix` (`durationMin(from, to, {isTrafficJam})`, `distanceKm(from, to)`, `TravelMatrix.fromHaversine(...)`), `KMeansClusterer`, dan `ScenarioConfig`.

### B. `lib/risk/` (import `lib/data/`)
- `PortionRiskBn.evaluate(foodAgeMinutes, temperature, menu)` → `PortionRiskResult` (`low/medium/highRiskProbability`, `isHighRisk`, `isUnsafe`, `riskLabel`). CPT diisi asumsi tim.
- `MbgCostFunction.evaluate(routes, vehicleCapacity, menuType, temperatureLevel)` → `CostBreakdown` dengan rumus eksak proposal:
  `100000 × (unsafePortions / totalPortions) + 20000 × (highRiskPortions / totalPortions) + 5000 × (overloadPortions / totalPortions) + totalDistanceKm`.

### C. `lib/scheduling/` & `lib/baselines/`
- `SimulatedAnnealing.run(initialRoutes, cost: RoutesCost)` dan `buildBackwardSchedule(stops, legMinutes, times)`.
- `buildRoutesCost(dataset, config)` (`lib/baselines/routes_cost.dart`) menghubungkan `buildBackwardSchedule`, `TravelMatrix`, dan `MbgCostFunction` menjadi `RoutesCost` untuk SA utama.
- Semua metode (utama, B1, B2, B3) mengembalikan `OptimizationResult` (`methodName`, `routes`, `schedules`, `costBreakdown`).

### D. `lib/map/` & `lib/app/`
- `MbgMapView` menerima `depot`, `schools`, `List<MapVehicleRoute>`, dan callback `onSchoolTap`.
- `ScenarioRunner.run(InputSelection)` menjalankan metode & mengembalikan `ScenarioRun` untuk `MapFirstWorkspace` (peta `MbgMapView` dan `ComparisonTable` di `result_parts.dart`).

### E. Runtime lookups
- `assets/data/schools.json` dan `assets/data/travel_matrix.json` dimuat oleh `MbgDataLoader` lewat `pubspec.yaml` (`assets:`). Mengubah path atau nama key `snake_case` tanpa memperbarui `MbgDataLoader` / `School.fromJson` / `TravelMatrix.fromJson` akan menyebabkan error saat runtime.

## 4. Data flow
`assets/data/*.json` (atau `SyntheticSchoolGenerator` / `UserDataset` + `TravelMatrix.fromHaversine`) → `MbgDataset` → `KMeansClusterer` → `SimulatedAnnealing` (`buildRoutesCost`: `buildBackwardSchedule` ↔ `PortionRiskBn` + `MbgCostFunction`) / `B1..B3` → `OptimizationResult` → `MapFirstWorkspace` (`MbgMapView`, `result_parts.dart`).
