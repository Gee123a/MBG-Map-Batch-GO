#!/usr/bin/env python3
"""Fetch OSRM driving-car duration & distance matrix without requiring an API key.

Works with:
  1. Default app dataset: `assets/data/schools.json` -> `assets/data/travel_matrix.json`
  2. Any SPPG cluster JSON exported from `sppg_pairs_all.json` via `--schools` / `--out`
  3. Any verified anchor subset in `assets/data/geocoded_crosscheck.json` via `--from-crosscheck`

Example:
  python3 scripts/fetch_osrm_matrix.py
  python3 scripts/fetch_osrm_matrix.py --from-crosscheck --group app_anchor_surabaya --out /tmp/sby_matrix.json
"""

import argparse
import json
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_SCHOOLS_FILE = ROOT / "assets" / "data" / "schools.json"
DEFAULT_OUT_FILE = ROOT / "assets" / "data" / "travel_matrix.json"
DEFAULT_CROSSCHECK_FILE = ROOT / "assets" / "data" / "geocoded_crosscheck.json"
OSRM_BASE_URL = "https://router.project-osrm.org/table/v1/driving"


def load_locations_from_schools(path: Path) -> list[dict]:
    data = json.loads(path.read_text(encoding="utf-8"))
    raw = data if isinstance(data, list) else data["locations"]
    locations = []
    for loc in raw:
        lat = loc.get("lat")
        lng = loc.get("lng")
        if lat is None or lng is None:
            raise ValueError(
                f"Location '{loc.get('id', loc.get('name'))}' is missing lat/lng. "
                "Verify coordinates against Kemendikdasmen/Dapodik before routing."
            )
        locations.append({
            "id": loc["id"],
            "name": loc.get("name", loc["id"]),
            "lat": float(lat),
            "lng": float(lng),
        })
    return locations


def load_locations_from_crosscheck(
    path: Path,
    group: str = "app_anchor_surabaya",
    province: str | None = None,
) -> list[dict]:
    data = json.loads(path.read_text(encoding="utf-8"))
    if group == "app_anchor_surabaya":
        rows = data.get("app_anchor_checks", [])
    elif group == "province_anchor":
        rows = data.get("province_anchor_checks", [])
    else:
        rows = data.get("app_anchor_checks", []) + data.get("province_anchor_checks", [])

    locations = []
    for row in rows:
        if province and (row.get("province") or "").lower() != province.lower():
            continue
        lat = row.get("app_lat") or row.get("nominatim_lat") or row.get("photon_lat")
        lng = row.get("app_lng") or row.get("nominatim_lng") or row.get("photon_lng")
        if lat is None or lng is None:
            continue
        loc_id = row.get("id") or f"prov_{row.get('province_no', 'x')}_{row.get('school', 'school').lower().replace(' ', '_')}"
        locations.append({
            "id": loc_id,
            "name": row.get("name") or row.get("school") or loc_id,
            "lat": float(lat),
            "lng": float(lng),
        })
    return locations


def fetch_osrm_table(locations: list[dict], base_url: str = OSRM_BASE_URL) -> dict:
    if len(locations) < 2:
        raise ValueError(f"Need at least 2 locations for a matrix, got {len(locations)}.")

    ids = [loc["id"] for loc in locations]
    coords_param = ";".join(f"{loc['lng']},{loc['lat']}" for loc in locations)
    url = f"{base_url}/{coords_param}?annotations=duration,distance"

    req = urllib.request.Request(
        url,
        headers={"User-Agent": "MBG-Map-Batch-GO/1.0 (school-meal-routing-project)"},
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            result = json.loads(resp.read().decode("utf-8"))
    except urllib.error.URLError as err:
        detail = err.read().decode("utf-8", "replace")[:300] if hasattr(err, "read") else ""
        raise RuntimeError(f"OSRM request failed: {err} {detail}") from err

    if result.get("code") != "Ok":
        raise RuntimeError(f"OSRM returned code={result.get('code')}: {result.get('message', '')}")

    durations_raw = result.get("durations")
    distances_raw = result.get("distances")
    if not durations_raw or not distances_raw:
        raise RuntimeError("OSRM response missing durations or distances.")

    bad = [
        f"{ids[i]} -> {ids[j]}"
        for table in (durations_raw, distances_raw)
        for i, row in enumerate(table)
        for j, val in enumerate(row)
        if val is None
    ]
    if bad:
        raise RuntimeError("No road route for: " + ", ".join(sorted(set(bad))))

    durations_min = [
        [0.0 if i == j else round(val / 60.0, 2) for j, val in enumerate(row)]
        for i, row in enumerate(durations_raw)
    ]
    distances_km = [
        [0.0 if i == j else round(val / 1000.0, 3) for j, val in enumerate(row)]
        for i, row in enumerate(distances_raw)
    ]

    return {
        "matrix_source": "osrm_driving_car",
        "location_ids": ids,
        "durations_min": durations_min,
        "distances_km": distances_km,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--schools", type=Path, default=DEFAULT_SCHOOLS_FILE)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT_FILE)
    parser.add_argument("--from-crosscheck", action="store_true")
    parser.add_argument("--crosscheck", type=Path, default=DEFAULT_CROSSCHECK_FILE)
    parser.add_argument("--group", default="app_anchor_surabaya")
    parser.add_argument("--province", default=None)
    parser.add_argument("--base-url", default=OSRM_BASE_URL)
    args = parser.parse_args()

    if args.from_crosscheck:
        locations = load_locations_from_crosscheck(
            args.crosscheck, group=args.group, province=args.province
        )
    else:
        locations = load_locations_from_schools(args.schools)

    matrix = fetch_osrm_table(locations, base_url=args.base_url)
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(matrix, indent=2) + "\n", encoding="utf-8")
    n = len(matrix["location_ids"])
    print(f"Saved {n}x{n} {matrix['matrix_source']} matrix to {args.out}")


if __name__ == "__main__":
    try:
        main()
    except Exception as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        sys.exit(1)
