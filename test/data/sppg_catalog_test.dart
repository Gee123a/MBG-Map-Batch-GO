import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  late SppgCatalog catalog;

  setUpAll(() {
    catalog = SppgCatalog.fromRawJson(
      pairsJson: File(kSppgPairsAssetPath).readAsStringSync(),
      summaryJson: File(kSppgSummaryAssetPath).readAsStringSync(),
      crosscheckJson: File(kGeocodedCrosscheckAssetPath).readAsStringSync(),
    );
  });

  test('loads all 38 provinces, 7,971 pairs, and 45 geocoded anchors', () {
    expect(catalog.totalProvinces, 38);
    expect(catalog.provinceSummaries.length, 38);
    expect(catalog.totalPairs, 7971);
    expect(catalog.pairs.length, 7971);
    expect(catalog.provincesMet100, 30);
    expect(catalog.appAnchors.length, 7);
    expect(catalog.provinceAnchors.length, 38);
    expect(catalog.allAnchors.length, 45);
  });

  test('groups kitchens and filters by province and search query', () {
    final acehKitchens = catalog.kitchens(provinceNo: 1);
    expect(acehKitchens, isNotEmpty);
    expect(
      acehKitchens.fold<int>(0, (sum, k) => sum + k.schoolCount),
      catalog.pairsInProvince(1).length,
    );

    final hits = catalog.search('SMAN 10 Surabaya');
    expect(hits, isNotEmpty);
    final anchor = catalog.anchorForSchool('SMAN 10 Surabaya');
    expect(anchor, isNotNull);
    expect(anchor!.hasCoordinates, isTrue);
    expect(anchor.appLat, closeTo(-7.3204, 0.0001));
    expect(anchor.appLng, closeTo(112.7407, 0.0001));
  });

  test('does not fabricate coordinates for un-geocoded schools', () {
    expect(catalog.anchorForSchool('__NONEXISTENT_SCHOOL__'), isNull);
  });
}
