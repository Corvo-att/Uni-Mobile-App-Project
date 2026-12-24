import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';
import '../widgets/order_step_indicator.dart';

/// Page 10: Order Delivery Details screen.
class OrderDeliveryDetailsScreen extends StatefulWidget {
  const OrderDeliveryDetailsScreen({
    super.key,
    required this.draft,
  });

  final SparePartOrderDraft draft;

  @override
  State<OrderDeliveryDetailsScreen> createState() =>
      _OrderDeliveryDetailsScreenState();
}

class _OrderDeliveryDetailsScreenState
    extends State<OrderDeliveryDetailsScreen> {
  late int _quantity;
  late DeliveryMethod _deliveryMethod;
  late final TextEditingController _fullNameController;
  late final TextEditingController _mobileController;
  late final TextEditingController _areaCityController;
  late final TextEditingController _streetController;
  late final TextEditingController _floorController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _quantity = widget.draft.quantity;
    _deliveryMethod = widget.draft.deliveryMethod;
    _fullNameController = TextEditingController();
    _mobileController = TextEditingController();
    _areaCityController = TextEditingController();
    _streetController = TextEditingController();
    _floorController = TextEditingController();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileController.dispose();
    _areaCityController.dispose();
    _streetController.dispose();
    _floorController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  int get _itemsSubtotal => widget.draft.part.priceEgp * _quantity;

  SparePartOrderDraft _buildUpdatedDraft() {
    return widget.draft.copyWith(
      quantity: _quantity,
      deliveryMethod: _deliveryMethod,
      fullName: _fullNameController.text.trim().isEmpty
          ? widget.draft.fullName
          : _fullNameController.text.trim(),
      mobileNumber: _mobileController.text.trim().isEmpty
          ? widget.draft.mobileNumber
          : _mobileController.text.trim(),
      areaCity: _areaCityController.text.trim().isEmpty
          ? widget.draft.areaCity
          : _areaCityController.text.trim(),
      streetBuilding: _streetController.text.trim().isEmpty
          ? widget.draft.streetBuilding
          : _streetController.text.trim(),
      floorApartment: _floorController.text.trim().isEmpty
          ? widget.draft.floorApartment
          : _floorController.text.trim(),
      orderNotes: _notesController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SparePartItem part = widget.draft.part;

    return Scaffold(
      appBar: Tsl7tkAppBar(
        title: 'Order part',
        actions: <Widget>[
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Seller confirms availability and delivery fee after review.',
                    ),
                  ),
                );
            },
            child: Text(
              'Help',
              style: Tsl7tkTypography.labelLarge.copyWith(
                color: Tsl7tkColors.white,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.lg,
              vertical: Tsl7tkSpacing.sm,
            ),
            child: OrderStepIndicator(currentStep: 1),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: Tsl7tkSpacing.screenAll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Delivery details',
                    style: Tsl7tkTypography.headlineLarge,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xs),
                  Text(
                    'Choose how you\'d like to receive your part.',
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.gray,
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                  _OrderPartSummaryCard(
                    part: part,
                    quantity: _quantity,
                    onDecrement: _quantity > 1
                        ? () => setState(() => _quantity--)
                        : null,
                    onIncrement: () => setState(() => _quantity++),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  const Tsl7tkAlert(
                    variant: Tsl7tkAlertVariant.success,
                    title: 'Hyundai Elantra 2017',
                    message:
                        'Seller will confirm compatibility before accepting.',
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                  Text(
                    'How would you like to receive it?',
                    style: Tsl7tkTypography.title,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Row(
                    children: DeliveryMethod.values.map((DeliveryMethod method) {
                      final bool selected = _deliveryMethod == method;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: method == DeliveryMethod.delivery
                                ? Tsl7tkSpacing.sm
                                : 0,
                          ),
                          child: InkWell(
                            onTap: () =>
                                setState(() => _deliveryMethod = method),
                            borderRadius: Tsl7tkRadius.buttonBorder,
                            child: Container(
                              padding: const EdgeInsets.all(Tsl7tkSpacing.md),
                              decoration: BoxDecoration(
                                color: selected
                                    ? Tsl7tkColors.navy
                                    : Tsl7tkColors.lightGray,
                                borderRadius: Tsl7tkRadius.buttonBorder,
                                border: Border.all(
                                  color: selected
                                      ? Tsl7tkColors.navy
                                      : Tsl7tkColors.chipBorder,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      Icon(
                                        selected
                                            ? Icons.radio_button_checked_rounded
                                            : Icons
                                                .radio_button_unchecked_rounded,
                                        size: 18,
                                        color: selected
                                            ? Tsl7tkColors.white
                                            : Tsl7tkColors.navy,
                                      ),
                                      const SizedBox(width: Tsl7tkSpacing.xs),
                                      Expanded(
                                        child: Text(
                                          method.title,
                                          style: Tsl7tkTypography.labelLarge
                                              .copyWith(
                                                color: selected
                                                    ? Tsl7tkColors.white
                                                    : Tsl7tkColors.charcoal,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: Tsl7tkSpacing.xs),
                                  Text(
                                    method.subtitle,
                                    style: Tsl7tkTypography.bodySmall.copyWith(
                                      color: selected
                                          ? Tsl7tkColors.navyTint90
                                          : Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                  Text('Contact details', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Tsl7tkTextField(
                    label: 'Full name',
                    hintText: 'Omar Ali',
                    controller: _fullNameController,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Tsl7tkTextField(
                    label: 'Mobile number',
                    hintText: '010 0000 0000',
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                  ),
                  if (_deliveryMethod == DeliveryMethod.delivery) ...<Widget>[
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    Text('Delivery address', style: Tsl7tkTypography.title),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    Tsl7tkTextField(
                      label: 'Area & city',
                      hintText: 'Nasr City, Cairo',
                      controller: _areaCityController,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Tsl7tkTextField(
                      label: 'Street & building',
                      hintText: '12 Abbas El Akkad Street',
                      controller: _streetController,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Tsl7tkTextField(
                      label: 'Floor & apartment',
                      hintText: 'Floor 3, Apartment 6',
                      controller: _floorController,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Tsl7tkTextField(
                      label: 'Order notes (optional)',
                      hintText: 'Please call before arriving.',
                      controller: _notesController,
                      textInputAction: TextInputAction.done,
                    ),
                  ],
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Text(
                    'Delivery timing and fee are confirmed by the seller. No payment is taken when you submit.',
                    style: Tsl7tkTypography.bodySmall.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        'Items subtotal',
                        style: Tsl7tkTypography.bodyMedium.copyWith(
                          color: Tsl7tkColors.gray,
                        ),
                      ),
                      Text(
                        'EGP ${formatWithCommas(_itemsSubtotal)}',
                        style: Tsl7tkTypography.title.copyWith(
                          color: Tsl7tkColors.navy,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Tsl7tkButton(
                    label: 'Continue to review',
                    variant: Tsl7tkButtonVariant.primary,
                    trailingIcon: Icons.arrow_forward_rounded,
                    isFullWidth: true,
                    onPressed: () => Navigator.of(context).pushNamed(
                      AppRoutes.checkout,
                      arguments: _buildUpdatedDraft(),
                    ),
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

class _OrderPartSummaryCard extends StatelessWidget {
  const _OrderPartSummaryCard({
    required this.part,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final SparePartItem part;
  final int quantity;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  part.sellerName,
                  style: Tsl7tkTypography.labelLarge.copyWith(
                    color: Tsl7tkColors.charcoal,
                  ),
                ),
              ),
              if (part.isSellerVerified) const Tsl7tkBadge.verified(),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            children: <Widget>[
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: BorderRadius.circular(Tsl7tkRadius.button),
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: Icon(part.icon, size: 30, color: Tsl7tkColors.navy),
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
                    Text(
                      '${part.brand} · ${part.condition} · ${part.packInfo}',
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.charcoal,
                      ),
                    ),
                    Text(
                      'Part no. ${part.partNumber}',
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(
                      'EGP ${formatWithCommas(part.priceEgp)}',
                      style: Tsl7tkTypography.title.copyWith(
                        color: Tsl7tkColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'In stock · ${part.updatedAgo}',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.pillBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    IconButton(
                      onPressed: onDecrement,
                      tooltip: 'Decrease quantity',
                      icon: const Icon(Icons.remove_rounded, size: 18),
                      constraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Tsl7tkSpacing.sm,
                      ),
                      child: Text(
                        '$quantity',
                        style: Tsl7tkTypography.labelLarge,
                      ),
                    ),
                    IconButton(
                      onPressed: onIncrement,
                      tooltip: 'Increase quantity',
                      icon: const Icon(Icons.add_rounded, size: 18),
                      constraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
