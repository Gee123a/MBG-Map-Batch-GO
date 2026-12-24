#!/usr/bin/env python3
"""Fetch OpenRouteService driving-car duration & distance matrix for schools.json.

Reads API key from a local untracked file `.ors_api_key` (or ORS_API_KEY env var).
Writes `assets/data/travel_matrix.json` in snake_case format.
"""

import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
KEY_FILE = ROOT / ".ors_api_key"
SCHOOLS_FILE = ROOT / "assets" / "data" / "schools.json"
OUT_FILE = ROOT / "assets" / "data" / "travel_matrix.json"
ORS_URL = "https://api.heigit.org/openrouteservice/v2/matrix/driving-car"


def load_api_key() -> str:
    if KEY_FILE.exists():
        key = KEY_FILE.read_text(encoding="utf-8").strip()
        if key:
            return key
    env_key = os.environ.get("ORS_API_KEY", "").strip()
    if env_key:
        return env_key
    print(f"Missing ORS API key. Put it in {KEY_FILE} or ORS_API_KEY env var.", file=sys.stderr)
    sys.exit(1)


def main() -> None:
    if not SCHOOLS_FILE.exists():
        print(f"Missing {SCHOOLS_FILE}. Create schools.json first.", file=sys.stderr)
        sys.exit(1)

    schools_data = json.loads(SCHOOLS_FILE.read_text(encoding="utf-8"))
    locations = schools_data if isinstance(schools_data, list) else schools_data["locations"]

    ids = [loc["id"] for loc in locations]
    coords = [[loc["lng"], loc["lat"]] for loc in locations]

    payload = json.dumps({
        "locations": coords,
        "metrics": ["duration", "distance"],
        "units": "km",
    }).encode("utf-8")

    req = urllib.request.Request(
        ORS_URL,
        data=payload,
        headers={
            "Authorization": load_api_key(),
            "Content-Type": "application/json",
        },
        method="POST",
    )

    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            result = json.loads(resp.read().decode("utf-8"))
    except urllib.error.URLError as err:
        detail = err.read().decode("utf-8", "replace")[:300] if hasattr(err, "read") else ""
        print(f"ORS request failed: {err} {detail}", file=sys.stderr)
        sys.exit(1)

    # ORS returns null for a pair it cannot route. Never store that as 0 minutes.
    bad = [
        f"{ids[i]} -> {ids[j]}"
        for table in (result["durations"], result["distances"])
        for i, row in enumerate(table)
        for j, val in enumerate(row)
        if val is None
    ]
    if bad:
        print("No road route for: " + ", ".join(sorted(set(bad))), file=sys.stderr)
        sys.exit(1)

    durations_min = [
        [round(val / 60.0, 2) for val in row]
        for row in result["durations"]
    ]
    distances_km = [
        [round(val, 3) for val in row]
        for row in result["distances"]
    ]

    OUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    OUT_FILE.write_text(
        json.dumps(
            {
                "matrix_source": "openrouteservice_driving_car",
                "location_ids": ids,
                "durations_min": durations_min,
                "distances_km": distances_km,
            },
            indent=2,
        ) + "\n",
        encoding="utf-8",
    )
    print(f"Saved {len(ids)}x{len(ids)} matrix to {OUT_FILE}")


if __name__ == "__main__":
    main()
