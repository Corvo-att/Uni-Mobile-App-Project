import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';

/// Shared voucher card used across Active, Used, and Expired voucher tabs.
class VoucherCard extends StatelessWidget {
  const VoucherCard({
    super.key,
    required this.voucher,
    this.badge,
    this.onCopyCode,
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.mutedHeadline = false,
  });

  final VoucherItem voucher;
  final Widget? badge;
  final VoidCallback? onCopyCode;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final bool mutedHeadline;

  @override
  Widget build(BuildContext context) {
    final Color headlineColor = mutedHeadline
        ? Tsl7tkColors.charcoal.withValues(alpha: 0.72)
        : Tsl7tkColors.charcoal;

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
              Expanded(
                child: Text(
                  voucher.headline,
                  style: Tsl7tkTypography.headlineMedium.copyWith(
                    color: headlineColor,
                  ),
                ),
              ),
              if (badge != null) ...<Widget>[
                const SizedBox(width: Tsl7tkSpacing.sm),
                badge!,
              ],
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(voucher.subtitle, style: Tsl7tkTypography.bodyMedium),
          if (voucher.terms != null) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              voucher.terms!,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
          if (voucher.statusNote != null) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              voucher.statusNote!,
              style: Tsl7tkTypography.labelSmall.copyWith(
                color: Tsl7tkColors.green,
              ),
            ),
          ],
          const SizedBox(height: Tsl7tkSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.md,
              vertical: Tsl7tkSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: Tsl7tkColors.lightGray,
              borderRadius: Tsl7tkRadius.buttonBorder,
              border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        voucher.dateLabel,
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: Tsl7tkColors.navy,
                        ),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.xs),
                      Text(
                        'Code: ${voucher.code}',
                        style: Tsl7tkTypography.bodySmall.copyWith(
                          color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ),
                if (onCopyCode != null)
                  IconButton(
                    onPressed: onCopyCode,
                    tooltip: 'Copy code ${voucher.code}',
                    constraints: const BoxConstraints(
                      minWidth: Tsl7tkSizes.minTouchTarget,
                      minHeight: Tsl7tkSizes.minTouchTarget,
                    ),
                    icon: const Icon(
                      Icons.copy_outlined,
                      color: Tsl7tkColors.navy,
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
          if (voucher.footerNote != null) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              voucher.footerNote!,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
          if (primaryActionLabel != null && onPrimaryAction != null) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.md),
            Tsl7tkButton(
              label: primaryActionLabel!,
              variant: Tsl7tkButtonVariant.primary,
              isFullWidth: true,
              onPressed: onPrimaryAction,
            ),
          ],
        ],
      ),
    );
  }
}
