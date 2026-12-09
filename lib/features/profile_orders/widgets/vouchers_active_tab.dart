import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';
import 'voucher_card.dart';

/// Page 34: Vouchers — Active tab view.
class VouchersActiveTab extends StatelessWidget {
  const VouchersActiveTab({
    super.key,
    required this.vouchers,
    required this.onUseVoucher,
    required this.onCopyCode,
  });

  final List<VoucherItem> vouchers;
  final ValueChanged<VoucherItem> onUseVoucher;
  final ValueChanged<VoucherItem> onCopyCode;

  @override
  Widget build(BuildContext context) {
    if (vouchers.isEmpty) {
      return const SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Tsl7tkSectionPlaceholder(
          icon: Icons.confirmation_number_outlined,
          title: 'No active vouchers',
          description: 'Add a promo code above or refer a friend to earn service vouchers.',
        ),
      );
    }

    final String countLabel = vouchers.length == 1
        ? '1 available voucher'
        : '${vouchers.length} available vouchers';

    return ListView.separated(
      padding: Tsl7tkSpacing.screenAll,
      itemCount: vouchers.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: Tsl7tkSpacing.md),
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Text(
            countLabel,
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
            ),
          );
        }

        final VoucherItem voucher = vouchers[index - 1];
        return VoucherCard(
          voucher: voucher,
          onCopyCode: () => onCopyCode(voucher),
          primaryActionLabel: 'Use voucher',
          onPrimaryAction: () => onUseVoucher(voucher),
        );
      },
    );
  }
}
