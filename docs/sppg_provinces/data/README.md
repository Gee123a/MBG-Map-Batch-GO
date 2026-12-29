# SPPG ↔ School Dataset & Coordinate Cross-Check

Structured, app-ready export of the **38/38 Indonesian province sweep** in `docs/sppg_provinces/` (branch `alp-fixes-docs`), with live dual/triple-source coordinate cross-checking.

## Files

| File | Description |
|---|---|
| `sppg_pairs_all.json` | All **7,971** verified `(SPPG, school)` pairs across **38 / 38** canonical province files (exact match vs. `INDEX.md`), with provenance (`source_url`, `caveat_flags`, `source_file`, `row_no`). |
| `sppg_pairs_all.csv` | Flat CSV version of `sppg_pairs_all.json` for spreadsheets, pandas, or DB import. |
| `sppg_summary_by_province.json` | Per-province rollup (pairs, distinct kitchen labels, regencies with named pairs, unique URLs, caveat flag counts, `target_100_met`). |
| `sppg_summary_by_province.csv` | Flat CSV version of `sppg_summary_by_province.json`. |
| `geocoded_crosscheck.json` | Dual-source coordinate verification (`OpenStreetMap Nominatim` vs. `Komoot Photon`) for all 7 existing `assets/data/schools.json` Surabaya anchors + 38 province anchor schools (1 per province). |
| `geocoded_crosscheck.csv` | Flat CSV version of `geocoded_crosscheck.json` including Haversine distance deltas (`km`) and `agreement_status`. |

## Key Triple-Check Finding (`assets/data/schools.json`)

Raw OSM/Photon geocoding **must not** blindly overwrite official Kemendikdasmen/Dapodik coordinates:
- `SMAN 10 Surabaya`: app `(-7.3204, 112.7407)` matches **Kemendikdasmen** `(-7.3204, 112.7407)` (Photon returned a wrong hit **7.1 km** away).
- `SMPN 13 Surabaya`: app `(-7.3202, 112.7417)` matches **official school site & Maptons** `(-7.3202, 112.7417)` (both Nominatim and Photon matched a node **11.8 km** away).
- `SMK PGRI 1 Surabaya`: app `(-7.3214, 112.7387)` matches **Kemendikdasmen** `(-7.3214, 112.7387)` and OSM/Photon (**0.027 km**).
- `SD Taquma Surabaya`: app `(-7.3276, 112.7347)` matches **Kemendikdasmen** `(-7.3276, 112.7347)` and OSM/Photon (**0.054 km**).
- `KB-TK / PAUD Yasporbi`: app `(-7.331231, 112.732416)` matches **Kemendikdasmen** `(-7.331231, 112.732416)` (OSM/Photon hit 2.25–3.26 km away).
- `SDN Jemur Wonosari I / 417`: app `(-7.3242, 112.7378)` matches **Photon** (**0.026 km**), while `daftarsekolah.net` lists `(-7.316000, 112.745102)` (~1.2 km NE).

## Dual-Source Cross-Check Summary (`geocoded_crosscheck.*`)

- **7 existing app anchors (`assets/data/schools.json`):** `EXACT_MATCH_LT_1KM = 3`, `CLOSE_1_5KM = 1`, `SINGLE_SOURCE = 3`, `UNRESOLVED = 0`.
- **38 province anchor schools (1 per province):** `EXACT_MATCH_LT_1KM = 13` (most `0.0 km`), `CLOSE_1_5KM = 3`, `DISAGREE_GT_5KM = 1` (`SMKN 11 Semarang`, `28.3 km` delta — flagged for manual check), `SINGLE_SOURCE = 21`, `UNRESOLVED = 0`.
- **Note:** All 45/45 queried anchors resolved to at least one live coordinate source; `SINGLE_SOURCE` and `DISAGREE_GT_5KM` entries should be verified against Kemendikdasmen/Dapodik before loading into the app's map layer.

## Reconciliation with `INDEX.md`

- **Canonical files parsed:** `38 / 38` (excludes intermediate `*_agus.md` and `*_claude.md` split files to prevent double-counting).
- **Parsed rows:** **`7,971`** vs. `INDEX.md` **`7,971`** (**38 / 38 exact matches**).
- **Coordinates note:** The 7,971 province sweep rows are verified `(SPPG, school)` anchor records with live HTTP-200 URLs; only `geocoded_crosscheck.*` contains verified coordinates so far. Do not silently fabricate coordinates for un-geocoded rows.
