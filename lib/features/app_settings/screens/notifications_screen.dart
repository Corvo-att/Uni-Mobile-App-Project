import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Notifications preferences screen (UI-only).
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _requestUpdates = true;
  bool _maintenanceReminders = true;
  bool _rewardsAndOffers = false;
  bool _supportReplies = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Notifications'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Choose what you receive',
              style: Tsl7tkTypography.headlineLarge,
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Manage updates about your account, vehicle and requests.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            _NotificationToggleRow(
              title: 'Request and delivery updates',
              subtitle: 'Confirmations, cancellations and delivery status.',
              value: _requestUpdates,
              onChanged: (bool value) =>
                  setState(() => _requestUpdates = value),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _NotificationToggleRow(
              title: 'Maintenance reminders',
              subtitle: 'Upcoming maintenance dates and mileage reminders.',
              value: _maintenanceReminders,
              onChanged: (bool value) =>
                  setState(() => _maintenanceReminders = value),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _NotificationToggleRow(
              title: 'Rewards and offers',
              subtitle: 'Vouchers, reward updates and promotions.',
              value: _rewardsAndOffers,
              onChanged: (bool value) =>
                  setState(() => _rewardsAndOffers = value),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _NotificationToggleRow(
              title: 'Support replies',
              subtitle: 'Updates on your support conversations.',
              value: _supportReplies,
              onChanged: (bool value) =>
                  setState(() => _supportReplies = value),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Save preferences',
              isFullWidth: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'If push alerts are blocked, enable notifications in your device settings.',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationToggleRow extends StatelessWidget {
  const _NotificationToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: Tsl7tkTypography.title),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                subtitle,
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Tsl7tkColors.white,
          activeTrackColor: Tsl7tkColors.darkRed,
          inactiveThumbColor: Tsl7tkColors.white,
          inactiveTrackColor: Tsl7tkColors.chipBorder,
          trackOutlineColor: const WidgetStatePropertyAll<Color>(
            Colors.transparent,
          ),
        ),
      ],
    );
  }
}
