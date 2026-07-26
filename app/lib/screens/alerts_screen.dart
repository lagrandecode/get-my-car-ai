import 'package:flutter/material.dart';
import 'package:get_my_car_ai/data/demo_store.dart';
import 'package:get_my_car_ai/models/vehicle_alert.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';
import 'package:intl/intl.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = DemoStore.alerts;

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        itemCount: alerts.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return _AlertTile(alert: alert);
        },
      ),
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});

  final VehicleAlert alert;

  IconData get _icon => switch (alert.kind) {
        AlertKind.theft => Icons.warning_amber_rounded,
        AlertKind.tow => Icons.local_shipping_outlined,
        AlertKind.battery => Icons.battery_alert_rounded,
        AlertKind.parking => Icons.local_parking_rounded,
        AlertKind.geofence => Icons.fence_rounded,
        AlertKind.info => Icons.info_outline_rounded,
      };

  Color get _tint => switch (alert.kind) {
        AlertKind.theft || AlertKind.tow => AppColors.danger,
        AlertKind.battery => AppColors.amber,
        AlertKind.parking || AlertKind.geofence || AlertKind.info => AppColors.signalDark,
      };

  @override
  Widget build(BuildContext context) {
    final when = DateFormat.MMMd().add_jm().format(alert.createdAt);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cloud,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: alert.read ? AppColors.line : AppColors.signal.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _tint.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_icon, color: _tint, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(alert.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(alert.body, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(when, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
