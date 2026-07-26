enum VehicleStatus { parked, moving, offline, alert }

class GeoPoint {
  const GeoPoint({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  String get shortLabel =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';
}

class Vehicle {
  const Vehicle({
    required this.id,
    required this.name,
    required this.plate,
    required this.status,
    required this.lastLocation,
    required this.updatedAt,
    this.address,
    this.speedKmh = 0,
    this.batteryPercent = 100,
    this.trackerId,
  });

  final String id;
  final String name;
  final String plate;
  final VehicleStatus status;
  final GeoPoint lastLocation;
  final DateTime updatedAt;
  final String? address;
  final double speedKmh;
  final int batteryPercent;
  final String? trackerId;

  bool get isLive => status == VehicleStatus.moving;
}
