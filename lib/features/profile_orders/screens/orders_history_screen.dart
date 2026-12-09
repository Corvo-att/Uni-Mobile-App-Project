import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';

/// Page 37: Orders & Parts History screen.
class OrdersHistoryScreen extends StatefulWidget {
  const OrdersHistoryScreen({super.key});

  @override
  State<OrdersHistoryScreen> createState() => _OrdersHistoryScreenState();
}

class _OrdersHistoryScreenState extends State<OrdersHistoryScreen> {
  OrderCategory _selectedCategory = OrderCategory.all;
  late List<OrderHistoryItem> _orders;
  final Set<String> _expandedOrderIds = <String>{};

  @override
  void initState() {
    super.initState();
    _orders = List<OrderHistoryItem>.from(defaultOrderHistory);
  }

  List<OrderHistoryItem> get _filteredOrders {
    if (_selectedCategory == OrderCategory.all) {
      return _orders;
    }
    return _orders
        .where((OrderHistoryItem item) => item.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<OrderHistoryItem> visibleOrders = _filteredOrders;

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Orders'),
      body: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            color: Tsl7tkColors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.lg,
              vertical: Tsl7tkSpacing.sm,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  Tsl7tkFilterChip(
                    label: 'All',
                    selected: _selectedCategory == OrderCategory.all,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = OrderCategory.all),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: 'Maintenance',
                    selected: _selectedCategory == OrderCategory.maintenance,
                    onSelected: (_) => setState(
                      () => _selectedCategory = OrderCategory.maintenance,
                    ),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: 'Spare Parts',
                    selected: _selectedCategory == OrderCategory.spareParts,
                    onSelected: (_) => setState(
                      () => _selectedCategory = OrderCategory.spareParts,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: visibleOrders.isEmpty
                ? const SingleChildScrollView(
                    padding: Tsl7tkSpacing.screenAll,
                    child: Tsl7tkSectionPlaceholder(
                      icon: Icons.receipt_long_outlined,
                      title: 'No orders in this category',
                      description:
                          'Completed service bookings and spare-parts orders will appear here.',
                    ),
                  )
                : ListView.separated(
                    padding: Tsl7tkSpacing.screenAll,
                    itemCount: visibleOrders.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: Tsl7tkSpacing.md),
                    itemBuilder: (BuildContext context, int index) {
                      final OrderHistoryItem order = visibleOrders[index];
                      final bool isExpanded = _expandedOrderIds.contains(
                        order.id,
                      );

                      return _OrderHistoryCard(
                        order: order,
                        isExpanded: isExpanded,
                        onToggleExpand: () {
                          setState(() {
                            if (isExpanded) {
                              _expandedOrderIds.remove(order.id);
                            } else {
                              _expandedOrderIds.add(order.id);
                            }
                          });
                        },
                        onViewDetails: () => _showOrderDetailsSheet(order),
                        onOrderAgain: () => _handleOrderAgain(order),
                        onRate: (int stars) => _handleRateOrder(order, stars),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _handleRateOrder(OrderHistoryItem order, int stars) {
    setState(() {
      _orders = _orders
          .map(
            (OrderHistoryItem item) =>
                item.id == order.id ? item.copyWith(rating: stars) : item,
          )
          .toList();
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Thank you for rating order #${order.orderNumber} ($stars/5).'),
        ),
      );
  }

  void _handleOrderAgain(OrderHistoryItem order) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Added "${order.title}" back to your request.',
          ),
        ),
      );
  }

  void _showOrderDetailsSheet(OrderHistoryItem order) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: Tsl7tkSpacing.screenAll,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'Order #${order.orderNumber}',
                        style: Tsl7tkTypography.headlineMedium,
                      ),
                    ),
                    Tsl7tkBadge(
                      label: order.statusLabel,
                      foregroundColor: Tsl7tkColors.successForeground,
                      backgroundColor: Tsl7tkColors.successBackground,
                      icon: Icons.check_circle_outline_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Text(order.title, style: Tsl7tkTypography.title),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(order.specification, style: Tsl7tkTypography.bodyMedium),
                const SizedBox(height: Tsl7tkSpacing.md),
                const Divider(),
                const SizedBox(height: Tsl7tkSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Text('Completed on', style: Tsl7tkTypography.bodyMedium),
                    Text(order.dateTimeLabel, style: Tsl7tkTypography.labelLarge),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Text('Total paid', style: Tsl7tkTypography.bodyMedium),
                    Text(
                      formatEgp(order.priceEgp),
                      style: Tsl7tkTypography.title.copyWith(
                        color: Tsl7tkColors.navy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkButton(
                  label: 'Close',
                  variant: Tsl7tkButtonVariant.primary,
                  isFullWidth: true,
                  onPressed: () => Navigator.of(sheetContext).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OrderHistoryCard extends StatelessWidget {
  const _OrderHistoryCard({
    required this.order,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onViewDetails,
    required this.onOrderAgain,
    required this.onRate,
  });

  final OrderHistoryItem order;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onViewDetails;
  final VoidCallback onOrderAgain;
  final ValueChanged<int> onRate;

  @override
  Widget build(BuildContext context) {
    final String itemLabel =
        order.itemCount == 1 ? '1 item' : '${order.itemCount} items';

    return Material(
      color: Tsl7tkColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: Tsl7tkRadius.cardBorder,
        side: const BorderSide(color: Tsl7tkColors.chipBorder, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
            Padding(
              padding: Tsl7tkSpacing.cardPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Tsl7tkBadge(
                        label: order.statusLabel,
                        foregroundColor: Tsl7tkColors.successForeground,
                        backgroundColor: Tsl7tkColors.successBackground,
                        icon: Icons.check_circle_outline_rounded,
                      ),
                      const SizedBox(width: Tsl7tkSpacing.sm),
                      Expanded(
                        child: Text(
                          order.dateTimeLabel,
                          style: Tsl7tkTypography.bodySmall.copyWith(
                            color: Tsl7tkColors.charcoal.withValues(
                              alpha: 0.72,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Tsl7tkColors.navy,
                          borderRadius: Tsl7tkRadius.buttonBorder,
                        ),
                        child: Icon(
                          order.icon,
                          color: Tsl7tkColors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: Tsl7tkSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if (order.isPro) ...<Widget>[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Tsl7tkSpacing.sm,
                                  vertical: 2,
                                ),
                                decoration: const BoxDecoration(
                                  color: Tsl7tkColors.navy,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(6),
                                  ),
                                ),
                                child: Text(
                                  'PRO',
                                  style: Tsl7tkTypography.labelSmall.copyWith(
                                    color: Tsl7tkColors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: Tsl7tkSpacing.xs),
                            ],
                            Text(
                              order.title,
                              style: Tsl7tkTypography.title,
                            ),
                            const SizedBox(height: Tsl7tkSpacing.xs),
                            Text(
                              order.specification,
                              style: Tsl7tkTypography.bodySmall.copyWith(
                                color: Tsl7tkColors.charcoal.withValues(
                                  alpha: 0.78,
                                ),
                              ),
                            ),
                            const SizedBox(height: Tsl7tkSpacing.xs),
                            Text(
                              'Order ID: ${order.orderNumber}',
                              style: Tsl7tkTypography.bodySmall.copyWith(
                                color: Tsl7tkColors.charcoal.withValues(
                                  alpha: 0.72,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: onToggleExpand,
                        borderRadius: Tsl7tkRadius.buttonBorder,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: Tsl7tkSizes.minTouchTarget,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Tsl7tkSpacing.xs,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text(
                                  itemLabel,
                                  style: Tsl7tkTypography.labelSmall.copyWith(
                                    color: Tsl7tkColors.navy,
                                  ),
                                ),
                                Icon(
                                  isExpanded
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: Tsl7tkColors.navy,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (isExpanded) ...<Widget>[
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(Tsl7tkSpacing.md),
                      decoration: BoxDecoration(
                        color: Tsl7tkColors.lightGray,
                        borderRadius: Tsl7tkRadius.buttonBorder,
                      ),
                      child: Text(
                        '${order.itemCount}x ${order.title} — ${formatEgp(order.priceEgp)}',
                        style: Tsl7tkTypography.bodyMedium,
                      ),
                    ),
                  ],
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              formatEgp(order.priceEgp),
                              style: Tsl7tkTypography.title,
                            ),
                            InkWell(
                              onTap: onViewDetails,
                              borderRadius: Tsl7tkRadius.buttonBorder,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: Tsl7tkSizes.minTouchTarget,
                                ),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: 1.0,
                                  child: Text(
                                    'View details',
                                    style: Tsl7tkTypography.labelLarge.copyWith(
                                      color: Tsl7tkColors.navy,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Tsl7tkColors.navy,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Tsl7tkButton(
                        label: 'Order again',
                        variant: Tsl7tkButtonVariant.outlined,
                        outlinedColor: Tsl7tkColors.navy,
                        onPressed: onOrderAgain,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.lg,
                vertical: Tsl7tkSpacing.sm,
              ),
              decoration: const BoxDecoration(
                color: Tsl7tkColors.lightGray,
                border: Border(
                  top: BorderSide(color: Tsl7tkColors.chipBorder, width: 1),
                ),
              ),
              child: order.rating != null
                  ? ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 36),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            'You rated ${order.rating}/5',
                            style: Tsl7tkTypography.labelLarge,
                          ),
                          const SizedBox(width: Tsl7tkSpacing.xs),
                          const Icon(
                            Icons.star_rounded,
                            color: Tsl7tkColors.darkRed,
                            size: 18,
                          ),
                        ],
                      ),
                    )
                  : Row(
                      children: <Widget>[
                        const Text('Rate', style: Tsl7tkTypography.labelLarge),
                        const Spacer(),
                        ...List<Widget>.generate(5, (int starIndex) {
                          final int starValue = starIndex + 1;
                          return IconButton(
                            onPressed: () => onRate(starValue),
                            tooltip: 'Rate $starValue stars',
                            constraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: Tsl7tkSizes.minTouchTarget,
                            ),
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.star_outline_rounded,
                              color: Tsl7tkColors.navy,
                              size: 22,
                            ),
                          );
                        }),
                      ],
                    ),
            ),
          ],
        ),
    );
  }
}
