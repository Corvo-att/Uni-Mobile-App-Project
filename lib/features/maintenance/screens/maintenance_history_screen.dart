import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Maintenance history: next service, yearly totals, and past records.
class MaintenanceHistoryScreen extends StatefulWidget {
  const MaintenanceHistoryScreen({super.key});

  @override
  State<MaintenanceHistoryScreen> createState() => _MaintenanceHistoryState();
}

class _MaintenanceHistoryState extends State<MaintenanceHistoryScreen> {
  String _category = 'All';

  static const List<String> _categories = [
    'All', 'Oil', 'Brakes', 'Tires', 'Inspection', //
  ];

  static const List<_Record> _records = [
    _Record('Periodic maintenance', 'Inspection', Icons.fact_check_outlined,
        '12 Nov 2026 · 41,300 km', 'El-Motamayez Auto Center, New Cairo',
        'EGP 1,850', ['Engine oil 5W-30', 'Oil filter', 'Air filter', '40-point inspection']),
    _Record('Front brake pads replaced', 'Brakes', Icons.build_outlined,
        '3 Sep 2026 · 36,800 km', 'Nasr Auto Service, Nasr City', 'EGP 1,450',
        ['Front brake pads (set)', 'Brake fluid top-up', 'Road test']),
    _Record('Oil and filter change', 'Oil', Icons.water_drop_outlined,
        '21 Jul 2026 · 32,150 km', 'El-Motamayez Auto Center, New Cairo',
        'EGP 780', ['Engine oil 5W-30', 'Oil filter', 'Washer plug']),
    _Record('Four tires replaced', 'Tires', Icons.speed_rounded,
        '14 Apr 2026 · 27,400 km', 'Cairo Tire Hub, Maadi', 'EGP 6,900',
        ['4 tires 205/55 R16', 'Wheel balancing', 'Alignment check']),
    _Record('Brake fluid flush', 'Brakes', Icons.build_outlined,
        '2 Feb 2026 · 22,900 km', 'Nasr Auto Service, Nasr City', 'EGP 520',
        ['Brake fluid DOT 4', 'Bleeding all four lines']),
  ];

