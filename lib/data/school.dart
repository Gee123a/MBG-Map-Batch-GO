/// Data model for a school (or depot) in the MBG delivery network.
class School {
  const School({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.portionCount,
    required this.serveTimeMin,
    required this.isSynthetic,
  });

  /// Unique identifier (e.g. `'depot'` for SPPG kitchen, or school ID).
  final String id;
  final String name;
  final double lat;
  final double lng;

  /// Number of meal portions required (`0` for depot).
  final int portionCount;

  /// Target serve time in minutes from midnight (e.g. `12 * 60 = 720` for 12:00).
  final int serveTimeMin;

  /// Must be `true` for generated synthetic schools, `false` for real schools.
  final bool isSynthetic;

  factory School.fromJson(Map<String, dynamic> json) {
    return School(
      id: json['id'] as String,
      name: json['name'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      portionCount: (json['portion_count'] as num).toInt(),
      serveTimeMin: (json['serve_time_min'] as num).toInt(),
      isSynthetic: json['is_synthetic'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'lat': lat,
      'lng': lng,
      'portion_count': portionCount,
      'serve_time_min': serveTimeMin,
      'is_synthetic': isSynthetic,
    };
  }
}
