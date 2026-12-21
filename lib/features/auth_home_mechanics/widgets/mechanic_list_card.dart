import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';

/// Reusable mechanic list card matching the Tsl7tk design system specification.
class MechanicListCard extends StatelessWidget {
  const MechanicListCard({
    super.key,
    required this.mechanic,
    required this.onTap,
    required this.onCall,
    this.compact = false,
  });

  final MechanicProfile mechanic;
  final VoidCallback onTap;
  final VoidCallback onCall;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tsl7tkColors.white,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Container(
          padding: Tsl7tkSpacing.cardPadding,
          decoration: BoxDecoration(
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Rounded workshop thumbnail
                  Container(
                    width: compact ? 64 : 76,
                    height: compact ? 64 : 76,
                    decoration: BoxDecoration(
                      color: Tsl7tkColors.navyTint90,
                      borderRadius: Tsl7tkRadius.buttonBorder,
                      border: Border.all(
                        color: Tsl7tkColors.chipBorder,
                        width: 1,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        Icon(
                          mechanic.icon,
                          color: Tsl7tkColors.navy,
                          size: compact ? 28 : 34,
                        ),
                        Positioned(
                          bottom: 6,
                          right: 6,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: mechanic.isOpen
                                  ? Tsl7tkColors.green
                                  : Tsl7tkColors.darkRed,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Tsl7tkColors.white,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          mechanic.name,
                          style: Tsl7tkTypography.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: Tsl7tkSpacing.xs),
                        if (mechanic.isVerified || mechanic.isTopRated) ...<Widget>[
                          Wrap(
                            spacing: Tsl7tkSpacing.xs,
                            runSpacing: Tsl7tkSpacing.xs,
                            children: <Widget>[
                              if (mechanic.isVerified)
                                const Tsl7tkBadge.verified(),
                              if (mechanic.isTopRated)
                                const Tsl7tkBadge.topRated(),
                            ],
                          ),
                          const SizedBox(height: Tsl7tkSpacing.sm),
                        ],
                        Wrap(
                          spacing: Tsl7tkSpacing.sm,
                          runSpacing: Tsl7tkSpacing.xs,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Tsl7tkRatingRow(
                              rating: mechanic.rating,
                              reviewCount: mechanic.reviewCount,
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 15,
                                  color: Tsl7tkColors.navy,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  '${mechanic.distanceKm.toStringAsFixed(1)} km',
                                  style: Tsl7tkTypography.bodySmall.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Tsl7tkColors.navy,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              // Service tags separated by dots in Body S
              Text(
                mechanic.servicesTags.join('  •  '),
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.85),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: Tsl7tkSpacing.sm),
              // Status & Call action row
              Row(
                children: <Widget>[
                  Icon(
                    mechanic.isOpen
                        ? Icons.check_circle_outline_rounded
                        : Icons.schedule_outlined,
                    size: 16,
                    color: mechanic.isOpen
                        ? Tsl7tkColors.green
                        : Tsl7tkColors.darkRed,
                  ),
                  const SizedBox(width: Tsl7tkSpacing.xs),
                  Expanded(
                    child: Text(
                      mechanic.hoursSummary,
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: mechanic.isOpen
                            ? Tsl7tkColors.green
                            : Tsl7tkColors.darkRed,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!compact) ...<Widget>[
                    const SizedBox(width: Tsl7tkSpacing.sm),
                    Tsl7tkCircleIconButton(
                      icon: Icons.phone_outlined,
                      tooltip: 'Call ${mechanic.name}',
                      variant: Tsl7tkCircleIconVariant.navy,
                      onPressed: onCall,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
