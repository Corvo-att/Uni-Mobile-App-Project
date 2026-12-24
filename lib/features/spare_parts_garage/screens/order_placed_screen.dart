import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';

/// Page 12: Order Placed / Order Status screen.
class OrderPlacedScreen extends StatelessWidget {
  const OrderPlacedScreen({
    super.key,
    required this.draft,
  });

  final SparePartOrderDraft draft;

  @override
  Widget build(BuildContext context) {
    final SparePartItem part = draft.part;

    return Scaffold(
      appBar: Tsl7tkAppBar(
        title: 'Your order',
        actions: <Widget>[
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Need help? Contact the seller or visit Orders history.',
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
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Order placed', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'Thank you, ${draft.fullName.split(' ').first}. You can follow your order below.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _StatusHeroCard(draft: draft),
            const SizedBox(height: Tsl7tkSpacing.lg),
            const _OrderProgressCard(),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Text('Your part', style: Tsl7tkTypography.title),
            const SizedBox(height: Tsl7tkSpacing.sm),
            _OrderedPartSummaryCard(draft: draft),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _DeliverySummaryCard(draft: draft),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _NeedHelpCard(
              sellerName: part.sellerName,
              onMessageSeller: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('Opening chat with ${part.sellerName}...'),
                    ),
                  );
              },
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Continue browsing parts',
              variant: Tsl7tkButtonVariant.primary,
              isFullWidth: true,
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.spareParts,
                ModalRoute.withName(AppRoutes.home),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Center(
              child: Text(
                'Your order status will update here.',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const Tsl7tkBottomNav(
        activeTab: Tsl7tkNavTab.spareParts,
      ),
    );
  }
}

class _StatusHeroCard extends StatelessWidget {
  const _StatusHeroCard({required this.draft});

  final SparePartOrderDraft draft;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.navy,
        borderRadius: Tsl7tkRadius.cardBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'Order ${draft.orderNumber}',
                style: Tsl7tkTypography.labelLarge.copyWith(
                  color: Tsl7tkColors.navyTint90,
                ),
              ),
              const Tsl7tkBadge(
                label: 'In progress',
                foregroundColor: Tsl7tkColors.infoForeground,
                backgroundColor: Tsl7tkColors.infoBackground,
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.sm),
          Text(
            'Preparing your order',
            style: Tsl7tkTypography.headlineMedium.copyWith(
              color: Tsl7tkColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            '${draft.part.sellerName} is getting your part ready. We\'ll notify you when it ships and when it\'s delivered.',
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.navyTint90,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderProgressCard extends StatelessWidget {
  const _OrderProgressCard();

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
          Text('Order progress', style: Tsl7tkTypography.title),
          const SizedBox(height: Tsl7tkSpacing.md),
          const _ProgressStepRow(
            stepNumber: '1',
            title: 'Order placed',
            subtitle: 'Your order has been received.',
            statusLabel: 'Done',
            isDone: true,
            isActive: false,
            showConnector: true,
          ),
          const _ProgressStepRow(
            stepNumber: '2',
            title: 'Preparing',
            subtitle: 'Your part is being prepared.',
            statusLabel: 'In progress',
            isDone: false,
            isActive: true,
            showConnector: true,
          ),
          const _ProgressStepRow(
            stepNumber: '3',
            title: 'Shipped',
            subtitle: 'We\'ll let you know when it\'s on the way.',
            statusLabel: 'Pending',
            isDone: false,
            isActive: false,
            showConnector: true,
          ),
          const _ProgressStepRow(
            stepNumber: '4',
            title: 'Delivered',
            subtitle: 'We\'ll confirm when your part arrives.',
            statusLabel: 'Pending',
            isDone: false,
            isActive: false,
            showConnector: false,
          ),
        ],
      ),
    );
  }
}

class _ProgressStepRow extends StatelessWidget {
  const _ProgressStepRow({
    required this.stepNumber,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.isDone,
    required this.isActive,
    required this.showConnector,
  });

