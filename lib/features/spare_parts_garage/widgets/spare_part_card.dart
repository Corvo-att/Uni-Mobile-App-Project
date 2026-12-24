import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../models/spare_parts_garage_models.dart';

/// Card displaying a spare part listing in the Spare Parts catalog.
class SparePartCard extends StatelessWidget {
  const SparePartCard({
    super.key,
    required this.part,
    required this.onViewPart,
  });

  final SparePartItem part;
  final VoidCallback onViewPart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.lightGray,
                  borderRadius: BorderRadius.circular(Tsl7tkRadius.button),
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: Icon(
                  part.icon,
                  size: 38,
                  color: Tsl7tkColors.navy,
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      part.name,
                      style: Tsl7tkTypography.title.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(
                      '${part.brand} · ${part.packInfo}',
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: Tsl7tkColors.charcoal,
                      ),
                    ),
                    Text(
                      part.compatibility,
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    Text(
                      'EGP ${formatWithCommas(part.priceEgp)}',
                      style: Tsl7tkTypography.headlineMedium.copyWith(
                        color: Tsl7tkColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${part.inStock ? 'In stock' : 'Out of stock'} · ${part.condition}',
                      style: Tsl7tkTypography.labelSmall.copyWith(
                        color: part.inStock
                            ? Tsl7tkColors.green
                            : Tsl7tkColors.darkRed,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          const Divider(height: 1),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${part.sellerName} · ${part.distanceKm.toStringAsFixed(1)} km',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tsl7tkTypography.labelLarge.copyWith(
                    color: Tsl7tkColors.charcoal,
                  ),
                ),
              ),
              const Icon(
                Icons.star_rounded,
                size: 16,
                color: Tsl7tkColors.darkRed,
              ),
              const SizedBox(width: Tsl7tkSpacing.xs),
              Text(
                '${part.rating.toStringAsFixed(1)} (${part.reviewCount})',
                style: Tsl7tkTypography.labelSmall.copyWith(
                  color: Tsl7tkColors.charcoal,
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  part.updatedAgo,
                  style: Tsl7tkTypography.bodySmall.copyWith(
                    color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                  ),
                ),
              ),
              Material(
                color: Tsl7tkColors.navy,
                borderRadius: Tsl7tkRadius.pillBorder,
                child: InkWell(
                  onTap: onViewPart,
                  borderRadius: Tsl7tkRadius.pillBorder,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 40,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Tsl7tkSpacing.lg,
                        vertical: Tsl7tkSpacing.sm,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            'View part',
                            style: Tsl7tkTypography.labelLarge.copyWith(
                              color: Tsl7tkColors.white,
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.xs),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: Tsl7tkColors.white,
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
