enum AlertKind { theft, tow, battery, parking, geofence, info }

class VehicleAlert {
  const VehicleAlert({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.createdAt,
    this.read = false,
  });

  final String id;
  final AlertKind kind;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool read;
}
