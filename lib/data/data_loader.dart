import 'dart:convert';

import 'package:flutter/services.dart';

import 'school.dart';
import 'travel_matrix.dart';

const String kDepotId = 'depot';
const String kSchoolsAssetPath = 'assets/data/schools.json';
const String kTravelMatrixAssetPath = 'assets/data/travel_matrix.json';

/// Loaded real-world depot, delivery schools, and travel-time matrix.
class MbgDataset {
  const MbgDataset({
    required this.depot,
    required this.schools,
    required this.matrix,
  });

  final School depot;
  final List<School> schools;
  final TravelMatrix matrix;
}

/// Loads and parses `schools.json` and `travel_matrix.json` into typed models.
class MbgDataLoader {
  static List<School> parseSchools(String rawJson) {
    final decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((item) => School.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  static TravelMatrix parseTravelMatrix(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    return TravelMatrix.fromJson(decoded);
  }

  static Future<List<School>> loadSchools({AssetBundle? bundle}) async {
    final source = bundle ?? rootBundle;
    final raw = await source.loadString(kSchoolsAssetPath);
    return parseSchools(raw);
  }

  static Future<TravelMatrix> loadTravelMatrix({AssetBundle? bundle}) async {
    final source = bundle ?? rootBundle;
    final raw = await source.loadString(kTravelMatrixAssetPath);
    return parseTravelMatrix(raw);
  }

  static Future<MbgDataset> loadDataset({AssetBundle? bundle}) async {
    final allLocations = await loadSchools(bundle: bundle);
    final matrix = await loadTravelMatrix(bundle: bundle);

    final depot = allLocations.firstWhere(
      (loc) => loc.id == kDepotId,
      orElse: () => throw StateError('Missing depot ($kDepotId) in schools.json'),
    );
    final schools = allLocations.where((loc) => loc.id != kDepotId).toList();

    return MbgDataset(depot: depot, schools: schools, matrix: matrix);
  }
}
