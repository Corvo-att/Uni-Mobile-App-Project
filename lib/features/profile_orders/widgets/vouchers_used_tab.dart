import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';
import 'voucher_card.dart';

/// Page 35: Vouchers — Used tab view.
class VouchersUsedTab extends StatelessWidget {
  const VouchersUsedTab({super.key, required this.vouchers});

  final List<VoucherItem> vouchers;

  @override
  Widget build(BuildContext context) {
    if (vouchers.isEmpty) {
      return const SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Tsl7tkSectionPlaceholder(
          icon: Icons.receipt_long_outlined,
          title: 'No redeemed vouchers yet',
          description: 'Vouchers applied to completed services or parts orders appear here.',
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
            'Your redeemed vouchers',
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
            ),
          );
        }
        if (index == vouchers.length + 1) {
          return Padding(
            padding: const EdgeInsets.only(top: Tsl7tkSpacing.xs),
            child: Text(
              'Used vouchers cannot be applied again.',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          );
        }

        final VoucherItem voucher = vouchers[index - 1];
        return VoucherCard(
          voucher: voucher,
          badge: const Tsl7tkBadge(
            label: 'Used',
            foregroundColor: Tsl7tkColors.successForeground,
            backgroundColor: Tsl7tkColors.successBackground,
            icon: Icons.check_circle_outline_rounded,
          ),
        );
      },
    );
  }
}
