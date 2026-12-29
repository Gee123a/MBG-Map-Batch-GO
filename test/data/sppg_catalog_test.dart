import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/data/data.dart';

void main() {
  late SppgCatalog catalog;

  setUp(() {
    catalog = SppgCatalog.fromIndexJson(
      summaryJson: File(kSppgSummaryAssetPath).readAsStringSync(),
      crosscheckJson: File(kGeocodedCrosscheckAssetPath).readAsStringSync(),
      maxCachedProvinces: 1,
    );
  });

  test('startup index loads zero province shards and has 38 summaries', () {
    expect(catalog.totalProvinces, 38);
    expect(catalog.provinceSummaries.length, 38);
    expect(catalog.totalPairs, 7971);
    expect(catalog.provincesMet100, 30);
    expect(catalog.allAnchors.length, 45);
    expect(catalog.cachedProvinceCount, 0);
  });

  test('loads one province shard at a time and evicts previous shard', () {
    final aceh = catalog.cacheProvinceFromJson(
      File(sppgProvinceShardPath(1)).readAsStringSync(),
    );
    expect(aceh.pairCount, 386);
    expect(aceh.regencies, isNotEmpty);
    expect(catalog.cachedProvinceCount, 1);

    final firstRegency = aceh.regencies.first;
    expect(aceh.kitchensInRegency(firstRegency), isNotEmpty);

    // Loading a second province evicts Aceh to stay within 2–3 GB RAM budget.
    final jatim = catalog.cacheProvinceFromJson(
      File(sppgProvinceShardPath(15)).readAsStringSync(),
    );
    expect(jatim.pairCount, greaterThan(0));
    expect(catalog.cachedProvinceCount, 1);

    final anchor = catalog.anchorForSchool('SMAN 10 Surabaya');
    expect(anchor, isNotNull);
    expect(anchor!.hasCoordinates, isTrue);
    expect(catalog.anchorForSchool('__NONEXISTENT_SCHOOL__'), isNull);
  });

  test('all 38 per-province shards sum to exactly 7,971 pairs', () {
    var total = 0;
    for (var pno = 1; pno <= 38; pno++) {
      final shard = File(sppgProvinceShardPath(pno));
      expect(shard.existsSync(), isTrue, reason: 'Missing ${shard.path}');
      final idx = catalog.cacheProvinceFromJson(shard.readAsStringSync());
      total += idx.pairCount;
    }
    expect(total, 7971);
    expect(catalog.cachedProvinceCount, 1);
  });
}
