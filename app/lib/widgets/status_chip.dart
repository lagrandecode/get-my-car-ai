import 'package:flutter/material.dart';
import 'package:get_my_car_ai/models/vehicle.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final VehicleStatus status;

  String get _label => switch (status) {
        VehicleStatus.parked => 'Parked',
        VehicleStatus.moving => 'Moving',
        VehicleStatus.offline => 'Offline',
        VehicleStatus.alert => 'Alert',
      };

  Color get _color => switch (status) {
        VehicleStatus.parked => AppColors.signalDark,
        VehicleStatus.moving => AppColors.amber,
        VehicleStatus.offline => AppColors.muted,
        VehicleStatus.alert => AppColors.danger,
      };

  @override
  Widget build(BuildContext context) {
    final color = _color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            _label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: color,
                  fontSize: 12,
                ),
          ),
        ],
      ),
    );
  }
}
