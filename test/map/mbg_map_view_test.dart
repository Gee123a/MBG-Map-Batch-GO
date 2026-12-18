import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mbg_map_batch_go/data/school.dart';
import 'package:mbg_map_batch_go/map/map.dart';

/// 1x1 transparent PNG bytes for offline tile rendering in widget tests.
final Uint8List _kTransparentPng = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

class _FakeTileProvider extends TileProvider {
  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    return MemoryImage(_kTransparentPng);
  }
}

void main() {
  const depot = School(
    id: 'depot',
    name: 'SPPG Jemur Wonosari (Dapur MBG)',
    lat: -7.3335,
    lng: 112.7355,
    portionCount: 0,
    serveTimeMin: 0,
    isSynthetic: false,
  );

  const schoolA = School(
    id: 'sman10_sby',
    name: 'SMAN 10 Surabaya',
    lat: -7.3204,
    lng: 112.7407,
    portionCount: 450,
    serveTimeMin: 720,
    isSynthetic: false,
  );

  const schoolB = School(
    id: 'smpn13_sby',
    name: 'SMPN 13 Surabaya',
    lat: -7.3202,
    lng: 112.7417,
    portionCount: 400,
    serveTimeMin: 720,
    isSynthetic: false,
  );

  const schoolC = School(
    id: 'sd_taquma',
    name: 'SD Taquma Surabaya',
    lat: -7.3276,
    lng: 112.7347,
    portionCount: 250,
    serveTimeMin: 660,
    isSynthetic: false,
  );

  testWidgets('renders OSM tile layer and required attribution',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.byType(TileLayer), findsOneWidget);
    expect(find.text(MapConfig.osmAttributionText), findsOneWidget);
  });

  testWidgets('renders depot marker and unassigned school markers',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [schoolA, schoolB],
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('marker_depot')), findsOneWidget);
    expect(find.byKey(const ValueKey('marker_school_sman10_sby')), findsOneWidget);
    expect(find.byKey(const ValueKey('marker_school_smpn13_sby')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(MarkerLayer),
        matching: find.byIcon(Icons.restaurant),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(MarkerLayer),
        matching: find.byIcon(Icons.school),
      ),
      findsNWidgets(2),
    );
  });

  testWidgets(
      'renders colored route polylines and sequence badges without duplicating markers',
      (WidgetTester tester) async {
    const routes = [
      MapVehicleRoute(
        vehicleLabel: 'K1',
        stops: [schoolA, schoolB],
        color: Color(0xFF1565C0),
      ),
      MapVehicleRoute(
        vehicleLabel: 'K2',
        stops: [schoolC],
        color: Color(0xFF2E7D32),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [schoolA, schoolB, schoolC],
            routes: routes,
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    final polylineLayer =
        tester.widget<PolylineLayer>(find.byType(PolylineLayer));
    expect(polylineLayer.polylines.length, 2);
    expect(polylineLayer.polylines[0].points.length, 3); // depot -> A -> B
    expect(polylineLayer.polylines[1].points.length, 2); // depot -> C
    expect(polylineLayer.polylines[0].color, const Color(0xFF1565C0));
    expect(polylineLayer.polylines[1].color, const Color(0xFF2E7D32));

    // Each school appears once, with sequence badges 1, 2 (K1) and 1 (K2).
    expect(find.byKey(const ValueKey('marker_school_sman10_sby')), findsOneWidget);
    expect(find.byKey(const ValueKey('marker_school_smpn13_sby')), findsOneWidget);
    expect(find.byKey(const ValueKey('marker_school_sd_taquma')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(MarkerLayer),
        matching: find.text('1'),
      ),
      findsNWidgets(2),
    );
    expect(
      find.descendant(
        of: find.byType(MarkerLayer),
        matching: find.text('2'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('invokes onSchoolTap when a school marker is tapped',
      (WidgetTester tester) async {
    School? tapped;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [schoolA],
            tileProvider: _FakeTileProvider(),
            onSchoolTap: (school) => tapped = school,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('marker_school_sman10_sby')));
    await tester.pump();

    expect(tapped?.id, 'sman10_sby');
  });

  testWidgets(
      'assigns fallback palette colors when route.color is null and skips empty routes',
      (WidgetTester tester) async {
    const routes = [
      MapVehicleRoute(
        vehicleLabel: 'K1',
        stops: [schoolA],
      ),
      MapVehicleRoute(
        vehicleLabel: 'K2',
        stops: [],
      ),
      MapVehicleRoute(
        vehicleLabel: 'K3',
        stops: [schoolB],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            routes: routes,
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    final polylineLayer =
        tester.widget<PolylineLayer>(find.byType(PolylineLayer));
    expect(polylineLayer.polylines.length, 2);
    expect(polylineLayer.polylines[0].color, MapConfig.colorForRoute(0));
    expect(polylineLayer.polylines[1].color, MapConfig.colorForRoute(2));
  });

  testWidgets('skips depot if included in schools or route stops',
      (WidgetTester tester) async {
    const routes = [
      MapVehicleRoute(
        vehicleLabel: 'K1',
        stops: [depot, schoolA],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [depot, schoolA],
            routes: routes,
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('marker_depot')), findsOneWidget);
    expect(find.byKey(const ValueKey('marker_school_depot')), findsNothing);
    expect(find.byKey(const ValueKey('marker_school_sman10_sby')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(MarkerLayer),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('renders bottom-left legend card with K1..Kn, disclaimer, and OSM attribution',
      (WidgetTester tester) async {
    const routes = [
      MapVehicleRoute(vehicleLabel: 'K1', stops: [schoolA]),
      MapVehicleRoute(vehicleLabel: 'K2', stops: [schoolB]),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [schoolA, schoolB],
            routes: routes,
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('map_legend_card')), findsOneWidget);
    expect(find.text('Depot SPPG'), findsOneWidget);
    expect(find.text('Sekolah (urut)'), findsOneWidget);
    expect(find.text('K1'), findsOneWidget);
    expect(find.text('K2'), findsOneWidget);
    expect(find.text(MapConfig.straightLineDisclaimer), findsOneWidget);
    expect(find.text(MapConfig.syntheticDataLabel), findsNothing);
    expect(find.text(MapConfig.osmAttributionText), findsOneWidget);
  });

  testWidgets('shows Data sintetis in legend when synthetic schools are present',
      (WidgetTester tester) async {
    const syntheticSchool = School(
      id: 'syn_1',
      name: 'Sekolah Sintetis 1',
      lat: -7.32,
      lng: 112.74,
      portionCount: 200,
      serveTimeMin: 720,
      isSynthetic: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [syntheticSchool],
            routes: const [
              MapVehicleRoute(vehicleLabel: 'K1', stops: [syntheticSchool]),
            ],
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(MapConfig.syntheticDataLabel), findsOneWidget);
    final syntheticText =
        tester.widget<Text>(find.text(MapConfig.syntheticDataLabel));
    expect(syntheticText.style?.fontSize, 12);
    final disclaimerText =
        tester.widget<Text>(find.text(MapConfig.straightLineDisclaimer));
    expect(disclaimerText.style?.fontSize, 12);

    final markerLayer = tester.widget<MarkerLayer>(find.byType(MarkerLayer));
    final schoolMarker = markerLayer.markers
        .firstWhere((m) => m.key == const ValueKey('marker_school_syn_1'));
    expect(schoolMarker.width, 48);
    expect(schoolMarker.height, 48);
  });

  test('routePalette matches DESIGN.md section 2 fixed vehicle palette', () {
    expect(MapConfig.routePalette, const [
      Color(0xFF2563EB),
      Color(0xFFC2410C),
      Color(0xFF7C3AED),
      Color(0xFF0F766E),
      Color(0xFFDB2777),
    ]);
  });

  testWidgets('uses route.pathPoints when provided and updates legend label',
      (WidgetTester tester) async {
    const customPath = [
      LatLng(-7.3335, 112.7355),
      LatLng(-7.3280, 112.7370),
      LatLng(-7.3240, 112.7390),
      LatLng(-7.3204, 112.7407),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MbgMapView(
            depot: depot,
            schools: const [schoolA],
            routes: const [
              MapVehicleRoute(
                vehicleLabel: 'K1',
                stops: [schoolA],
                pathPoints: customPath,
              ),
            ],
            tileProvider: _FakeTileProvider(),
          ),
        ),
      ),
    );
    await tester.pump();

    final polylineLayer =
        tester.widget<PolylineLayer>(find.byType(PolylineLayer));
    expect(polylineLayer.polylines.single.points, customPath);
    expect(find.text(MapConfig.osrmRoadDisclaimer), findsOneWidget);
  });
}