  List<_Record> get _visible => _category == 'All'
      ? _records
      : _records.where((_Record r) => r.category == _category).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Maintenance history'),
      body: Column(children: [
        Expanded(
          child: ListView(padding: Tsl7tkSpacing.screenAll, children: [
            _nextServiceCard(),
            const SizedBox(height: Tsl7tkSpacing.md),
            IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: _statTile('5', 'Services this year')),
                const SizedBox(width: Tsl7tkSpacing.md),
                Expanded(child: _statTile('EGP 11,500', 'Spent this year')),
              ]),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Text('Service records', style: Tsl7tkTypography.headlineMedium),
            const SizedBox(height: Tsl7tkSpacing.md),
            Wrap(spacing: Tsl7tkSpacing.sm, runSpacing: Tsl7tkSpacing.sm, children: [
              for (final String c in _categories)
                Tsl7tkFilterChip(
                  label: c,
                  selected: _category == c,
                  onSelected: (bool on) => setState(() => _category = on ? c : 'All'),
                ),
            ]),
            const SizedBox(height: Tsl7tkSpacing.lg),
            if (_visible.isEmpty)
              _emptyCard()
            else
              for (final _Record r in _visible)
                Padding(
                  padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                  child: _recordCard(r),
                ),
          ]),
        ),
        _bottomBar(context),
      ]),
    );
  }

  Widget _nextServiceCard() => Container(
        width: double.infinity,
        padding: Tsl7tkSpacing.cardPadding,
        decoration: BoxDecoration(
          color: Tsl7tkColors.white,
          borderRadius: Tsl7tkRadius.cardBorder,
          border: Border.all(color: Tsl7tkColors.chipBorder),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text('Next service due', style: Tsl7tkTypography.labelLarge)),
            Text('3,700 km left',
                style: Tsl7tkTypography.labelLarge.copyWith(color: Tsl7tkColors.navy)),
          ]),
          const SizedBox(height: Tsl7tkSpacing.md),
          const Tsl7tkProgressBar(value: 0.82),
          const SizedBox(height: Tsl7tkSpacing.md),
          Text('41,300 km of 45,000 km · around 15 Feb 2027',
              style: Tsl7tkTypography.bodySmall),
        ]),
      );

  Widget _statTile(String value, String label) => Container(
        padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
        decoration: const BoxDecoration(
          color: Tsl7tkColors.navyTint90,
          borderRadius: Tsl7tkRadius.cardBorder,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: Tsl7tkTypography.headlineMedium),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(label, style: Tsl7tkTypography.bodySmall),
        ]),
      );

  Widget _recordCard(_Record r) => Material(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: InkWell(
          onTap: () => _openDetails(r),
          borderRadius: Tsl7tkRadius.cardBorder,
          child: Container(
            padding: Tsl7tkSpacing.cardPadding,
            decoration: BoxDecoration(
              borderRadius: Tsl7tkRadius.cardBorder,
              border: Border.all(color: Tsl7tkColors.chipBorder),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: Tsl7tkSizes.iconButtonDiameter,
                  height: Tsl7tkSizes.iconButtonDiameter,
                  decoration: const BoxDecoration(
                      color: Tsl7tkColors.infoBackground, shape: BoxShape.circle),
                  child: Icon(r.icon, color: Tsl7tkColors.navy, size: 20),
                ),
                const SizedBox(width: Tsl7tkSpacing.md),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.title, style: Tsl7tkTypography.title),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(r.meta, style: Tsl7tkTypography.bodySmall),
                  ]),
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Text(r.cost, style: Tsl7tkTypography.labelLarge),
              ]),
              const SizedBox(height: Tsl7tkSpacing.md),
              Text(r.provider,
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.78))),
            ]),
          ),
        ),
      );

  Widget _emptyCard() => Container(
        width: double.infinity,
        padding: Tsl7tkSpacing.cardPadding,
        decoration: const BoxDecoration(
          color: Tsl7tkColors.lightGray,
          borderRadius: Tsl7tkRadius.cardBorder,
        ),
        child: Column(children: [
          const Icon(Icons.search_off_rounded, color: Tsl7tkColors.gray, size: 28),
          const SizedBox(height: Tsl7tkSpacing.sm),
          Text('No records in this category',
              style: Tsl7tkTypography.title, textAlign: TextAlign.center),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text('Try another category, or add the maintenance you had done.',
              style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
              textAlign: TextAlign.center),
        ]),
      );

  Widget _bottomBar(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: Tsl7tkColors.white,
          border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
                Tsl7tkSpacing.lg, Tsl7tkSpacing.sm, Tsl7tkSpacing.lg, Tsl7tkSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Tsl7tkButton(
                  label: 'Update mileage',
                  variant: Tsl7tkButtonVariant.textLink,
                  onPressed: () => Navigator.of(context).pushNamed(AppRoutes.updateMileage),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Tsl7tkButton(
                  label: 'Add maintenance',
                  isFullWidth: true,
                  onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addMaintenance),
                ),
              ],
            ),
          ),
        ),
      );

  void _openDetails(_Record r) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Tsl7tkRadius.card)),
      ),
      builder: (BuildContext sheet) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.title, style: Tsl7tkTypography.headlineMedium),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(r.meta,
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.78))),
              const SizedBox(height: Tsl7tkSpacing.lg),
              _detailRow('Provider', r.provider),
              _detailRow('Cost', r.cost),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Text('Work done', style: Tsl7tkTypography.title),
              const SizedBox(height: Tsl7tkSpacing.sm),
              for (final String item in r.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.xs),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Icon(Icons.check_circle_outline_rounded,
                        size: 16, color: Tsl7tkColors.green),
                    const SizedBox(width: Tsl7tkSpacing.sm),
                    Expanded(child: Text(item, style: Tsl7tkTypography.bodyMedium)),
                  ]),
                ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkButton(
                label: 'Close',
                variant: Tsl7tkButtonVariant.outlined,
                outlinedColor: Tsl7tkColors.navy,
                isFullWidth: true,
                onPressed: () => Navigator.of(sheet).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(width: 96, child: Text(label, style: Tsl7tkTypography.labelSmall)),
          Expanded(child: Text(value, style: Tsl7tkTypography.bodyMedium)),
        ]),
      );
}

/// One past service, as the screen shows it.
class _Record {
  const _Record(this.title, this.category, this.icon, this.meta, this.provider,
      this.cost, this.items);

  final String title;
  final String category;
  final IconData icon;
  final String meta;
  final String provider;
  final String cost;
  final List<String> items;
}
