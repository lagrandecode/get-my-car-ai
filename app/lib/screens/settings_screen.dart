import 'package:flutter/material.dart';
import 'package:get_my_car_ai/data/demo_store.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trackerId = DemoStore.vehicle.trackerId ?? '—';

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(
            'Account & device',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _SettingsGroup(
            children: [
              _SettingsRow(
                icon: Icons.person_outline_rounded,
                title: 'Sign in',
                subtitle: 'Firebase Auth — coming soon',
                onTap: () => _soon(context),
              ),
              _SettingsRow(
                icon: Icons.sensors_rounded,
                title: 'Tracker',
                subtitle: trackerId,
                onTap: () => _soon(context),
              ),
              _SettingsRow(
                icon: Icons.workspace_premium_outlined,
                title: 'Subscription',
                subtitle: 'Starter · Pro · Fleet',
                onTap: () => _soon(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Preferences',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _SettingsGroup(
            children: [
              _SettingsRow(
                icon: Icons.notifications_outlined,
                title: 'Notifications',
                subtitle: 'Theft, tow, battery',
                onTap: () => _soon(context),
              ),
              _SettingsRow(
                icon: Icons.map_outlined,
                title: 'Maps',
                subtitle: 'Google Maps API key required later',
                onTap: () => _soon(context),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Get My Car AI',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Vehicle Intelligence Platform · v1.0.0',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  void _soon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Wired after Firebase + auth.')),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cloud,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              const Divider(height: 1, indent: 56),
          ],
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.signalDark),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
    );
  }
}
