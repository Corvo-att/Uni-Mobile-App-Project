import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';
import 'voucher_card.dart';

/// Page 36: Vouchers — Expired tab view.
class VouchersExpiredTab extends StatelessWidget {
  const VouchersExpiredTab({super.key, required this.vouchers});

  final List<VoucherItem> vouchers;

  @override
  Widget build(BuildContext context) {
    if (vouchers.isEmpty) {
      return const SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Tsl7tkSectionPlaceholder(
          icon: Icons.event_busy_outlined,
          title: 'No expired vouchers',
          description: 'Vouchers that pass their validity window will appear here.',
        ),
      );
    }

    return ListView.separated(
      padding: Tsl7tkSpacing.screenAll,
      itemCount: vouchers.length + 2,
      separatorBuilder: (_, _) => const SizedBox(height: Tsl7tkSpacing.md),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Text(
            'Vouchers past their valid date',
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
            ),
          );
        }
        if (index == vouchers.length + 1) {
          return Padding(
            padding: const EdgeInsets.only(top: Tsl7tkSpacing.xs),
            child: Text(
              'Redeem rewards points to get new vouchers.',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          );
        }

        final VoucherItem voucher = vouchers[index - 1];
        return VoucherCard(
          voucher: voucher,
          mutedHeadline: true,
          badge: const Tsl7tkBadge(
            label: 'Expired',
            foregroundColor: Tsl7tkColors.errorForeground,
            backgroundColor: Tsl7tkColors.errorBackground,
            icon: Icons.schedule_outlined,
          ),
        );
      },
    );
  }
}
