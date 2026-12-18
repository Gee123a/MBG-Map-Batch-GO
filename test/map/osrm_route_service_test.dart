import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';
import 'package:mbg_map_batch_go/map/map.dart';

void main() {
  const depot = School(
    id: 'depot',
    name: 'SPPG Jemur Wonosari',
    lat: -7.3335,
    lng: 112.7355,
    portionCount: 0,
    serveTimeMin: 0,
    isSynthetic: false,
  );

  const schoolA = School(
    id: 'a',
    name: 'School A',
    lat: -7.3204,
    lng: 112.7407,
    portionCount: 300,
    serveTimeMin: 720,
    isSynthetic: false,
  );

  test('parses OSRM geojson coordinates and caches repeated lookups', () async {
    var requestCount = 0;
    final client = MockClient((request) async {
      requestCount++;
      expect(request.url.path, contains('/route/v1/driving/'));
      expect(request.url.queryParameters['overview'], 'full');
      expect(request.url.queryParameters['geometries'], 'geojson');
      expect(
        request.headers['User-Agent'],
        MapConfig.userAgentPackageName,
      );

      return http.Response(
        jsonEncode({
          'code': 'Ok',
          'routes': [
            {
              'geometry': {
                'type': 'LineString',
                'coordinates': [
                  [112.7355, -7.3335],
                  [112.7380, -7.3270],
                  [112.7407, -7.3204],
                ],
              },
            },
          ],
        }),
        200,
      );
    });

    final service = OsrmRouteService(client: client);
    final first = await service.fetchRoadPath(
      depot: depot,
      stops: const [schoolA],
    );
    final second = await service.fetchRoadPath(
      depot: depot,
      stops: const [schoolA],
    );

    expect(requestCount, 1);
    expect(first, isNotNull);
    expect(first!.length, 3);
    expect(first[1], const LatLng(-7.3270, 112.7380));
    expect(second, first);
  });

  test('returns null on HTTP error or invalid payload (straight-line fallback)', () async {
    final errorClient = MockClient((_) async => http.Response('error', 503));
    final service = OsrmRouteService(client: errorClient);

    final path = await service.fetchRoadPath(
      depot: depot,
      stops: const [schoolA],
    );
    expect(path, isNull);

    final resolved = await service.resolveRoutes(
      depot: depot,
      routes: const [
        MapVehicleRoute(vehicleLabel: 'K1', stops: [schoolA]),
      ],
    );
    expect(resolved.single.pathPoints, isNull);
  });

  test('resolveRoutes attaches pathPoints on success and skips empty routes', () async {
    final client = MockClient((_) async {
      return http.Response(
        jsonEncode({
          'routes': [
            {
              'geometry': {
                'coordinates': [
                  [112.7355, -7.3335],
                  [112.7390, -7.3250],
                  [112.7407, -7.3204],
                ],
              },
            },
          ],
        }),
        200,
      );
    });

    final service = OsrmRouteService(client: client);
    final resolved = await service.resolveRoutes(
      depot: depot,
      routes: const [
        MapVehicleRoute(vehicleLabel: 'K1', stops: [schoolA]),
        MapVehicleRoute(vehicleLabel: 'K2', stops: []),
      ],
    );

    expect(resolved[0].pathPoints?.length, 3);
    expect(resolved[1].pathPoints, isNull);
    service.close();
  });

  test('skips OSRM and returns null for synthetic schools', () async {
    var called = false;
    final client = MockClient((_) async {
      called = true;
      return http.Response('{}', 200);
    });
    const syntheticSchool = School(
      id: 'syn_1',
      name: 'Synthetic 1',
      lat: -7.32,
      lng: 112.74,
      portionCount: 200,
      serveTimeMin: 720,
      isSynthetic: true,
    );

    final service = OsrmRouteService(client: client);
    final path = await service.fetchRoadPath(
      depot: depot,
      stops: const [syntheticSchool],
    );

    expect(called, isFalse);
    expect(path, isNull);
  });
}
