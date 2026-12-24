import 'package:flutter_test/flutter_test.dart';
import 'package:mbg_map_batch_go/scheduling/scheduling.dart';

/// Rute satu sekolah: masak idealnya selesai di [serve] - 10 - 0 - 15.
RouteSchedule _route(String id, double serve) => buildBackwardSchedule(
      stops: [ScheduleStop(id: id, serveTimeMin: serve)],
      legMinutes: const [0],
    );

void main() {
  test('routes with the same deadline are cooked one after another', () {
    // Batas selesai keduanya 575. 500 porsi = 30 menit, 1000 porsi = 60 menit.
    final ideal = [_route('A', 600), _route('B', 600)];
    final q = applyKitchenQueue(schedules: ideal, portions: const [500, 1000]);

    expect([q[1].cookStartMin, q[1].cookFinishMin], [515, 575]);
    expect([q[0].cookStartMin, q[0].cookFinishMin], [485, 515]);
    // Berangkat dan tiba tetap, makanan A menunggu 60 menit lebih lama.
    expect(q[0].departureMin, ideal[0].departureMin);
    expect(q[0].stops.single.arrivalMin, ideal[0].stops.single.arrivalMin);
    expect(q[0].stops.single.foodAgeMin, 85);
    expect(q[1].stops.single.foodAgeMin, 25);
  });

  test('routes that do not overlap keep their ideal finish', () {
    final q = applyKitchenQueue(
      schedules: [_route('siang', 840), _route('pagi', 540)],
      portions: const [1000, 1000],
    );
    expect(q[0].cookFinishMin, 815);
    expect(q[1].cookFinishMin, 515);
  });

  test('waiting in the queue can make food unsafe', () {
    // B memakai dapur 240 menit, jadi A matang 240 menit lebih awal.
    final q = applyKitchenQueue(
      schedules: [_route('A', 600), _route('B', 600)],
      portions: const [100, 4000],
    );
    expect(q[0].stops.single.foodAgeMin, 265);
    expect(q[0].stops.single.isUnsafe, isTrue);
    expect(q[1].stops.single.isUnsafe, isFalse);
  });

  test('empty routes do not use the kitchen', () {
    final empty = buildBackwardSchedule(stops: const [], legMinutes: const []);
    final q = applyKitchenQueue(
      schedules: [empty, _route('A', 600)],
      portions: const [0, 500],
    );
    expect(q[0].cookFinishMin, isNull);
    expect(q[1].cookFinishMin, 575);
  });

  test('rejects mismatched portions and a kitchen without capacity', () {
    expect(
      () => applyKitchenQueue(schedules: [_route('A', 600)], portions: const []),
      throwsArgumentError,
    );
    expect(
      () => applyKitchenQueue(
        schedules: [_route('A', 600)],
        portions: const [100],
        times: const CookingTimes(kitchenPortionsPerHour: 0),
      ),
      throwsArgumentError,
    );
  });
}
