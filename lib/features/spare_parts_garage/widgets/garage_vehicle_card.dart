import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../models/spare_parts_garage_models.dart';

/// Vehicle card displayed on the My Garage screen.
class GarageVehicleCard extends StatelessWidget {
  const GarageVehicleCard({
    super.key,
    required this.vehicle,
    required this.onManageVehicle,
    this.onMoreOptions,
  });

  final GarageVehicle vehicle;
  final VoidCallback onManageVehicle;
  final VoidCallback? onMoreOptions;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.navy,
        borderRadius: Tsl7tkRadius.cardBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.navyDark1,
                  borderRadius: BorderRadius.circular(Tsl7tkRadius.button),
                ),
                child: const Icon(
                  Icons.directions_car_outlined,
                  color: Tsl7tkColors.white,
                  size: Tsl7tkSizes.iconSize,
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      vehicle.name,
                      style: Tsl7tkTypography.title.copyWith(
                        color: Tsl7tkColors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      vehicle.specsSubtitle,
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.navyTint90,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onMoreOptions ?? onManageVehicle,
                tooltip: 'Vehicle options',
                icon: const Icon(
                  Icons.more_horiz_rounded,
                  color: Tsl7tkColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.md,
              vertical: Tsl7tkSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: vehicle.isPrimary
                  ? Tsl7tkColors.darkRed
                  : Tsl7tkColors.navyDark1,
              borderRadius: Tsl7tkRadius.pillBorder,
            ),
            child: Text(
              vehicle.isPrimary ? 'PRIMARY VEHICLE' : 'SAVED VEHICLE',
              style: Tsl7tkTypography.labelSmall.copyWith(
                color: Tsl7tkColors.white,
                fontSize: 11,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.md,
              vertical: Tsl7tkSpacing.md,
            ),
            decoration: BoxDecoration(
              color: Tsl7tkColors.white,
              borderRadius: BorderRadius.circular(Tsl7tkRadius.button),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  vehicle.plateNumber,
                  style: Tsl7tkTypography.labelLarge.copyWith(
                    color: Tsl7tkColors.charcoal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${formatWithCommas(vehicle.odometerKm)} km',
                  style: Tsl7tkTypography.labelLarge.copyWith(
                    color: Tsl7tkColors.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          if (vehicle.roadsideAssistanceEnabled) ...<Widget>[
            Row(
              children: <Widget>[
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: Tsl7tkColors.successBackground,
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Text(
                  'Roadside assistance enabled',
                  style: Tsl7tkTypography.bodySmall.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
          ],
          const Divider(color: Tsl7tkColors.navyDark1, height: 1),
          const SizedBox(height: Tsl7tkSpacing.xs),
          InkWell(
            onTap: onManageVehicle,
            borderRadius: BorderRadius.circular(Tsl7tkRadius.sm),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: Tsl7tkSizes.minTouchTarget,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    'Manage vehicle',
                    style: Tsl7tkTypography.labelLarge.copyWith(
                      color: Tsl7tkColors.white,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Tsl7tkColors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
