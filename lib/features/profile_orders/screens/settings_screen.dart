import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Page 32: Settings screen.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_SettingsEntry> entries = <_SettingsEntry>[
      _SettingsEntry(
        icon: Icons.person_outline_rounded,
        title: 'Account info',
        onTap: () {
          // TODO(group-4): Navigate to Account Info screen.
          _showNavigationNote(
            context,
            'Account info will connect when Group 4 adds Account & App Settings.',
          );
        },
      ),
      _SettingsEntry(
        icon: Icons.location_on_outlined,
        title: 'Saved addresses',
        onTap: () {
          // TODO(group-4): Navigate to Saved Addresses screen.
          _showNavigationNote(
            context,
            'Saved addresses will connect when Group 4 adds Account & App Settings.',
          );
        },
      ),
      _SettingsEntry(
        icon: Icons.notifications_outlined,
        title: 'Notifications',
        trailingValue: 'Enabled',
        trailingColor: Tsl7tkColors.green,
        onTap: () {
          // TODO(group-4): Navigate to Notification Preferences screen.
          _showNavigationNote(
            context,
            'Notification preferences will connect when Group 4 adds Account & App Settings.',
          );
        },
      ),
      _SettingsEntry(
        icon: Icons.language_outlined,
        title: 'Language',
        trailingValue: 'English',
        trailingColor: Tsl7tkColors.navy,
        onTap: () {
          // TODO(group-4): Navigate to Language selection screen.
          _showNavigationNote(
            context,
            'Language selection will connect when Group 4 adds Account & App Settings.',
          );
        },
      ),
      _SettingsEntry(
        icon: Icons.public_outlined,
        title: 'Country',
        trailingValue: 'Egypt',
        trailingColor: Tsl7tkColors.navy,
        onTap: () {
          // TODO(group-4): Navigate to Country selection screen.
          _showNavigationNote(
            context,
            'Country selection will connect when Group 4 adds Account & App Settings.',
          );
        },
      ),
      _SettingsEntry(
        icon: Icons.logout_rounded,
        title: 'Log out',
        isDestructive: true,
        onTap: () => _confirmLogOut(context),
      ),
    ];

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Settings'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Tsl7tkColors.white,
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
          ),
          child: ClipRRect(
            borderRadius: Tsl7tkRadius.cardBorder,
            child: Column(
              children: List<Widget>.generate(entries.length, (int index) {
                final _SettingsEntry item = entries[index];
                final bool isLast = index == entries.length - 1;
                final Color itemColor = item.isDestructive
                    ? Tsl7tkColors.darkRed
                    : Tsl7tkColors.charcoal;
                final Color iconColor = item.isDestructive
                    ? Tsl7tkColors.darkRed
                    : Tsl7tkColors.navy;

                return Column(
                  children: <Widget>[
                    InkWell(
                      onTap: item.onTap,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 56),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Tsl7tkSpacing.lg,
                            vertical: Tsl7tkSpacing.md,
                          ),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                item.icon,
                                color: iconColor,
                                size: Tsl7tkSizes.iconSize,
                              ),
                              const SizedBox(width: Tsl7tkSpacing.md),
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: Tsl7tkTypography.bodyLarge.copyWith(
                                    color: itemColor,
                                    fontWeight: item.isDestructive
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                              if (item.trailingValue != null) ...<Widget>[
                                Text(
                                  item.trailingValue!,
                                  style: Tsl7tkTypography.labelLarge.copyWith(
                                    color:
                                        item.trailingColor ?? Tsl7tkColors.navy,
                                  ),
                                ),
                                const SizedBox(width: Tsl7tkSpacing.sm),
                              ],
                              Icon(
                                Icons.chevron_right_rounded,
                                color: iconColor,
                                size: Tsl7tkSizes.iconSize,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!isLast) const Divider(indent: 52),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  void _confirmLogOut(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: Tsl7tkColors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: Tsl7tkRadius.cardBorder,
          ),
          title: const Text(
            'Log out of your account?',
            style: Tsl7tkTypography.headlineMedium,
          ),
          content: const Text(
            'Your vehicles, maintenance history and orders remain linked to your account. Sign in again to access them.',
            style: Tsl7tkTypography.bodyMedium,
          ),
          actions: <Widget>[
            Tsl7tkButton(
              label: 'Stay signed in',
              variant: Tsl7tkButtonVariant.outlined,
              outlinedColor: Tsl7tkColors.navy,
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            Tsl7tkButton(
              label: 'Log out',
              variant: Tsl7tkButtonVariant.accent,
              onPressed: () {
                Navigator.of(dialogContext).pop();
                // TODO(group-4): Trigger full Log Out Confirmation / Auth reset.
                _showNavigationNote(
                  context,
                  'Signed out preview — Group 4 will connect the Login flow.',
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _showNavigationNote(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _SettingsEntry {
  const _SettingsEntry({
    required this.icon,
    required this.title,
    this.trailingValue,
    this.trailingColor,
    this.isDestructive = false,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? trailingValue;
  final Color? trailingColor;
  final bool isDestructive;
  final VoidCallback onTap;
}
