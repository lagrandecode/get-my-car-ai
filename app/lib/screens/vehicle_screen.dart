import 'package:flutter/material.dart';
import 'package:get_my_car_ai/data/demo_store.dart';
import 'package:get_my_car_ai/models/vehicle.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';
import 'package:get_my_car_ai/widgets/map_placeholder.dart';
import 'package:get_my_car_ai/widgets/section_header.dart';
import 'package:get_my_car_ai/widgets/status_chip.dart';
import 'package:intl/intl.dart';

class VehicleScreen extends StatelessWidget {
  const VehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicle = DemoStore.vehicle;
    final time = DateFormat.jm().format(vehicle.updatedAt);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Get My Car AI'),
        actions: [
          IconButton(
            tooltip: 'Pair tracker',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('QR pairing comes next — after hardware POST works.'),
                ),
              );
            },
            icon: const Icon(Icons.qr_code_scanner_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          Text(
            vehicle.name,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            vehicle.plate,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.muted,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              StatusChip(status: vehicle.status),
              const SizedBox(width: 10),
              Text(
                'Updated $time',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 20),
          MapPlaceholder(vehicle: vehicle),
          const SizedBox(height: 20),
          if (vehicle.address != null) ...[
            SectionHeader(
              title: 'Parking',
              subtitle: vehicle.address!,
            ),
            const SizedBox(height: 16),
          ],
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Speed',
                  value: vehicle.status == VehicleStatus.moving
                      ? '${vehicle.speedKmh.toStringAsFixed(0)} km/h'
                      : '0 km/h',
                  icon: Icons.speed_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricTile(
                  label: 'Tracker',
                  value: '${vehicle.batteryPercent}%',
                  icon: Icons.battery_charging_full_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _MetricTile(
            label: 'Coordinates',
            value: vehicle.lastLocation.shortLabel,
            icon: Icons.my_location_rounded,
            wide: true,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Live tracking hooks up when the board posts GPS.'),
                ),
              );
            },
            icon: const Icon(Icons.near_me_rounded),
            label: const Text('Find my car'),
          ),
          const SizedBox(height: 10),
          Text(
            'Demo location · Firebase live feed not connected yet',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    this.wide = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: wide ? double.infinity : null,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cloud,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.signalDark, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
