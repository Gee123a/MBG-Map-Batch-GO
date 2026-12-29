import 'dart:collection';
import 'dart:convert';

import 'package:flutter/services.dart';

const String kSppgShardDir = 'assets/data/sppg_by_province';
const String kSppgSummaryAssetPath =
    'assets/data/sppg_summary_by_province.json';
const String kGeocodedCrosscheckAssetPath =
    'assets/data/geocoded_crosscheck.json';

/// Returns the asset path for a single province shard (`01.json`..`38.json`).
String sppgProvinceShardPath(int provinceNo) {
  final padded = provinceNo.toString().padLeft(2, '0');
  return '$kSppgShardDir/$padded.json';
}

/// A single verified `(SPPG, school)` pair from a per-province shard.
class SppgPair {
  const SppgPair({
    required this.provinceNo,
    required this.province,
    required this.rowNo,
    required this.regencyCity,
    required this.sppg,
    required this.school,
    required this.notes,
    required this.sourceUrl,
    required this.caveatFlags,
    required this.sourceFile,
  });

  final int provinceNo;
  final String province;
  final int rowNo;
  final String regencyCity;
  final String sppg;
  final String school;
  final String notes;
  final String sourceUrl;
  final String caveatFlags;
  final String sourceFile;

  factory SppgPair.fromJson(Map<String, dynamic> json) {
    return SppgPair(
      provinceNo: json['province_no'] as int,
      province: json['province'] as String,
      rowNo: json['row_no'] as int,
      regencyCity: json['regency_city'] as String,
      sppg: json['sppg'] as String,
      school: json['school'] as String,
      notes: (json['notes'] as String?) ?? '',
      sourceUrl: (json['source_url'] as String?) ?? '',
      caveatFlags: (json['caveat_flags'] as String?) ?? '',
      sourceFile: (json['source_file'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'province_no': provinceNo,
      'province': province,
      'row_no': rowNo,
      'regency_city': regencyCity,
      'sppg': sppg,
      'school': school,
      'notes': notes,
      'source_url': sourceUrl,
      'caveat_flags': caveatFlags,
      'source_file': sourceFile,
    };
  }
}

/// Province-level coverage summary (`12 KB` total — safe for 2–3 GB RAM startup).
class SppgProvinceSummary {
  const SppgProvinceSummary({
    required this.provinceNo,
    required this.province,
    required this.pairs,
    required this.distinctKitchenLabels,
    required this.regenciesWithNamedPairs,
    required this.uniqueSourceUrls,
    required this.flagDagger,
    required this.flagDoubleDagger,
    required this.flagSection,
    required this.target100Met,
  });

  final int provinceNo;
  final String province;
  final int pairs;
  final int distinctKitchenLabels;
  final int regenciesWithNamedPairs;
  final int uniqueSourceUrls;
  final int flagDagger;
  final int flagDoubleDagger;
  final int flagSection;
  final bool target100Met;

  factory SppgProvinceSummary.fromJson(Map<String, dynamic> json) {
    return SppgProvinceSummary(
      provinceNo: json['province_no'] as int,
      province: json['province'] as String,
      pairs: json['pairs'] as int,
      distinctKitchenLabels: json['distinct_kitchen_labels'] as int,
      regenciesWithNamedPairs: json['regencies_with_named_pairs'] as int,
      uniqueSourceUrls: json['unique_source_urls'] as int,
      flagDagger: (json['flag_dagger'] as int?) ?? 0,
      flagDoubleDagger: (json['flag_ddagger'] as int?) ?? 0,
      flagSection: (json['flag_section'] as int?) ?? 0,
      target100Met: (json['target_100_met'] as bool?) ?? false,
    );
  }
}

/// Dual-source geocoded anchor record from `geocoded_crosscheck.json`.
///
/// Only verified anchors carry coordinates; un-geocoded rows remain `null`
/// rather than fabricating placeholder coordinates.
class GeocodedAnchor {
  const GeocodedAnchor({
    required this.group,
    required this.name,
    required this.query,
    required this.agreementStatus,
    this.id,
    this.provinceNo,
    this.province,
    this.regencyCity,
    this.sppg,
    this.sourceUrl,
    this.appLat,
    this.appLng,
    this.nominatimLat,
    this.nominatimLng,
    this.nominatimLabel = '',
    this.photonLat,
    this.photonLng,
    this.photonLabel = '',
    this.diffNomVsPhoKm,
    this.diffAppVsNomKm,
    this.diffAppVsPhoKm,
  });

  final String group;
  final String? id;
  final int? provinceNo;
  final String? province;
  final String? regencyCity;
  final String? sppg;
  final String name;
  final String? sourceUrl;
  final String query;
  final double? appLat;
  final double? appLng;
  final double? nominatimLat;
  final double? nominatimLng;
  final String nominatimLabel;
  final double? photonLat;
  final double? photonLng;
  final String photonLabel;
  final double? diffNomVsPhoKm;
  final double? diffAppVsNomKm;
  final double? diffAppVsPhoKm;
  final String agreementStatus;

  bool get isAppAnchor => group == 'app_anchor_surabaya';

  /// Best available verified latitude: app (Kemendikdasmen-checked) first,
  /// then Nominatim, then Photon.
  double? get bestLat => appLat ?? nominatimLat ?? photonLat;

  /// Best available verified longitude: app (Kemendikdasmen-checked) first,
  /// then Nominatim, then Photon.
  double? get bestLng => appLng ?? nominatimLng ?? photonLng;

  bool get hasCoordinates => bestLat != null && bestLng != null;

  bool get needsManualCheck =>
      agreementStatus == 'DISAGREE_GT_5KM' ||
      agreementStatus == 'SINGLE_SOURCE';

  factory GeocodedAnchor.fromJson(Map<String, dynamic> json) {
    final name =
        (json['name'] as String?) ?? (json['school'] as String?) ?? '';
    return GeocodedAnchor(
      group: (json['group'] as String?) ?? '',
      id: json['id'] as String?,
      provinceNo: json['province_no'] as int?,
      province: json['province'] as String?,
      regencyCity: json['regency_city'] as String?,
      sppg: json['sppg'] as String?,
      name: name,
      sourceUrl: json['source_url'] as String?,
      query: (json['query'] as String?) ?? '',
      appLat: (json['app_lat'] as num?)?.toDouble(),
      appLng: (json['app_lng'] as num?)?.toDouble(),
      nominatimLat: (json['nominatim_lat'] as num?)?.toDouble(),
      nominatimLng: (json['nominatim_lng'] as num?)?.toDouble(),
      nominatimLabel: (json['nominatim_label'] as String?) ?? '',
      photonLat: (json['photon_lat'] as num?)?.toDouble(),
      photonLng: (json['photon_lng'] as num?)?.toDouble(),
      photonLabel: (json['photon_label'] as String?) ?? '',
      diffNomVsPhoKm: (json['diff_nom_vs_pho_km'] as num?)?.toDouble(),
      diffAppVsNomKm: (json['diff_app_vs_nom_km'] as num?)?.toDouble(),
      diffAppVsPhoKm: (json['diff_app_vs_pho_km'] as num?)?.toDouble(),
      agreementStatus: (json['agreement_status'] as String?) ?? 'UNRESOLVED',
    );
  }
}

/// Verified recipient schools grouped under one `(province, regency, SPPG)` kitchen.
class SppgKitchenGroup {
  const SppgKitchenGroup({
    required this.provinceNo,
    required this.province,
    required this.regencyCity,
    required this.sppg,
    required this.pairs,
    required this.anchoredCount,
  });

  final int provinceNo;
  final String province;
  final String regencyCity;
  final String sppg;
  final List<SppgPair> pairs;
  final int anchoredCount;

  int get schoolCount => pairs.length;
  bool get hasAnyAnchor => anchoredCount > 0;
  bool get allSchoolsAnchored =>
      anchoredCount == pairs.length && pairs.isNotEmpty;
}

/// Indexed single-province slice loaded lazily from `assets/data/sppg_by_province/`.
///
/// Pre-indexes regencies and kitchens once on load so dropdown/list lookups are `O(1)`
/// without scanning all 7,971 pairs or holding unused provinces in RAM.
class SppgProvinceIndex {
  SppgProvinceIndex._({
    required this.provinceNo,
    required this.province,
    required this.pairs,
    required this.regencies,
    required Map<String, List<SppgKitchenGroup>> kitchensByRegencyKey,
  }) : _kitchensByRegencyKey = kitchensByRegencyKey;

  final int provinceNo;
  final String province;
  final List<SppgPair> pairs;
  final List<String> regencies;
  final Map<String, List<SppgKitchenGroup>> _kitchensByRegencyKey;

  int get pairCount => pairs.length;

  /// `O(1)` lookup of kitchens inside a specific regency/city.
  List<SppgKitchenGroup> kitchensInRegency(String regencyCity) {
    return _kitchensByRegencyKey[regencyCity.trim().toLowerCase()] ?? const [];
  }

  /// All kitchens in this loaded province shard.
  List<SppgKitchenGroup> get allKitchens {
    return [
      for (final reg in regencies)
        ...(_kitchensByRegencyKey[reg.toLowerCase()] ?? const []),
    ];
  }

  factory SppgProvinceIndex.fromRawJson({
    required String shardJson,
    required GeocodedAnchor? Function(String schoolName) anchorLookup,
  }) {
    final root = jsonDecode(shardJson) as Map<String, dynamic>;
    final provinceNo = root['province_no'] as int;
    final province = root['province'] as String;
    final pairs = (root['pairs'] as List<dynamic>)
        .map((e) => SppgPair.fromJson(e as Map<String, dynamic>))
        .toList();

    final grouped = <String, Map<String, List<SppgPair>>>{};
    final regencyDisplay = <String, String>{};
    for (final p in pairs) {
      final rKey = p.regencyCity.trim().toLowerCase();
      regencyDisplay.putIfAbsent(rKey, () => p.regencyCity);
      final byKitchen = grouped.putIfAbsent(rKey, () => {});
      byKitchen.putIfAbsent(p.sppg, () => []).add(p);
    }

    final sortedKeys = regencyDisplay.keys.toList()
      ..sort((a, b) => regencyDisplay[a]!.compareTo(regencyDisplay[b]!));
    final kitchensByRegencyKey = <String, List<SppgKitchenGroup>>{};

    for (final rKey in sortedKeys) {
      final groups = grouped[rKey]!.entries.map((entry) {
        final first = entry.value.first;
        final anchored = entry.value
            .where((p) => anchorLookup(p.school)?.hasCoordinates ?? false)
            .length;
        return SppgKitchenGroup(
          provinceNo: provinceNo,
          province: province,
          regencyCity: first.regencyCity,
          sppg: entry.key,
          pairs: List.unmodifiable(entry.value),
          anchoredCount: anchored,
        );
      }).toList()
        ..sort((a, b) {
          final byAnchor = b.anchoredCount.compareTo(a.anchoredCount);
          if (byAnchor != 0) return byAnchor;
          final byCount = b.schoolCount.compareTo(a.schoolCount);
          if (byCount != 0) return byCount;
          return a.sppg.compareTo(b.sppg);
        });
      kitchensByRegencyKey[rKey] = List.unmodifiable(groups);
    }

    return SppgProvinceIndex._(
      provinceNo: provinceNo,
      province: province,
      pairs: List.unmodifiable(pairs),
      regencies: List.unmodifiable(sortedKeys.map((k) => regencyDisplay[k]!)),
      kitchensByRegencyKey: kitchensByRegencyKey,
    );
  }
}

/// Low-RAM, lazy-loading catalog for the 38-province SPPG dataset.
///
/// Designed for 2–3 GB RAM Android devices:
/// - [loadIndex] loads only the `12 KB` province summary and `35 KB` anchor file.
/// - [loadProvince] loads one minified per-province shard at a time and caches
///   at most [maxCachedProvinces] (default `1`), evicting the oldest entry.
class SppgCatalog {
  SppgCatalog({
    required this.generatedAtUtc,
    required this.totalProvinces,
    required this.totalPairs,
    required this.provincesMet100,
    required List<SppgProvinceSummary> provinceSummaries,
    required List<GeocodedAnchor> appAnchors,
    required List<GeocodedAnchor> provinceAnchors,
    this.maxCachedProvinces = 1,
  }) : provinceSummaries = List.unmodifiable(provinceSummaries),
       appAnchors = List.unmodifiable(appAnchors),
       provinceAnchors = List.unmodifiable(provinceAnchors) {
    for (final s in this.provinceSummaries) {
      _summaryByNo[s.provinceNo] = s;
    }
    for (final anchor in [...this.appAnchors, ...this.provinceAnchors]) {
      _anchorsByNormalizedName.putIfAbsent(
        _normalize(anchor.name),
        () => anchor,
      );
    }
  }

  final String generatedAtUtc;
  final int totalProvinces;
  final int totalPairs;
  final int provincesMet100;
  final List<SppgProvinceSummary> provinceSummaries;
  final List<GeocodedAnchor> appAnchors;
  final List<GeocodedAnchor> provinceAnchors;
  final int maxCachedProvinces;

  final Map<int, SppgProvinceSummary> _summaryByNo = {};
  final Map<String, GeocodedAnchor> _anchorsByNormalizedName = {};
  final LinkedHashMap<int, SppgProvinceIndex> _shardCache = LinkedHashMap();

  /// Number of province shards currently retained in RAM.
  int get cachedProvinceCount => _shardCache.length;

  /// All cross-checked anchors combined (7 app anchors + 38 province anchors).
  List<GeocodedAnchor> get allAnchors =>
      List.unmodifiable([...appAnchors, ...provinceAnchors]);

  /// `O(1)` lookup of a province summary by number (`1..38`).
  SppgProvinceSummary? summaryFor(int provinceNo) => _summaryByNo[provinceNo];

  /// `O(1)` lookup of a cross-checked anchor for [schoolName], or `null`.
  GeocodedAnchor? anchorForSchool(String schoolName) {
    return _anchorsByNormalizedName[_normalize(schoolName)];
  }

  /// Parses the lightweight summary + anchor files (zero province shards loaded).
  factory SppgCatalog.fromIndexJson({
    required String summaryJson,
    required String crosscheckJson,
    int maxCachedProvinces = 1,
  }) {
    final summaryRoot = jsonDecode(summaryJson) as Map<String, dynamic>;
    final crossRoot = jsonDecode(crosscheckJson) as Map<String, dynamic>;

    final summaries = (summaryRoot['provinces'] as List<dynamic>)
        .map((e) => SppgProvinceSummary.fromJson(e as Map<String, dynamic>))
        .toList();
    final appAnchors = (crossRoot['app_anchor_checks'] as List<dynamic>)
        .map((e) => GeocodedAnchor.fromJson(e as Map<String, dynamic>))
        .toList();
    final provinceAnchors =
        (crossRoot['province_anchor_checks'] as List<dynamic>)
            .map((e) => GeocodedAnchor.fromJson(e as Map<String, dynamic>))
            .toList();

    return SppgCatalog(
      generatedAtUtc: (summaryRoot['generated_at_utc'] as String?) ?? '',
      totalProvinces:
          (summaryRoot['total_provinces'] as int?) ?? summaries.length,
      totalPairs: (summaryRoot['total_pairs'] as int?) ?? 0,
      provincesMet100: (summaryRoot['provinces_met_100'] as int?) ?? 0,
      provinceSummaries: summaries,
      appAnchors: appAnchors,
      provinceAnchors: provinceAnchors,
      maxCachedProvinces: maxCachedProvinces,
    );
  }

  /// Loads only the `12 KB` summary and `35 KB` anchor file at startup.
  static Future<SppgCatalog> loadIndex({
    AssetBundle? bundle,
    int maxCachedProvinces = 1,
  }) async {
    final source = bundle ?? rootBundle;
    final results = await Future.wait([
      source.loadString(kSppgSummaryAssetPath),
      source.loadString(kGeocodedCrosscheckAssetPath),
    ]);
    return SppgCatalog.fromIndexJson(
      summaryJson: results[0],
      crosscheckJson: results[1],
      maxCachedProvinces: maxCachedProvinces,
    );
  }

  /// Parses and caches a single province shard JSON string, evicting older shards
  /// so RAM stays bounded to [maxCachedProvinces].
  SppgProvinceIndex cacheProvinceFromJson(String shardJson) {
    final index = SppgProvinceIndex.fromRawJson(
      shardJson: shardJson,
      anchorLookup: anchorForSchool,
    );
    _shardCache.remove(index.provinceNo);
    while (maxCachedProvinces > 0 && _shardCache.length >= maxCachedProvinces) {
      _shardCache.remove(_shardCache.keys.first);
    }
    if (maxCachedProvinces > 0) {
      _shardCache[index.provinceNo] = index;
    }
    return index;
  }

  /// Lazily loads only one province shard from `assets/data/sppg_by_province/`.
  Future<SppgProvinceIndex> loadProvince(
    int provinceNo, {
    AssetBundle? bundle,
  }) async {
    final cached = _shardCache.remove(provinceNo);
    if (cached != null) {
      _shardCache[provinceNo] = cached;
      return cached;
    }
    final source = bundle ?? rootBundle;
    final raw = await source.loadString(sppgProvinceShardPath(provinceNo));
    return cacheProvinceFromJson(raw);
  }

  /// Releases cached province shards immediately to free RAM.
  void clearCache() => _shardCache.clear();

  static String _normalize(String raw) {
    return raw.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}
