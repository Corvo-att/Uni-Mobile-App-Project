import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Home 2x2 grid tile with navy icon, title, subtitle, and dark red arrow CTA.
class Tsl7tkServiceTile extends StatelessWidget {
  const Tsl7tkServiceTile({
    super.key,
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
    return Material(
      color: Tsl7tkColors.navyTint90,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Padding(
          padding: Tsl7tkSpacing.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                width: Tsl7tkSizes.iconButtonDiameter,
                height: Tsl7tkSizes.iconButtonDiameter,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: Icon(
                  icon,
                  color: Tsl7tkColors.navy,
                  size: Tsl7tkSizes.iconSize,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    title,
                    style: Tsl7tkTypography.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xs),
                  Text(
                    subtitle,
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Tsl7tkColors.darkRed,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Tsl7tkColors.white,
                  size: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
