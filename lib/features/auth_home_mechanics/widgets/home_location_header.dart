import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Shared navy top header with location selector, active vehicle switcher,
/// and search field with filter trigger used on Home and Mechanics screens.
class HomeLocationHeader extends StatelessWidget {
  const HomeLocationHeader({
    super.key,
    required this.location,
    required this.activeVehicle,
    required this.onLocationTap,
    required this.onSwitchVehicle,
    required this.onNotificationsTap,
    required this.onCartTap,
    required this.onFilterTap,
    this.showBackButton = false,
    this.onBackPressed,
    this.title,
    this.headline,
    this.searchController,
    this.searchHint = 'Search mechanics, parts, or services',
    this.onSearchChanged,
    this.onSearchSubmitted,
    this.onSearchClear,
    this.hasUnreadNotifications = true,
  });

  final String location;
  final String activeVehicle;
  final VoidCallback onLocationTap;
  final VoidCallback onSwitchVehicle;
  final VoidCallback onNotificationsTap;
  final VoidCallback onCartTap;
  final VoidCallback onFilterTap;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final String? title;
  final String? headline;
  final TextEditingController? searchController;
  final String searchHint;
  final ValueChanged<String>? onSearchChanged;
  final ValueChanged<String>? onSearchSubmitted;
  final VoidCallback? onSearchClear;
  final bool hasUnreadNotifications;

  @override
  Widget build(BuildContext context) {
    final bool canPop =
        showBackButton &&
        (onBackPressed != null || Navigator.of(context).canPop());

    return Container(
      color: Tsl7tkColors.navy,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.sm,
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Top bar: Back / Location dropdown + Bell & Cart
              Row(
                children: <Widget>[
                  if (canPop) ...<Widget>[
                    Semantics(
                      button: true,
                      label: 'Back',
                      child: InkWell(
                        onTap:
                            onBackPressed ?? () => Navigator.of(context).pop(),
                        customBorder: const CircleBorder(),
                        child: Container(
                          width: Tsl7tkSizes.iconButtonDiameter,
                          height: Tsl7tkSizes.iconButtonDiameter,
                          decoration: BoxDecoration(
                            color: Tsl7tkColors.navyDark1,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Tsl7tkColors.white.withValues(alpha: 0.25),
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Tsl7tkColors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: Tsl7tkSpacing.sm),
                  ],
                  Expanded(
                    child: title != null
                        ? Text(
                            title!,
                            style: Tsl7tkTypography.headlineMedium.copyWith(
                              color: Tsl7tkColors.white,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : InkWell(
                            onTap: onLocationTap,
                            borderRadius: Tsl7tkRadius.buttonBorder,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minHeight: Tsl7tkSizes.minTouchTarget,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const Icon(
                                    Icons.location_on_outlined,
                                    color: Tsl7tkColors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: Tsl7tkSpacing.xs),
                                  Flexible(
                                    child: Text(
                                      location,
                                      style: Tsl7tkTypography.labelLarge
                                          .copyWith(color: Tsl7tkColors.white),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: Tsl7tkSpacing.xs),
                                  const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: Tsl7tkColors.white,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                  ),
                  _HeaderIconButton(
                    icon: Icons.notifications_outlined,
                    tooltip: 'Notifications',
                    showDot: hasUnreadNotifications,
                    onPressed: onNotificationsTap,
                  ),
                  _HeaderIconButton(
                    icon: Icons.shopping_cart_outlined,
                    tooltip: 'Cart',
                    onPressed: onCartTap,
                  ),
                ],
              ),
              if (headline != null) ...<Widget>[
                const SizedBox(height: Tsl7tkSpacing.sm),
                Row(
                  children: <Widget>[
                    const Tsl7tkLogo.markWhite(width: 24),
                    const SizedBox(width: Tsl7tkSpacing.sm),
                    Text(
                      'Tsl7tk',
                      style: Tsl7tkTypography.labelLarge.copyWith(
                        color: Tsl7tkColors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  headline!,
                  style: Tsl7tkTypography.headlineLarge.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                ),
              ],
              const SizedBox(height: Tsl7tkSpacing.md),
              // Active vehicle strip
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsl7tkSpacing.md,
                  vertical: Tsl7tkSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.navyDark1,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.directions_car_outlined,
                      color: Tsl7tkColors.white,
                      size: 18,
                    ),
                    const SizedBox(width: Tsl7tkSpacing.sm),
                    Expanded(
                      child: Text(
                        'Active vehicle: $activeVehicle',
                        style: Tsl7tkTypography.bodySmall.copyWith(
                          color: Tsl7tkColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: onSwitchVehicle,
                      style: TextButton.styleFrom(
                        foregroundColor: Tsl7tkColors.white,
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.sm,
                        ),
                        tapTargetSize: MaterialTapTargetSize.padded,
                      ),
                      child: Text(
                        'Switch',
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: Tsl7tkColors.white,
                          decoration: TextDecoration.underline,
                          decorationColor: Tsl7tkColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              // Search bar + filter button
              Row(
                children: <Widget>[
                  Expanded(
                    child: Tsl7tkSearchField(
                      controller: searchController,
                      hintText: searchHint,
                      fillColor: Tsl7tkColors.white,
                      onChanged: onSearchChanged,
                      onSubmitted: onSearchSubmitted,
                      onClear: onSearchClear,
                    ),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Semantics(
                    button: true,
                    label: 'Filter options',
                    child: Tooltip(
                      message: 'Filters',
                      child: Material(
                        color: Tsl7tkColors.white,
                        borderRadius: Tsl7tkRadius.inputBorder,
                        child: InkWell(
                          onTap: onFilterTap,
                          borderRadius: Tsl7tkRadius.inputBorder,
                          child: const SizedBox(
                            width: Tsl7tkSizes.minTouchTarget,
                            height: Tsl7tkSizes.minTouchTarget,
                            child: Icon(
                              Icons.tune_rounded,
                              color: Tsl7tkColors.navy,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.showDot = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        IconButton(
          onPressed: onPressed,
          tooltip: tooltip,
          constraints: const BoxConstraints(
            minWidth: Tsl7tkSizes.minTouchTarget,
            minHeight: Tsl7tkSizes.minTouchTarget,
          ),
          icon: Icon(
            icon,
            color: Tsl7tkColors.white,
            size: Tsl7tkSizes.iconSize,
          ),
        ),
        if (showDot)
          Positioned(
            right: 12,
            top: 12,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Tsl7tkColors.darkRed,
                shape: BoxShape.circle,
                border: Border.all(color: Tsl7tkColors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}
