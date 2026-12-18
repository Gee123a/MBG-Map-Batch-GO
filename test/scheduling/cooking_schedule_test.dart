import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

void main() {
  test('empty route has no schedule', () {
    final s = buildBackwardSchedule(stops: const [], legMinutes: const []);
    expect(s.departureMin, isNull);
    expect(s.cookFinishMin, isNull);
    expect(s.stops, isEmpty);
  });

  test('schedules backward from the tightest serve time', () {
    // Dapur -> A (20 menit) -> B (10 menit).
    // Batas tiba A: 600 - 10 - 20 = 570. Batas tiba B: 630 - 10 - 30 = 590.
    // Keberangkatan = 570, masak selesai = 555, masak mulai = 495.
    final s = buildBackwardSchedule(
      stops: const [
        ScheduleStop(id: 'A', serveTimeMin: 600),
        ScheduleStop(id: 'B', serveTimeMin: 630),
      ],
      legMinutes: const [20, 10],
    );

    expect(s.departureMin, 570);
    expect(s.cookFinishMin, 555);
    expect(s.cookStartMin, 495);

    expect(s.stops[0].arrivalMin, 590);
    expect(s.stops[1].arrivalMin, 600);
    expect(s.stops[0].foodAgeMin, 45);
    expect(s.stops[1].foodAgeMin, 75);
    expect(s.stops.every((st) => !st.isLate && !st.isUnsafe), isTrue);
  });

  test('flags a stop unsafe when food age exceeds 240 minutes', () {
    // A dilayani 100, B dilayani 400 setelah 300 menit perjalanan.
    // Keberangkatan = min(100-10-0, 400-10-300) = 90, masak selesai = 75.
    // Umur makanan di B = 400 - 75 = 325 > 240.
    final s = buildBackwardSchedule(
      stops: const [
        ScheduleStop(id: 'A', serveTimeMin: 100),
        ScheduleStop(id: 'B', serveTimeMin: 400),
      ],
      legMinutes: const [0, 300],
    );

    expect(s.cookFinishMin, 75);
    expect(s.stops[0].isUnsafe, isFalse);
    expect(s.stops[1].foodAgeMin, 325);
    expect(s.stops[1].isUnsafe, isTrue);
  });

  test('throws when leg count does not match stop count', () {
    expect(
      () => buildBackwardSchedule(
        stops: const [ScheduleStop(id: 'A', serveTimeMin: 600)],
        legMinutes: const [10, 10],
      ),
      throwsArgumentError,
    );
  });
}
