import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Page 31: Account / Profile screen.
class AccountProfileScreen extends StatelessWidget {
  const AccountProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Profile', showBackButton: false),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          children: <Widget>[
            _ProfileHeaderCard(
              onOpenSettings: () =>
                  Navigator.of(context).pushNamed(AppRoutes.settings),
              onSwitchVehicle: () =>
                  Navigator.of(context).pushNamed(AppRoutes.switchVehicle),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _ProfileMenuCard(
              items: <_ProfileMenuEntry>[
                _ProfileMenuEntry(
                  icon: Icons.card_giftcard_outlined,
                  title: 'Rewards',
                  trailingText: '1,450 points',
                  trailingColor: Tsl7tkColors.navy,
                  onTap: () => _showRewardsSheet(context),
                ),
                _ProfileMenuEntry(
                  icon: Icons.receipt_long_outlined,
                  title: 'Your orders',
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.ordersHistory),
                ),
                _ProfileMenuEntry(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Tsl7tk Pay',
                  trailingText: 'EGP 0.00',
                  trailingColor: Tsl7tkColors.charcoal,
                  onTap: () => _showWalletSheet(context),
                ),
                _ProfileMenuEntry(
                  icon: Icons.person_add_alt_1_outlined,
                  title: 'Refer a friend',
                  trailingText: 'Get EGP 100',
                  trailingColor: Tsl7tkColors.darkRed,
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.referFriend),
                ),
                _ProfileMenuEntry(
                  icon: Icons.confirmation_number_outlined,
                  title: 'Vouchers',
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.vouchers),
                ),
                _ProfileMenuEntry(
                  leadingWidget: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 8,
                    ),
                    decoration: const BoxDecoration(
                      color: Tsl7tkColors.navy,
                      borderRadius: BorderRadius.all(
                        Radius.circular(Tsl7tkRadius.sm),
                      ),
                    ),
                    child: Text(
                      'PRO',
                      maxLines: 1,
                      softWrap: false,
                      style: Tsl7tkTypography.labelSmall.copyWith(
                        color: Tsl7tkColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  
                  title: 'Tsl7tk Pro',
                  onTap: () {
                    // TODO(group-4): Navigate to Tsl7tk Pro screen.
                    _showComingSoon(
                      context,
                      'Tsl7tk Pro details will connect when Group 4 adds the Pro screen.',
                    );
                  },
                ),
                _ProfileMenuEntry(
                  icon: Icons.support_agent_outlined,
                  title: 'Get Help & Support',
                  onTap: () {
                    // TODO(group-3): Navigate to Customer Support Help Center.
                    _showComingSoon(
                      context,
                      'Help & Support will connect when Group 3 adds Customer Support.',
                    );
                  },
                ),
                _ProfileMenuEntry(
                  icon: Icons.info_outline_rounded,
                  title: 'About App & Network',
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.aboutApp),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Icon(
                  Icons.verified_user_outlined,
                  color: Tsl7tkColors.green,
                  size: 18,
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Text(
                  'Your account is verified & protected',
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                    color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
          ],
        ),
      ),
    );
  }

  void _showRewardsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: Tsl7tkSpacing.screenAll,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('Rewards balance', style: Tsl7tkTypography.headlineMedium),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Text(
                  '1,450 points',
                  style: Tsl7tkTypography.headlineLarge.copyWith(
                    color: Tsl7tkColors.navy,
                  ),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                const Text(
                  'Earn points on verified workshop visits and spare-parts orders, then redeem them for service vouchers.',
                  style: Tsl7tkTypography.bodyMedium,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkButton(
                  label: 'View vouchers',
                  variant: Tsl7tkButtonVariant.primary,
                  isFullWidth: true,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).pushNamed(AppRoutes.vouchers);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showWalletSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: Tsl7tkSpacing.screenAll,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('Tsl7tk Pay', style: Tsl7tkTypography.headlineMedium),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Text(
                  'EGP 0.00',
                  style: Tsl7tkTypography.headlineLarge.copyWith(
                    color: Tsl7tkColors.navy,
                  ),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                const Text(
                  'Refunds, referral credits, and wallet top-ups appear here for quick checkout.',
                  style: Tsl7tkTypography.bodyMedium,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkButton(
                  label: 'Close',
                  variant: Tsl7tkButtonVariant.secondary,
                  isFullWidth: true,
                  onPressed: () => Navigator.of(sheetContext).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showComingSoon(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({
    required this.onOpenSettings,
    required this.onSwitchVehicle,
  });

  final VoidCallback onOpenSettings;
  final VoidCallback onSwitchVehicle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Tsl7tkColors.navy,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  'M',
                  style: Tsl7tkTypography.headlineMedium.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Mohamed Ahmed',
                      style: Tsl7tkTypography.headlineMedium,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: Tsl7tkColors.navy,
                        ),
                        const SizedBox(width: Tsl7tkSpacing.xs),
                        Expanded(
                          child: Text(
                            'New Cairo, Egypt',
                            style: Tsl7tkTypography.bodyMedium.copyWith(
                              color: Tsl7tkColors.charcoal.withValues(
                                alpha: 0.78,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onOpenSettings,
                tooltip: 'Settings',
                constraints: const BoxConstraints(
                  minWidth: Tsl7tkSizes.minTouchTarget,
                  minHeight: Tsl7tkSizes.minTouchTarget,
                ),
                icon: const Icon(
                  Icons.settings_outlined,
                  color: Tsl7tkColors.navy,
                  size: Tsl7tkSizes.iconSize,
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Wrap(
            spacing: Tsl7tkSpacing.sm,
            runSpacing: Tsl7tkSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsl7tkSpacing.md,
                  vertical: Tsl7tkSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.lightGray,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.directions_car_outlined,
                      size: 18,
                      color: Tsl7tkColors.navy,
                    ),
                    SizedBox(width: Tsl7tkSpacing.sm),
                    Text(
                      'Toyota Corolla (2022)',
                      style: Tsl7tkTypography.labelLarge,
                    ),
                    SizedBox(width: Tsl7tkSpacing.sm),
                    Text(
                      '4321 | أ ب ج',
                      style: Tsl7tkTypography.bodyMedium,
                    ),
                  ],
                ),
              ),
              Material(
                color: Tsl7tkColors.infoBackground,
                borderRadius: Tsl7tkRadius.pillBorder,
                child: InkWell(
                  onTap: onSwitchVehicle,
                  borderRadius: Tsl7tkRadius.pillBorder,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: Tsl7tkSizes.minTouchTarget,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Tsl7tkSpacing.lg,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Icon(
                            Icons.swap_horiz_rounded,
                            size: 18,
                            color: Tsl7tkColors.navy,
                          ),
                          const SizedBox(width: Tsl7tkSpacing.xs),
                          Text(
                            'Switch',
                            style: Tsl7tkTypography.labelLarge.copyWith(
                              color: Tsl7tkColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({required this.items});

  final List<_ProfileMenuEntry> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
      ),
      child: ClipRRect(
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Column(
          children: List<Widget>.generate(items.length, (int index) {
            final _ProfileMenuEntry item = items[index];
            final bool isLast = index == items.length - 1;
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
                          SizedBox(
                            width: 36,
                            child: Center(
                              child: item.leadingWidget != null
                                  ? FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.center,
                                      child: item.leadingWidget,
                                    )
                                  : Icon(
                                      item.icon,
                                      color: Tsl7tkColors.navy,
                                      size: Tsl7tkSizes.iconSize,
                                    ),
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.sm),
                          Expanded(
                            child: Text(
                              item.title,
                              style: Tsl7tkTypography.bodyLarge,
                            ),
                          ),
                          if (item.trailingText != null) ...<Widget>[
                            Text(
                              item.trailingText!,
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color:
                                    item.trailingColor ?? Tsl7tkColors.charcoal,
                              ),
                            ),
                            const SizedBox(width: Tsl7tkSpacing.sm),
                          ],
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: Tsl7tkColors.navy,
                            size: Tsl7tkSizes.iconSize,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (!isLast) const Divider(indent: 60),
              ],
            );
          }),
        ),
      ),
    );
  }
}

class _ProfileMenuEntry {
  const _ProfileMenuEntry({
    this.icon,
    this.leadingWidget,
    required this.title,
    this.trailingText,
    this.trailingColor,
    required this.onTap,
  });

  final IconData? icon;
  final Widget? leadingWidget;
  final String title;
  final String? trailingText;
  final Color? trailingColor;
  final VoidCallback onTap;
}
