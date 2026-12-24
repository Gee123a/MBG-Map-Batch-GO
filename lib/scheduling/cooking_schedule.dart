import 'dart:math' as math;

/// Parameter waktu untuk jadwal masak mundur. Semua dalam menit.
///
/// Nilai default adalah asumsi awal dan harus dikonfirmasi tim.
class CookingTimes {
  const CookingTimes({
    this.lateMarginMin = 10.0,
    this.loadingMin = 15.0,
    this.cookDurationMin = 60.0,
    this.maxFoodAgeMin = 240.0,
    this.kitchenPortionsPerHour = 1000.0,
  });

  /// Tiba harus paling lambat [lateMarginMin] menit sebelum jam sajian,
  /// sesuai aturan terlambat di fungsi biaya.
  final double lateMarginMin;

  /// Waktu memuat makanan ke kendaraan sebelum berangkat.
  final double loadingMin;

  /// Lama masak satu rute jika dihitung sendiri oleh [buildBackwardSchedule].
  /// Rencana satu dapur memakai [cookMinutesFor], lihat [applyKitchenQueue].
  final double cookDurationMin;

  /// Umur makanan maksimum sebelum dianggap tidak aman (sesuai BN, 240 menit).
  final double maxFoodAgeMin;

  /// Kapasitas masak seluruh dapur. Asumsi tim, tidak ada di proposal.
  final double kitchenPortionsPerHour;

  /// Lama dapur memasak [portions] porsi, dalam menit.
  double cookMinutesFor(int portions) => portions / kitchenPortionsPerHour * 60;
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

  /// Jadwal yang sama dengan jam masak lain. Jam berangkat dan tiba tetap,
  /// jadi makanan yang matang lebih awal menunggu di dapur dan lebih tua.
  RouteSchedule withCookWindow({
    required double startMin,
    required double finishMin,
    required double maxFoodAgeMin,
  }) {
    return RouteSchedule(
      cookStartMin: startMin,
      cookFinishMin: finishMin,
      departureMin: departureMin,
      stops: [
        for (final stop in stops)
          ScheduledStop(
            id: stop.id,
            arrivalMin: stop.arrivalMin,
            serveTimeMin: stop.serveTimeMin,
            foodAgeMin: stop.serveTimeMin - finishMin,
            isLate: stop.isLate,
            isUnsafe: stop.serveTimeMin - finishMin > maxFoodAgeMin,
          ),
      ],
    );
  }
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

/// Antrean satu dapur: rute dimasak bergantian, tidak pernah bersamaan.
///
/// [schedules] berisi jadwal ideal per rute dari [buildBackwardSchedule], dan
/// [portions] jumlah porsi tiap rute dengan urutan yang sama.
///
/// Dihitung mundur dari rute dengan batas selesai paling akhir. Tiap rute
/// selesai selambat mungkin: di batasnya sendiri, atau saat dapur harus mulai
/// memasak rute berikutnya. Rute kosong tidak memakai dapur.
List<RouteSchedule> applyKitchenQueue({
  required List<RouteSchedule> schedules,
  required List<int> portions,
  CookingTimes times = const CookingTimes(),
}) {
  if (portions.length != schedules.length) {
    throw ArgumentError(
      'portions (${portions.length}) harus sama panjang dengan schedules (${schedules.length})',
    );
  }
  if (!(times.kitchenPortionsPerHour > 0)) {
    throw ArgumentError.value(
      times.kitchenPortionsPerHour,
      'kitchenPortionsPerHour',
      'harus lebih besar dari 0',
    );
  }

  final order = [
    for (var v = 0; v < schedules.length; v++)
      if (schedules[v].cookFinishMin != null) v,
  ]..sort((a, b) {
      final byFinish =
          schedules[b].cookFinishMin!.compareTo(schedules[a].cookFinishMin!);
      // Batas sama: indeks lebih kecil dimasak lebih dulu, supaya hasil tetap.
      return byFinish != 0 ? byFinish : b.compareTo(a);
    });

  final queued = List<RouteSchedule>.of(schedules);
  var kitchenBusyFrom = double.infinity;
  for (final v in order) {
    final finish = math.min(schedules[v].cookFinishMin!, kitchenBusyFrom);
    final start = finish - times.cookMinutesFor(portions[v]);
    queued[v] = schedules[v].withCookWindow(
      startMin: start,
      finishMin: finish,
      maxFoodAgeMin: times.maxFoodAgeMin,
    );
    kitchenBusyFrom = start;
  }
  return queued;
}
