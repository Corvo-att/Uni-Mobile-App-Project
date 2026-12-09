import 'package:material_ui/material_ui.dart';

/// Tabs in the Vouchers screen (Pages 34–36).
enum VouchersTab { active, used, expired }

/// Filter categories in Orders & Parts History (Page 37).
enum OrderCategory { all, maintenance, spareParts }

/// Immutable voucher model shared across Active, Used, and Expired voucher tabs.
class VoucherItem {
  const VoucherItem({
    required this.id,
    required this.headline,
    required this.subtitle,
    required this.dateLabel,
    required this.code,
    required this.status,
    this.terms,
    this.statusNote,
    this.footerNote,
  });

  final String id;
  final String headline;
  final String subtitle;
  final String? terms;
  final String? statusNote;
  final String dateLabel;
  final String code;
  final String? footerNote;
  final VouchersTab status;
}

/// Immutable order history item for Page 37 (Orders & Parts History).
class OrderHistoryItem {
  const OrderHistoryItem({
    required this.id,
    required this.orderNumber,
    required this.title,
    required this.specification,
    required this.statusLabel,
    required this.dateTimeLabel,
    required this.priceEgp,
    required this.itemCount,
    required this.category,
    required this.isPro,
    required this.icon,
    this.rating,
  });

  final String id;
  final String orderNumber;
  final String title;
  final String specification;
  final String statusLabel;
  final String dateTimeLabel;
  final double priceEgp;
  final int itemCount;
  final OrderCategory category;
  final bool isPro;
  final IconData icon;
  final int? rating;

  OrderHistoryItem copyWith({int? rating}) {
    return OrderHistoryItem(
      id: id,
      orderNumber: orderNumber,
      title: title,
      specification: specification,
      statusLabel: statusLabel,
      dateTimeLabel: dateTimeLabel,
      priceEgp: priceEgp,
      itemCount: itemCount,
      category: category,
      isPro: isPro,
      icon: icon,
      rating: rating ?? this.rating,
    );
  }
}

/// Sample active vouchers matching Page 34 wireframe.
const List<VoucherItem> defaultActiveVouchers = <VoucherItem>[
  VoucherItem(
    id: 'v-active-1',
    headline: 'EGP 100 off',
    subtitle: 'On your next spare-parts order',
    terms: 'Minimum spend EGP 500 • One use per voucher',
    dateLabel: 'Valid until 28 February 2027',
    code: 'PARTS100',
    status: VouchersTab.active,
  ),
  VoucherItem(
    id: 'v-active-2',
    headline: 'EGP 75 off',
    subtitle: 'On engine oil and filters',
    terms: 'Minimum spend EGP 350 • One use per voucher',
    dateLabel: 'Valid until 15 March 2027',
    code: 'OIL75',
    status: VouchersTab.active,
  ),
];

/// Sample used vouchers matching Page 35 wireframe.
const List<VoucherItem> defaultUsedVouchers = <VoucherItem>[
  VoucherItem(
    id: 'v-used-1',
    headline: 'EGP 100 saved',
    subtitle: 'Spare-parts order discount',
    statusNote: 'Discount applied successfully',
    dateLabel: 'Used on 10 February 2027',
    code: 'WELCOME100',
    footerNote: 'Applied to order #4694475345',
    status: VouchersTab.used,
  ),
  VoucherItem(
    id: 'v-used-2',
    headline: 'EGP 60 saved',
    subtitle: 'Maintenance service discount',
    statusNote: 'Discount applied successfully',
    dateLabel: 'Used on 28 January 2027',
    code: 'SERVICE60',
    footerNote: 'Applied to order #4694404112',
    status: VouchersTab.used,
  ),
];

/// Sample expired vouchers matching Page 36 wireframe.
const List<VoucherItem> defaultExpiredVouchers = <VoucherItem>[
  VoucherItem(
    id: 'v-exp-1',
    headline: 'EGP 150 off',
    subtitle: 'On a car battery order',
    terms: 'Minimum spend EGP 1,000 • One use per voucher',
    dateLabel: 'Expired on 31 January 2027',
    code: 'BATTERY150',
    footerNote: 'This voucher can no longer be used.',
    status: VouchersTab.expired,
  ),
  VoucherItem(
    id: 'v-exp-2',
    headline: 'EGP 50 off',
    subtitle: 'On your next spare-parts order',
    terms: 'Minimum spend EGP 300 • One use per voucher',
    dateLabel: 'Expired on 15 January 2027',
    code: 'PARTS50',
    footerNote: 'This voucher can no longer be used.',
    status: VouchersTab.expired,
  ),
];

/// Sample order and parts history matching Page 37 wireframe.
const List<OrderHistoryItem> defaultOrderHistory = <OrderHistoryItem>[
  OrderHistoryItem(
    id: 'ord-1',
    orderNumber: '4694475345',
    title: 'Bosch Front Ceramic Brake Pads (Set of 4)',
    specification: 'OEM Part #0986494653 • Toyota Corolla (2022) • Qty: 1 set',
    statusLabel: 'Delivered',
    dateTimeLabel: 'Nov 03 • 10:51am',
    priceEgp: 2450.00,
    itemCount: 1,
    category: OrderCategory.spareParts,
    isPro: true,
    icon: Icons.album_outlined,
    rating: 5,
  ),
  OrderHistoryItem(
    id: 'ord-2',
    orderNumber: '4694404112',
    title: 'Mobil 1 ESP 5W-30 Fully Synthetic Engine Oil (4L) + OEM Oil Filter',
    specification: 'Specification: API SP / ACEA C3 • Qty: 1 Pack',
    statusLabel: 'Delivered',
    dateTimeLabel: 'Nov 03 • 10:06am',
    priceEgp: 1850.00,
    itemCount: 1,
    category: OrderCategory.spareParts,
    isPro: true,
    icon: Icons.opacity_outlined,
    rating: null,
  ),
  OrderHistoryItem(
    id: 'ord-3',
    orderNumber: '4694318804',
    title: 'Varta Silver Dynamic AGM Battery (70Ah)',
    specification: '12V 70Ah 760A • Toyota Corolla (2022) • Qty: 1 unit',
    statusLabel: 'Delivered',
    dateTimeLabel: 'Oct 28 • 7:29pm',
    priceEgp: 4200.00,
    itemCount: 1,
    category: OrderCategory.spareParts,
    isPro: true,
    icon: Icons.battery_charging_full_outlined,
    rating: 4,
  ),
  OrderHistoryItem(
    id: 'ord-4',
    orderNumber: '4694190221',
    title: 'Periodic 40,000 km Maintenance & Inspection',
    specification: 'Al-Nour Auto Care • New Cairo • Toyota Corolla (2022)',
    statusLabel: 'Completed',
    dateTimeLabel: 'Oct 14 • 2:15pm',
    priceEgp: 1650.00,
    itemCount: 1,
    category: OrderCategory.maintenance,
    isPro: false,
    icon: Icons.build_outlined,
    rating: 5,
  ),
];

/// Formats an EGP currency value with thousands separators and two decimals.
String formatEgp(double amount) {
  final String fixed = amount.toStringAsFixed(2);
  final List<String> parts = fixed.split('.');
  final String integerPart = parts[0];
  final String decimalPart = parts[1];

  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < integerPart.length; i++) {
    final int remaining = integerPart.length - i;
    buffer.write(integerPart[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(',');
    }
  }
  return 'EGP $buffer.$decimalPart';
}
