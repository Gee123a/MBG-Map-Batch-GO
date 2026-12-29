import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  test('parses valid OSRM response into asymmetric TravelMatrix', () {
    final raw = jsonEncode({
      'code': 'Ok',
      'durations': [
        [0, 360],
        [420, 0],
      ],
      'distances': [
        [0, 3159],
        [3400, 0],
      ],
    });
    final matrix = OsrmMatrixService.parseResponse(
      locationIds: ['depot', 'sman10_sby'],
      rawJson: raw,
    );
    expect(matrix.durationMin('depot', 'sman10_sby'), closeTo(6.0, 0.01));
    expect(matrix.durationMin('sman10_sby', 'depot'), closeTo(7.0, 0.01));
    expect(matrix.distanceKm('depot', 'sman10_sby'), closeTo(3.159, 0.001));
    expect(matrix.distanceKm('sman10_sby', 'depot'), closeTo(3.4, 0.001));
  });

  test('rejects unreachable null route from OSRM', () {
    final raw = jsonEncode({
      'code': 'Ok',
      'durations': [
        [0, null],
        [100, 0],
      ],
      'distances': [
        [0, null],
        [500, 0],
      ],
    });
    expect(
      () => OsrmMatrixService.parseResponse(
        locationIds: ['depot', 'island'],
        rawJson: raw,
      ),
      throwsFormatException,
    );
  });

  test('bundled travel_matrix.json uses osrm_driving_car with 7 locations', () {
    final json =
        jsonDecode(File(kTravelMatrixAssetPath).readAsStringSync())
            as Map<String, dynamic>;
    expect(json['matrix_source'], 'osrm_driving_car');
    final matrix = TravelMatrix.fromJson(json);
    expect(matrix.size, 7);
    expect(matrix.durationMin('depot', 'sman10_sby'), greaterThan(0));
  });
}