  final String stepNumber;
  final String title;
  final String subtitle;
  final String statusLabel;
  final bool isDone;
  final bool isActive;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final Color circleColor = isDone
        ? Tsl7tkColors.green
        : isActive
            ? Tsl7tkColors.navy
            : Tsl7tkColors.white;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
                  border: (isDone || isActive)
                      ? null
                      : Border.all(color: Tsl7tkColors.chipBorder),
                ),
                alignment: Alignment.center,
                child: isDone
                    ? const Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: Tsl7tkColors.white,
                      )
                    : Text(
                        stepNumber,
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: isActive
                              ? Tsl7tkColors.white
                              : Tsl7tkColors.gray,
                        ),
                      ),
              ),
              if (showConnector)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: Tsl7tkColors.chipBorder,
                  ),
                ),
            ],
          ),
          const SizedBox(width: Tsl7tkSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        title,
                        style: Tsl7tkTypography.labelLarge.copyWith(
                          color: (isDone || isActive)
                              ? Tsl7tkColors.charcoal
                              : Tsl7tkColors.gray,
                        ),
                      ),
                      Text(
                        statusLabel,
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: isDone
                              ? Tsl7tkColors.green
                              : isActive
                                  ? Tsl7tkColors.navy
                                  : Tsl7tkColors.gray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Tsl7tkTypography.bodySmall.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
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

class _OrderedPartSummaryCard extends StatelessWidget {
  const _OrderedPartSummaryCard({required this.draft});

  final SparePartOrderDraft draft;

  @override
  Widget build(BuildContext context) {
    final SparePartItem part = draft.part;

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
                  style: Tsl7tkTypography.labelLarge,
                ),
              ),
              if (part.isSellerVerified) const Tsl7tkBadge.verified(),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            children: <Widget>[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: BorderRadius.circular(Tsl7tkRadius.button),
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: Icon(part.icon, size: 28, color: Tsl7tkColors.navy),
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
                      'EGP ${formatWithCommas(part.priceEgp * draft.quantity)}',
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
          const SizedBox(height: Tsl7tkSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'For Hyundai Elantra 2017',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                ),
              ),
              Text(
                'Qty: ${draft.quantity} set',
                style: Tsl7tkTypography.labelSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DeliverySummaryCard extends StatelessWidget {
  const _DeliverySummaryCard({required this.draft});

  final SparePartOrderDraft draft;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            draft.deliveryMethod == DeliveryMethod.storePickup
                ? 'Store pickup by ${draft.fullName}'
                : 'Delivery to ${draft.fullName}',
            style: Tsl7tkTypography.title,
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            draft.deliveryMethod == DeliveryMethod.storePickup
                ? draft.part.sellerAddress
                : '${draft.streetBuilding}, ${draft.floorApartment}, ${draft.areaCity} · ${draft.mobileNumber}',
            style: Tsl7tkTypography.bodyMedium,
          ),
          if (draft.orderNotes.isNotEmpty) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              draft.orderNotes,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
          const Divider(height: Tsl7tkSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                draft.paymentMethod == PaymentMethod.cash
                    ? 'Cash on delivery'
                    : 'Card payment',
                style: Tsl7tkTypography.labelLarge,
              ),
              Text(
                'EGP ${draft.totalAmount.toStringAsFixed(2)}',
                style: Tsl7tkTypography.title.copyWith(
                  color: Tsl7tkColors.navy,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NeedHelpCard extends StatelessWidget {
  const _NeedHelpCard({
    required this.sellerName,
    required this.onMessageSeller,
  });

  final String sellerName;
  final VoidCallback onMessageSeller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Need help with your order?', style: Tsl7tkTypography.title),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            'Contact $sellerName for any changes.',
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.gray,
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Tsl7tkButton(
            label: 'Message seller',
            variant: Tsl7tkButtonVariant.outlined,
            outlinedColor: Tsl7tkColors.navy,
            leadingIcon: Icons.chat_bubble_outline_rounded,
            isFullWidth: true,
            onPressed: onMessageSeller,
          ),
        ],
      ),
    );
  }
}
