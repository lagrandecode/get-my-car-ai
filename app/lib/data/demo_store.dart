import 'package:get_my_car_ai/models/trip.dart';
import 'package:get_my_car_ai/models/vehicle.dart';
import 'package:get_my_car_ai/models/vehicle_alert.dart';

/// In-memory demo data until Firebase + tracker POST land.
class DemoStore {
  DemoStore._();

  static final vehicle = Vehicle(
    id: 'veh_demo_1',
    name: 'My Car',
    plate: 'ABC-1234',
    status: VehicleStatus.parked,
    lastLocation: const GeoPoint(latitude: 43.7256, longitude: -79.4522),
    address: 'Yorkdale Mall · Level P2',
    updatedAt: DateTime.now().subtract(const Duration(minutes: 12)),
    speedKmh: 0,
    batteryPercent: 86,
    trackerId: 'trk_waveshare_001',
  );

  static final trips = <Trip>[
    Trip(
      id: 'trip_1',
      title: 'Home → Yorkdale',
      startedAt: DateTime.now().subtract(const Duration(hours: 3, minutes: 40)),
      endedAt: DateTime.now().subtract(const Duration(hours: 3, minutes: 5)),
      distanceKm: 14.2,
      avgSpeedKmh: 38,
    ),
    Trip(
      id: 'trip_2',
      title: 'Office → Home',
      startedAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      endedAt: DateTime.now().subtract(const Duration(days: 1, hours: 1, minutes: 25)),
      distanceKm: 22.8,
      avgSpeedKmh: 46,
    ),
    Trip(
      id: 'trip_3',
      title: 'Weekend drive',
      startedAt: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
      endedAt: DateTime.now().subtract(const Duration(days: 3, hours: 3, minutes: 50)),
      distanceKm: 68.4,
      avgSpeedKmh: 72,
    ),
  ];

  static final alerts = <VehicleAlert>[
    VehicleAlert(
      id: 'al_1',
      kind: AlertKind.parking,
      title: 'Parked',
      body: 'You parked at Yorkdale Mall on Level P2.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    VehicleAlert(
      id: 'al_2',
      kind: AlertKind.battery,
      title: 'Tracker battery',
      body: 'Tracker battery is at 86%.',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      read: true,
    ),
    VehicleAlert(
      id: 'al_3',
      kind: AlertKind.info,
      title: 'Weekly summary',
      body: 'You drove 680 km this week.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      read: true,
    ),
  ];
}
