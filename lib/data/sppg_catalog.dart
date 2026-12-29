import 'dart:convert';

import 'package:flutter/services.dart';

const String kSppgPairsAssetPath = 'assets/data/sppg_pairs_all.json';
const String kSppgSummaryAssetPath =
    'assets/data/sppg_summary_by_province.json';
const String kGeocodedCrosscheckAssetPath =
    'assets/data/geocoded_crosscheck.json';

/// A single verified `(SPPG, school)` pair from the 38-province sweep.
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

/// Province-level coverage summary matching `INDEX.md`.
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

/// All verified recipient schools grouped under one `(province, regency, SPPG)` kitchen.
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

  /// Number of recipient schools in this kitchen with a cross-checked coordinate anchor.
  final int anchoredCount;

  int get schoolCount => pairs.length;
  bool get hasAnyAnchor => anchoredCount > 0;
  bool get allSchoolsAnchored => anchoredCount == pairs.length && pairs.isNotEmpty;
}

/// In-memory index of all 7,971 verified SPPG↔school pairs, 38 province
/// summaries, and 45 cross-checked geocoded anchor points.
class SppgCatalog {
  SppgCatalog({
    required this.generatedAtUtc,
    required this.sourceBranch,
    required this.totalProvinces,
    required this.totalPairs,
    required this.uniqueSourceUrls,
    required this.provincesMet100,
    required List<SppgPair> pairs,
    required List<SppgProvinceSummary> provinceSummaries,
    required List<GeocodedAnchor> appAnchors,
    required List<GeocodedAnchor> provinceAnchors,
  }) : pairs = List.unmodifiable(pairs),
       provinceSummaries = List.unmodifiable(provinceSummaries),
       appAnchors = List.unmodifiable(appAnchors),
       provinceAnchors = List.unmodifiable(provinceAnchors) {
    for (final anchor in [...this.appAnchors, ...this.provinceAnchors]) {
      _anchorsByNormalizedName.putIfAbsent(
        _normalize(anchor.name),
        () => anchor,
      );
    }
  }

  final String generatedAtUtc;
  final String sourceBranch;
  final int totalProvinces;
  final int totalPairs;
  final int uniqueSourceUrls;
  final int provincesMet100;
  final List<SppgPair> pairs;
  final List<SppgProvinceSummary> provinceSummaries;
  final List<GeocodedAnchor> appAnchors;
  final List<GeocodedAnchor> provinceAnchors;
  final Map<String, GeocodedAnchor> _anchorsByNormalizedName = {};

  /// All cross-checked anchors combined (7 app anchors + 38 province anchors).
  List<GeocodedAnchor> get allAnchors =>
      List.unmodifiable([...appAnchors, ...provinceAnchors]);

