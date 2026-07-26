class Trip {
  const Trip({
    required this.id,
    required this.title,
    required this.startedAt,
    required this.endedAt,
    required this.distanceKm,
    required this.avgSpeedKmh,
  });

  final String id;
  final String title;
  final DateTime startedAt;
  final DateTime endedAt;
  final double distanceKm;
  final double avgSpeedKmh;

  Duration get duration => endedAt.difference(startedAt);
}
