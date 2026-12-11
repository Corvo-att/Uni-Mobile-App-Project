import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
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
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.accountInfo),
      ),
      _SettingsEntry(
        icon: Icons.location_on_outlined,
        title: 'Saved addresses',
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.savedAddresses),
      ),
      _SettingsEntry(
        icon: Icons.notifications_outlined,
        title: 'Notifications',
        trailingValue: 'Enabled',
        trailingColor: Tsl7tkColors.green,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
      ),
      _SettingsEntry(
        icon: Icons.language_outlined,
        title: 'Language',
        trailingValue: 'English',
        trailingColor: Tsl7tkColors.navy,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.language),
      ),
      _SettingsEntry(
        icon: Icons.public_outlined,
        title: 'Country',
        trailingValue: 'Egypt',
        trailingColor: Tsl7tkColors.navy,
        onTap: () => Navigator.of(context).pushNamed(AppRoutes.country),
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
            'Logout',
            style: Tsl7tkTypography.headlineMedium,
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: Tsl7tkTypography.bodyMedium,
          ),
          actions: <Widget>[
            OutlinedButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: OutlinedButton.styleFrom(
                backgroundColor: Tsl7tkColors.white,
                foregroundColor: Tsl7tkColors.charcoal,
                side: const BorderSide(color: Tsl7tkColors.chipBorder, width: 1.5),
                shape: const RoundedRectangleBorder(
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                minimumSize: const Size(0, Tsl7tkSizes.buttonHeight),
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsl7tkSizes.buttonHorizontalPadding,
                ),
              ),
              child: const Text('Cancel', style: Tsl7tkTypography.labelLarge),
            ),
            Tsl7tkButton(
              label: 'Logout',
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