  /// Parses the three raw JSON asset strings into a typed [SppgCatalog].
  factory SppgCatalog.fromRawJson({
    required String pairsJson,
    required String summaryJson,
    required String crosscheckJson,
  }) {
    final pairsRoot = jsonDecode(pairsJson) as Map<String, dynamic>;
    final summaryRoot = jsonDecode(summaryJson) as Map<String, dynamic>;
    final crossRoot = jsonDecode(crosscheckJson) as Map<String, dynamic>;

    final pairsList = (pairsRoot['pairs'] as List<dynamic>)
        .map((e) => SppgPair.fromJson(e as Map<String, dynamic>))
        .toList();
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
      generatedAtUtc: (pairsRoot['generated_at_utc'] as String?) ?? '',
      sourceBranch: (pairsRoot['source_branch'] as String?) ?? '',
      totalProvinces:
          (pairsRoot['total_provinces'] as int?) ?? summaries.length,
      totalPairs: (pairsRoot['total_pairs'] as int?) ?? pairsList.length,
      uniqueSourceUrls: (pairsRoot['unique_source_urls'] as int?) ?? 0,
      provincesMet100: (summaryRoot['provinces_met_100'] as int?) ?? 0,
      pairs: pairsList,
      provinceSummaries: summaries,
      appAnchors: appAnchors,
      provinceAnchors: provinceAnchors,
    );
  }

  /// Loads the bundled 38-province catalog from `assets/data/`.
  static Future<SppgCatalog> load({AssetBundle? bundle}) async {
    final source = bundle ?? rootBundle;
    final results = await Future.wait([
      source.loadString(kSppgPairsAssetPath),
      source.loadString(kSppgSummaryAssetPath),
      source.loadString(kGeocodedCrosscheckAssetPath),
    ]);
    return SppgCatalog.fromRawJson(
      pairsJson: results[0],
      summaryJson: results[1],
      crosscheckJson: results[2],
    );
  }

  /// Distinct sorted regency/city names for a given province number.
  List<String> regenciesInProvince(int provinceNo) {
    final set = <String>{
      for (final p in pairs)
        if (p.provinceNo == provinceNo && p.regencyCity.isNotEmpty)
          p.regencyCity,
    };
    final list = set.toList()..sort();
    return list;
  }

  /// Returns all pairs for [provinceNo], optionally filtered by [regencyCity].
  List<SppgPair> pairsInProvince(int provinceNo, {String? regencyCity}) {
    final targetRegency = regencyCity?.trim().toLowerCase();
    return pairs.where((p) {
      if (p.provinceNo != provinceNo) return false;
      if (targetRegency != null && targetRegency.isNotEmpty) {
        return p.regencyCity.toLowerCase() == targetRegency;
      }
      return true;
    }).toList();
  }

  /// Groups pairs by `(provinceNo, regencyCity, sppg)` kitchen label.
  List<SppgKitchenGroup> kitchens({
    int? provinceNo,
    String? regencyCity,
    String? query,
  }) {
    final normalizedQuery = query?.trim().toLowerCase();
    final filtered = pairs.where((p) {
      if (provinceNo != null && p.provinceNo != provinceNo) return false;
      if (regencyCity != null &&
          regencyCity.trim().isNotEmpty &&
          p.regencyCity.toLowerCase() != regencyCity.trim().toLowerCase()) {
        return false;
      }
      if (normalizedQuery != null && normalizedQuery.isNotEmpty) {
        return p.province.toLowerCase().contains(normalizedQuery) ||
            p.regencyCity.toLowerCase().contains(normalizedQuery) ||
            p.sppg.toLowerCase().contains(normalizedQuery) ||
            p.school.toLowerCase().contains(normalizedQuery);
      }
      return true;
    });

    final grouped = <String, List<SppgPair>>{};
    for (final p in filtered) {
      final key = '${p.provinceNo}|${p.regencyCity}|${p.sppg}';
      grouped.putIfAbsent(key, () => []).add(p);
    }

    final result = grouped.values.map((groupPairs) {
      final first = groupPairs.first;
      final anchored = groupPairs
          .where((p) => anchorForSchool(p.school)?.hasCoordinates ?? false)
          .length;
      return SppgKitchenGroup(
        provinceNo: first.provinceNo,
        province: first.province,
        regencyCity: first.regencyCity,
        sppg: first.sppg,
        pairs: List.unmodifiable(groupPairs),
        anchoredCount: anchored,
      );
    }).toList();

    result.sort((a, b) {
      final byAnchor = b.anchoredCount.compareTo(a.anchoredCount);
      if (byAnchor != 0) return byAnchor;
      final byCount = b.schoolCount.compareTo(a.schoolCount);
      if (byCount != 0) return byCount;
      return a.sppg.compareTo(b.sppg);
    });
    return result;
  }

  /// Case-insensitive substring search across province, regency, SPPG, and school.
  List<SppgPair> search(String query, {int? limit}) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      return limit == null ? pairs : pairs.take(limit).toList();
    }
    final hits = <SppgPair>[];
    for (final p in pairs) {
      if (p.province.toLowerCase().contains(q) ||
          p.regencyCity.toLowerCase().contains(q) ||
          p.sppg.toLowerCase().contains(q) ||
          p.school.toLowerCase().contains(q)) {
        hits.add(p);
        if (limit != null && hits.length >= limit) break;
      }
    }
    return hits;
  }

  /// Looks up a cross-checked [GeocodedAnchor] for [schoolName], returning `null`
  /// if no verified coordinate anchor exists yet.
  GeocodedAnchor? anchorForSchool(String schoolName) {
    return _anchorsByNormalizedName[_normalize(schoolName)];
  }

  static String _normalize(String raw) {
    return raw.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}
