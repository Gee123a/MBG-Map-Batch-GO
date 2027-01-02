#!/usr/bin/env python3
"""Combine the OpenRouteService matrix with OSRM: keep the shorter road per pair.

Each service sometimes misses a short road and returns a long detour (ORS:
kitchen -> SD Taquma 7.3 km, OSRM: SMAN 10 -> SMK PGRI 1 4.8 km; Google Maps
shows 1.1 km and 0.35 km). Run once, right after fetch_ors_matrix.py. No key needed.
"""

import json
import subprocess
import sys
from pathlib import Path

DATA = Path(__file__).resolve().parent.parent / "assets" / "data"
MATRIX_FILE = DATA / "travel_matrix.json"
OSRM_URL = "https://router.project-osrm.org/table/v1/driving/"


def main() -> None:
    schools = json.loads((DATA / "schools.json").read_text(encoding="utf-8"))
    matrix = json.loads(MATRIX_FILE.read_text(encoding="utf-8"))
    if matrix.get("matrix_source") != "openrouteservice_driving_car":
        sys.exit("Run fetch_ors_matrix.py first.")
    if matrix["location_ids"] != [s["id"] for s in schools]:
        sys.exit("travel_matrix.json and schools.json list different locations.")

    coords = ";".join(f"{s['lng']},{s['lat']}" for s in schools)
    # curl, because the macOS Python builds fail on this server's TLS.
    raw = subprocess.run(
        ["curl", "-fsS", "-m", "30", f"{OSRM_URL}{coords}?annotations=distance,duration"],
        check=True, capture_output=True, text=True,
    ).stdout
    osrm = json.loads(raw)

    from_osrm = 0
    n = len(schools)
    for i in range(n):
        for j in range(n):
            meters, seconds = osrm["distances"][i][j], osrm["durations"][i][j]
            if i == j or meters is None or seconds is None:
                continue
            if meters / 1000 < matrix["distances_km"][i][j]:
                matrix["distances_km"][i][j] = round(meters / 1000, 3)
                matrix["durations_min"][i][j] = round(seconds / 60, 2)
                from_osrm += 1

    matrix["matrix_source"] = "shortest_of_openrouteservice_and_osrm"
    MATRIX_FILE.write_text(json.dumps(matrix, indent=2) + "\n", encoding="utf-8")
    print(f"{from_osrm} of {n * n - n} pairs from OSRM, the rest from OpenRouteService")


if __name__ == "__main__":
    main()
