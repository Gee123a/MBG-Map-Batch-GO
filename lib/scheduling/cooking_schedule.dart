/// Parameter waktu untuk jadwal masak mundur. Semua dalam menit.
///
/// Nilai default adalah asumsi awal dan harus dikonfirmasi tim.
class CookingTimes {
  const CookingTimes({
    this.lateMarginMin = 10.0,
    this.loadingMin = 15.0,
    this.cookDurationMin = 60.0,
    this.maxFoodAgeMin = 240.0,
  });

  /// Tiba harus paling lambat [lateMarginMin] menit sebelum jam sajian,
  /// sesuai aturan terlambat di fungsi biaya.
  final double lateMarginMin;

  /// Waktu memuat makanan ke kendaraan sebelum berangkat.
  final double loadingMin;

  /// Lama memasak satu batch sebelum makanan selesai.
  final double cookDurationMin;

  /// Umur makanan maksimum sebelum dianggap tidak aman (sesuai BN, 240 menit).
  final double maxFoodAgeMin;
}

/// Pemberhentian dalam satu rute, dalam urutan kunjungan.
class ScheduleStop {
  const ScheduleStop({
    required this.id,
    required this.serveTimeMin,
  });

  final String id;

  /// Jam sajian yang dijadwalkan, dalam menit dari tengah malam.
  final double serveTimeMin;
}

class ScheduledStop {
  const ScheduledStop({
    required this.id,
    required this.arrivalMin,
    required this.serveTimeMin,
    required this.foodAgeMin,
    required this.isLate,
    required this.isUnsafe,
  });

  final String id;
  final double arrivalMin;
  final double serveTimeMin;

  /// Menit dari selesai masak ([RouteSchedule.cookFinishMin]) sampai jam
  /// sajian ([serveTimeMin]). Sudah mencakup waktu muat, perjalanan, dan
  /// waktu tunggu jika tiba lebih awal. Titik ukurnya adalah jam sajian,
  /// bukan jam tiba.
  final double foodAgeMin;
  final bool isLate;
  final bool isUnsafe;
}

class RouteSchedule {
  const RouteSchedule({
    required this.cookStartMin,
    required this.cookFinishMin,
    required this.departureMin,
    required this.stops,
  });

  /// Null jika rute kosong.
  final double? cookStartMin;
  final double? cookFinishMin;
  final double? departureMin;
  final List<ScheduledStop> stops;
}

/// Hitung jadwal satu rute mundur dari jam sajian.
///
/// [legMinutes] berisi waktu tempuh per ruas, panjangnya sama dengan [stops]:
/// ruas pertama dari dapur ke pemberhentian pertama, lalu antar pemberhentian.
///
/// Keberangkatan dipilih paling lambat yang masih membuat semua pemberhentian
/// tiba tepat pada batas terlambat. Masak selesai dan mulai dihitung mundur
/// dari keberangkatan itu.
RouteSchedule buildBackwardSchedule({
  required List<ScheduleStop> stops,
  required List<double> legMinutes,
  CookingTimes times = const CookingTimes(),
}) {
  if (legMinutes.length != stops.length) {
    throw ArgumentError(
      'legMinutes (${legMinutes.length}) harus sama panjang dengan stops (${stops.length})',
    );
  }
  if (stops.isEmpty) {
    return const RouteSchedule(
      cookStartMin: null,
      cookFinishMin: null,
      departureMin: null,
      stops: [],
    );
  }

  // Jarak kumulatif dari dapur ke tiap pemberhentian.
  final cumulative = <double>[];
  var running = 0.0;
  for (final leg in legMinutes) {
    running += leg;
    cumulative.add(running);
  }

  // Keberangkatan paling lambat yang masih memenuhi semua jam sajian.
  var departure = double.infinity;
  for (var k = 0; k < stops.length; k++) {
    final latest =
        stops[k].serveTimeMin - times.lateMarginMin - cumulative[k];
    if (latest < departure) departure = latest;
  }

  final cookFinish = departure - times.loadingMin;
  final cookStart = cookFinish - times.cookDurationMin;

  final scheduled = <ScheduledStop>[];
  for (var k = 0; k < stops.length; k++) {
    final stop = stops[k];
    final arrival = departure + cumulative[k];
    final foodAge = stop.serveTimeMin - cookFinish;
    scheduled.add(
      ScheduledStop(
        id: stop.id,
        arrivalMin: arrival,
        serveTimeMin: stop.serveTimeMin,
        foodAgeMin: foodAge,
        isLate: arrival > stop.serveTimeMin - times.lateMarginMin,
        isUnsafe: foodAge > times.maxFoodAgeMin,
      ),
    );
  }

  return RouteSchedule(
    cookStartMin: cookStart,
    cookFinishMin: cookFinish,
    departureMin: departure,
    stops: scheduled,
  );
}
