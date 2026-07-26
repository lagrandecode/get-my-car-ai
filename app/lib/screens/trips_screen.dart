import 'package:flutter/material.dart';
import 'package:get_my_car_ai/data/demo_store.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';
import 'package:intl/intl.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trips = DemoStore.trips;

    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        itemCount: trips.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Text(
              'Driving history will sync from the tracker once trips are detected.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.muted,
                  ),
            );
          }

          final trip = trips[index - 1];
          final date = DateFormat.MMMd().add_jm().format(trip.startedAt);
          final mins = trip.duration.inMinutes;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.cloud,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(trip.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(date, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _TripStat(label: 'Distance', value: '${trip.distanceKm} km'),
                    const SizedBox(width: 20),
                    _TripStat(label: 'Avg speed', value: '${trip.avgSpeedKmh.toStringAsFixed(0)} km/h'),
                    const SizedBox(width: 20),
                    _TripStat(label: 'Time', value: '${mins}m'),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TripStat extends StatelessWidget {
  const _TripStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        Text(value, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}
