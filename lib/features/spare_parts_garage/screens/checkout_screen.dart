import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';
import '../widgets/order_step_indicator.dart';

/// Page 11: Checkout / Order Review screen.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.draft,
  });

  final SparePartOrderDraft draft;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late PaymentMethod _paymentMethod;
  late bool _applyPromoDiscount;

  @override
  void initState() {
    super.initState();
    _paymentMethod = widget.draft.paymentMethod;
    _applyPromoDiscount = widget.draft.applyPromoDiscount;
  }

  SparePartOrderDraft get _currentDraft => widget.draft.copyWith(
    paymentMethod: _paymentMethod,
    applyPromoDiscount: _applyPromoDiscount,
  );

  @override
  Widget build(BuildContext context) {
    final SparePartOrderDraft draft = _currentDraft;

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Checkout'),
      body: Column(
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.lg,
              vertical: Tsl7tkSpacing.sm,
            ),
            child: OrderStepIndicator(currentStep: 2),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: Tsl7tkSpacing.screenAll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _CheckoutAddressCard(
                    draft: draft,
                    onChangeAddress: () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.savedAddresses),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  Text('Pay with', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  _PaymentOptionsCard(
                    selectedMethod: _paymentMethod,
                    onChanged: (PaymentMethod method) =>
                        setState(() => _paymentMethod = method),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  Text('Payment summary', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  _SummaryLine(
                    label: 'Subtotal',
                    value: 'EGP ${draft.subtotal.toStringAsFixed(2)}',
                  ),
                  if (draft.discount > 0)
                    _SummaryLine(
                      label: 'Discount',
                      value: '-EGP ${draft.discount.toStringAsFixed(2)}',
                      valueColor: Tsl7tkColors.green,
                    ),
                  _SummaryLine(
                    label: 'Delivery fee',
                    value: draft.deliveryFee == 0
                        ? 'Free'
                        : 'EGP ${draft.deliveryFee.toStringAsFixed(2)}',
                  ),
                  _SummaryLine(
                    label: 'Service fee',
                    value: 'EGP ${draft.serviceFee.toStringAsFixed(2)}',
                  ),
                  const Divider(height: Tsl7tkSpacing.lg),
                  _SummaryLine(
                    label: 'Total amount',
                    value: 'EGP ${draft.totalAmount.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                  if (draft.discount > 0) ...<Widget>[
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Tsl7tkAlert(
                      variant: Tsl7tkAlertVariant.success,
                      title:
                          'Great! You\'re saving EGP ${draft.discount.toStringAsFixed(2)}',
                      message: 'Tsl7tk Pro / promo discount applied.',
                    ),
                  ],
                ],
              ),
            ),
          ),
          _CheckoutBottomBar(
            draft: draft,
            applyPromoDiscount: _applyPromoDiscount,
            onTogglePromo: () =>
                setState(() => _applyPromoDiscount = !_applyPromoDiscount),
            onPlaceOrder: () => Navigator.of(context).pushNamed(
              AppRoutes.orderPlaced,
              arguments: _currentDraft,
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutAddressCard extends StatelessWidget {
  const _CheckoutAddressCard({
    required this.draft,
    required this.onChangeAddress,
  });

  final SparePartOrderDraft draft;
  final VoidCallback onChangeAddress;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            height: 92,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Tsl7tkColors.navyTint90,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(Tsl7tkRadius.card),
              ),
            ),
            child: Stack(
              children: <Widget>[
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        Icons.location_on_rounded,
                        size: 32,
                        color: Tsl7tkColors.darkRed,
                      ),
                      Text(
                        draft.areaCity,
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: Tsl7tkColors.navy,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: Tsl7tkSpacing.cardPadding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Icon(
                  Icons.home_outlined,
                  color: Tsl7tkColors.navy,
                  size: 20,
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        draft.deliveryMethod == DeliveryMethod.storePickup
                            ? 'Store pickup · ${draft.part.sellerName}'
                            : 'Delivery (${draft.areaCity})',
                        style: Tsl7tkTypography.labelLarge.copyWith(
                          color: Tsl7tkColors.charcoal,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        draft.deliveryMethod == DeliveryMethod.storePickup
                            ? draft.part.sellerAddress
                            : '${draft.streetBuilding}, ${draft.floorApartment}',
                        style: Tsl7tkTypography.bodySmall.copyWith(
                          color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Mobile number: ${draft.mobileNumber}',
                        style: Tsl7tkTypography.bodySmall.copyWith(
                          color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: onChangeAddress,
                  child: Text(
                    'Change',
                    style: Tsl7tkTypography.labelLarge.copyWith(
                      color: Tsl7tkColors.darkRed,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentOptionsCard extends StatelessWidget {
  const _PaymentOptionsCard({
    required this.selectedMethod,
    required this.onChanged,
  });

  final PaymentMethod selectedMethod;
  final ValueChanged<PaymentMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        children: <Widget>[
          _PaymentOptionTile(
            icon: Icons.add_card_outlined,
            label: PaymentMethod.card.label,
            selected: selectedMethod == PaymentMethod.card,
            onTap: () => onChanged(PaymentMethod.card),
          ),
          const Divider(height: 1),
          _PaymentOptionTile(
            icon: Icons.payments_outlined,
            label: PaymentMethod.cash.label,
            selected: selectedMethod == PaymentMethod.cash,
            onTap: () => onChanged(PaymentMethod.cash),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.lg,
              vertical: Tsl7tkSpacing.md,
            ),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: Tsl7tkColors.navy,
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Expanded(
                  child: Text(
                    'Protected by PCI Data Security Standard',
                    style: Tsl7tkTypography.bodySmall.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentOptionTile extends StatelessWidget {
  const _PaymentOptionTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: Tsl7tkSizes.minTouchTarget,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Tsl7tkSpacing.lg,
            vertical: Tsl7tkSpacing.md,
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, color: Tsl7tkColors.navy, size: 22),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Text(label, style: Tsl7tkTypography.labelLarge),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? Tsl7tkColors.darkRed : Tsl7tkColors.gray,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.valueColor,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Tsl7tkSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            style: isTotal
                ? Tsl7tkTypography.title.copyWith(fontWeight: FontWeight.w700)
                : Tsl7tkTypography.bodyMedium.copyWith(
                    color: Tsl7tkColors.gray,
                  ),
          ),
          Text(
            value,
            style: isTotal
                ? Tsl7tkTypography.title.copyWith(
                    color: Tsl7tkColors.navy,
                    fontWeight: FontWeight.w700,
                  )
                : Tsl7tkTypography.labelLarge.copyWith(
                    color: valueColor ?? Tsl7tkColors.charcoal,
                  ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutBottomBar extends StatelessWidget {
  const _CheckoutBottomBar({
    required this.draft,
    required this.applyPromoDiscount,
    required this.onTogglePromo,
    required this.onPlaceOrder,
  });

  final SparePartOrderDraft draft;
  final bool applyPromoDiscount;
  final VoidCallback onTogglePromo;
  final VoidCallback onPlaceOrder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        Tsl7tkSpacing.lg,
        Tsl7tkSpacing.md,
        Tsl7tkSpacing.lg,
        Tsl7tkSpacing.lg,
      ),
      decoration: const BoxDecoration(
        color: Tsl7tkColors.white,
        border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: <Widget>[
            Expanded(
              child: Tsl7tkButton(
                label: applyPromoDiscount ? 'Pro applied' : 'Save with Pro',
                variant: Tsl7tkButtonVariant.secondary,
                onPressed: onTogglePromo,
              ),
            ),
            const SizedBox(width: Tsl7tkSpacing.md),
            Expanded(
              child: Tsl7tkButton(
                label: 'Place order',
                variant: Tsl7tkButtonVariant.accent,
                onPressed: onPlaceOrder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
