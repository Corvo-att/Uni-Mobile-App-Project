import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';

/// Page 9: Spare Part Info / Details screen.
class PartInfoScreen extends StatefulWidget {
  const PartInfoScreen({
    super.key,
    required this.part,
  });

  final SparePartItem part;

  @override
  State<PartInfoScreen> createState() => _PartInfoScreenState();
}

class _PartInfoScreenState extends State<PartInfoScreen> {
  bool _isFavorite = false;
  int _selectedTabIndex = 0;

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final SparePartItem part = widget.part;

    return Scaffold(
      appBar: Tsl7tkAppBar(
        title: 'Part details',
        actions: <Widget>[
          IconButton(
            onPressed: () {
              setState(() => _isFavorite = !_isFavorite);
              _showFeedback(
                _isFavorite
                    ? '${part.name} saved to favorites.'
                    : '${part.name} removed from favorites.',
              );
            },
            tooltip: 'Favorite',
            icon: Icon(
              _isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: Tsl7tkColors.white,
            ),
          ),
          IconButton(
            onPressed: () => _showFeedback('Share link copied for ${part.name}.'),
            tooltip: 'Share',
            icon: const Icon(
              Icons.share_outlined,
              color: Tsl7tkColors.white,
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _PartHeroBanner(part: part),
                  Padding(
                    padding: Tsl7tkSpacing.screenAll,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              part.brand.toUpperCase(),
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.navy,
                                letterSpacing: 0.8,
                              ),
                            ),
                            Tsl7tkBadge(
                              label: part.inStock ? 'In stock' : 'Out of stock',
                              foregroundColor: part.inStock
                                  ? Tsl7tkColors.successForeground
                                  : Tsl7tkColors.errorForeground,
                              backgroundColor: part.inStock
                                  ? Tsl7tkColors.successBackground
                                  : Tsl7tkColors.errorBackground,
                            ),
                          ],
                        ),
                        const SizedBox(height: Tsl7tkSpacing.sm),
                        Text(part.name, style: Tsl7tkTypography.headlineLarge),
                        const SizedBox(height: Tsl7tkSpacing.xs),
                        Text(
                          part.compatibility,
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.gray,
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: <Widget>[
                            Text(
                              'EGP ${formatWithCommas(part.priceEgp)}',
                              style: Tsl7tkTypography.headlineLarge.copyWith(
                                color: Tsl7tkColors.navy,
                              ),
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            Text(
                              '/ ${part.packInfo.toLowerCase()}',
                              style: Tsl7tkTypography.bodyMedium.copyWith(
                                color: Tsl7tkColors.gray,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Tsl7tkSpacing.xs),
                        Text(
                          'Stock & price ${part.updatedAgo.toLowerCase()}',
                          style: Tsl7tkTypography.bodySmall.copyWith(
                            color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        _PartInfoTabs(
                          selectedIndex: _selectedTabIndex,
                          reviewCount: part.reviewCount,
                          onTabChanged: (int index) =>
                              setState(() => _selectedTabIndex = index),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        if (_selectedTabIndex == 0)
                          _DetailsTabContent(part: part)
                        else if (_selectedTabIndex == 1)
                          _CompatibilityTabContent(part: part)
                        else
                          _ReviewsTabContent(part: part),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        if (part.fitsActiveVehicle) ...<Widget>[
                          const Tsl7tkAlert(
                            variant: Tsl7tkAlertVariant.success,
                            title: 'Matches your active vehicle',
                            message:
                                'Hyundai Elantra 2017 · Confirm fit with seller before requesting.',
                          ),
                          const SizedBox(height: Tsl7tkSpacing.lg),
                        ],
                        _SellerInfoCard(
                          part: part,
                          onCallSeller: () =>
                              _showFeedback('Calling ${part.sellerName}...'),
                          onMessageSeller: () => _showFeedback(
                            'Opening chat with ${part.sellerName}...',
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        Text(
                          'Pickup & delivery',
                          style: Tsl7tkTypography.title,
                        ),
                        const SizedBox(height: Tsl7tkSpacing.sm),
                        Text(
                          'Free pickup from the seller\'s store',
                          style: Tsl7tkTypography.labelLarge.copyWith(
                            color: Tsl7tkColors.charcoal,
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.xs),
                        Text(
                          'Delivery available in Cairo. The seller confirms fee, availability and timing after your request.',
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _PartInfoBottomBar(
            priceEgp: part.priceEgp,
            onRequestPart: () => Navigator.of(context).pushNamed(
              AppRoutes.orderDeliveryDetails,
              arguments: SparePartOrderDraft(part: part),
            ),
          ),
        ],
      ),
    );
  }
}

class _PartHeroBanner extends StatelessWidget {
  const _PartHeroBanner({required this.part});

  final SparePartItem part;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      color: Tsl7tkColors.lightGray,
      padding: Tsl7tkSpacing.screenAll,
      child: Stack(
        children: <Widget>[
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Tsl7tkColors.white,
                borderRadius: Tsl7tkRadius.cardBorder,
                border: Border.all(color: Tsl7tkColors.chipBorder),
              ),
              child: Icon(part.icon, size: 60, color: Tsl7tkColors.navy),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.md,
                vertical: Tsl7tkSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: Tsl7tkColors.white,
                borderRadius: Tsl7tkRadius.pillBorder,
                border: Border.all(color: Tsl7tkColors.chipBorder),
              ),
              child: Text(
                '${part.condition} · ${part.packInfo}',
                style: Tsl7tkTypography.labelSmall,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.sm,
                vertical: Tsl7tkSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: Tsl7tkColors.white,
                borderRadius: Tsl7tkRadius.pillBorder,
              ),
              child: Text(
                '1 / 1',
                style: Tsl7tkTypography.labelSmall.copyWith(
                  color: Tsl7tkColors.charcoal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PartInfoTabs extends StatelessWidget {
  const _PartInfoTabs({
    required this.selectedIndex,
    required this.reviewCount,
    required this.onTabChanged,
  });

  final int selectedIndex;
  final int reviewCount;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    final List<String> labels = <String>[
      'Details',
      'Compatibility',
      'Reviews ($reviewCount)',
    ];

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Tsl7tkColors.chipBorder),
        ),
      ),
      child: Row(
        children: List<Widget>.generate(labels.length, (int index) {
          final bool active = index == selectedIndex;
          return Expanded(
            child: InkWell(
              onTap: () => onTabChanged(index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: Tsl7tkSpacing.md),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: active
                          ? Tsl7tkColors.darkRed
                          : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  labels[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tsl7tkTypography.labelLarge.copyWith(
                    color: active
                        ? Tsl7tkColors.darkRed
                        : Tsl7tkColors.charcoal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _DetailsTabContent extends StatelessWidget {
  const _DetailsTabContent({required this.part});

  final SparePartItem part;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('About this part', style: Tsl7tkTypography.title),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Text(
          part.description,
          style: Tsl7tkTypography.bodyMedium.copyWith(
            color: Tsl7tkColors.charcoal,
          ),
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        _SpecRow(label: 'Part number', value: part.partNumber),
        _SpecRow(label: 'Brand', value: part.brand),
        _SpecRow(label: 'Condition', value: part.condition),
        _SpecRow(label: 'Position', value: part.position),
      ],
    );
  }
}

class _CompatibilityTabContent extends StatelessWidget {
  const _CompatibilityTabContent({required this.part});

  final SparePartItem part;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Compatible vehicles', style: Tsl7tkTypography.title),
        const SizedBox(height: Tsl7tkSpacing.sm),
        ...part.compatibleVehicles.map(
          (String vehicle) => Padding(
            padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 18,
                  color: Tsl7tkColors.green,
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Text(vehicle, style: Tsl7tkTypography.bodyMedium),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ReviewsTabContent extends StatelessWidget {
  const _ReviewsTabContent({required this.part});

  final SparePartItem part;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Tsl7tkRatingRow(
          rating: part.rating,
          reviewCount: part.reviewCount,
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        Container(
          padding: Tsl7tkSpacing.cardPadding,
          decoration: BoxDecoration(
            color: Tsl7tkColors.lightGray,
            borderRadius: Tsl7tkRadius.cardBorder,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Karim Hassan · Verified buyer',
                style: Tsl7tkTypography.labelLarge,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                'Original packaging and exact fit for my 2018 Elantra. Seller confirmed the part number within minutes.',
                style: Tsl7tkTypography.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Tsl7tkSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.gray,
            ),
          ),
          Text(
            value,
            style: Tsl7tkTypography.labelLarge.copyWith(
              color: Tsl7tkColors.charcoal,
            ),
          ),
        ],
      ),
    );
  }
}

class _SellerInfoCard extends StatelessWidget {
  const _SellerInfoCard({
    required this.part,
    required this.onCallSeller,
    required this.onMessageSeller,
  });

  final SparePartItem part;
  final VoidCallback onCallSeller;
  final VoidCallback onMessageSeller;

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
                  style: Tsl7tkTypography.title.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (part.isSellerVerified) const Tsl7tkBadge.verified(),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Row(
            children: <Widget>[
              const Icon(
                Icons.star_rounded,
                size: 16,
                color: Tsl7tkColors.darkRed,
              ),
              const SizedBox(width: Tsl7tkSpacing.xs),
              Text(
                '${part.rating.toStringAsFixed(1)} (${part.reviewCount} reviews) · ${part.distanceKm.toStringAsFixed(1)} km away',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal,
                ),
              ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            '${part.sellerAddress} · ${part.sellerHours}',
            style: Tsl7tkTypography.bodySmall.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Row(
            children: <Widget>[
              Expanded(
                child: Tsl7tkButton(
                  label: 'Call seller',
                  variant: Tsl7tkButtonVariant.secondary,
                  leadingIcon: Icons.phone_outlined,
                  onPressed: onCallSeller,
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.sm),
              Expanded(
                child: Tsl7tkButton(
                  label: 'Message seller',
                  variant: Tsl7tkButtonVariant.outlined,
                  outlinedColor: Tsl7tkColors.navy,
                  leadingIcon: Icons.chat_bubble_outline_rounded,
                  onPressed: onMessageSeller,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PartInfoBottomBar extends StatelessWidget {
  const _PartInfoBottomBar({
    required this.priceEgp,
    required this.onRequestPart,
  });

  final int priceEgp;
  final VoidCallback onRequestPart;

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
        border: Border(
          top: BorderSide(color: Tsl7tkColors.chipBorder),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Tsl7tkButton(
              label: 'Request part · EGP ${formatWithCommas(priceEgp)}',
              variant: Tsl7tkButtonVariant.accent,
              trailingIcon: Icons.arrow_forward_rounded,
              isFullWidth: true,
              onPressed: onRequestPart,
            ),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'No payment now · Seller confirmation required',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
