import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';
import '../widgets/spare_part_card.dart';
import '../widgets/tsl7tk_bottom_nav.dart';

enum _PartsSortOption {
  nearest('Nearest'),
  lowestPrice('Lowest price'),
  topRated('Top rated');

  const _PartsSortOption(this.label);
  final String label;
}

/// Page 8: Spare Parts catalog & search screen.
class PartsScreen extends StatefulWidget {
  const PartsScreen({super.key});

  @override
  State<PartsScreen> createState() => _PartsScreenState();
}

class _PartsScreenState extends State<PartsScreen> {
  final TextEditingController _searchController = TextEditingController();
  SparePartCategory _selectedCategory = SparePartCategory.all;
  bool _fitsMyVehicleOnly = true;
  _PartsSortOption _sortOption = _PartsSortOption.nearest;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SparePartItem> get _filteredParts {
    final String query = _searchQuery.trim().toLowerCase();
    final List<SparePartItem> items = defaultSpareParts.where((
      SparePartItem part,
    ) {
      if (_selectedCategory != SparePartCategory.all &&
          part.category != _selectedCategory) {
        return false;
      }
      if (_fitsMyVehicleOnly && !part.fitsActiveVehicle) {
        return false;
      }
      if (query.isNotEmpty) {
        final bool matchesName = part.name.toLowerCase().contains(query);
        final bool matchesBrand = part.brand.toLowerCase().contains(query);
        final bool matchesNumber = part.partNumber.toLowerCase().contains(
          query,
        );
        return matchesName || matchesBrand || matchesNumber;
      }
      return true;
    }).toList();

    switch (_sortOption) {
      case _PartsSortOption.nearest:
        items.sort(
          (SparePartItem a, SparePartItem b) =>
              a.distanceKm.compareTo(b.distanceKm),
        );
      case _PartsSortOption.lowestPrice:
        items.sort(
          (SparePartItem a, SparePartItem b) =>
              a.priceEgp.compareTo(b.priceEgp),
        );
      case _PartsSortOption.topRated:
        items.sort(
          (SparePartItem a, SparePartItem b) => b.rating.compareTo(a.rating),
        );
    }

    return items;
  }

  void _cycleSortOption() {
    setState(() {
      const List<_PartsSortOption> values = _PartsSortOption.values;
      _sortOption = values[(_sortOption.index + 1) % values.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<SparePartItem> visibleParts = _filteredParts;

    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      body: Column(
        children: <Widget>[
          _PartsHeader(
            searchController: _searchController,
            onSearchChanged: (String value) =>
                setState(() => _searchQuery = value),
            onSearchCleared: () => setState(() => _searchQuery = ''),
            onLocationTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.savedAddresses),
            onNotificationsTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.notifications),
            onOrdersTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.ordersHistory),
            onSwitchVehicleTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.switchVehicle),
            onFilterTap: _cycleSortOption,
          ),
          Expanded(
            child: ListView(
              padding: Tsl7tkSpacing.screenAll,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'Spare parts',
                        style: Tsl7tkTypography.headlineLarge,
                      ),
                    ),
                    Text(
                      '${visibleParts.length} found',
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: Tsl7tkColors.gray,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  'Find the right fit for your car.',
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                    color: Tsl7tkColors.charcoal,
                  ),
                ),
                const SizedBox(height: Tsl7tkSpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: SparePartCategory.values.map((
                      SparePartCategory category,
                    ) {
                      return Padding(
                        padding: const EdgeInsets.only(right: Tsl7tkSpacing.sm),
                        child: Tsl7tkFilterChip(
                          label: category.label,
                          selected: _selectedCategory == category,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = category),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Row(
                  children: <Widget>[
                    InkWell(
                      onTap: () => setState(
                        () => _fitsMyVehicleOnly = !_fitsMyVehicleOnly,
                      ),
                      borderRadius: Tsl7tkRadius.pillBorder,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: Tsl7tkSpacing.sm,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              _fitsMyVehicleOnly
                                  ? Icons.check_circle_outline_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              size: 18,
                              color: _fitsMyVehicleOnly
                                  ? Tsl7tkColors.green
                                  : Tsl7tkColors.gray,
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            Text(
                              'Fits my vehicle',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.charcoal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: _cycleSortOption,
                      borderRadius: Tsl7tkRadius.pillBorder,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.sm,
                          vertical: Tsl7tkSpacing.sm,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(
                              Icons.swap_vert_rounded,
                              size: 18,
                              color: Tsl7tkColors.navy,
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            Text(
                              'Sort: ${_sortOption.label}',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.navy,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                if (visibleParts.isEmpty)
                  Tsl7tkSectionPlaceholder(
                    icon: Icons.search_off_rounded,
                    title: 'No matching spare parts',
                    description:
                        'Try clearing your search or switching category filters.',
                    primaryActionLabel: 'Reset filters',
                    onPrimaryAction: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                        _selectedCategory = SparePartCategory.all;
                        _fitsMyVehicleOnly = false;
                      });
                    },
                  )
                else
                  ...visibleParts.map(
                    (SparePartItem part) => Padding(
                      padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                      child: SparePartCard(
                        part: part,
                        onViewPart: () => Navigator.of(
                          context,
                        ).pushNamed(AppRoutes.partInfo, arguments: part),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const Tsl7tkBottomNav(
        activeTab: Tsl7tkNavTab.spareParts,
      ),
    );
  }
}

class _PartsHeader extends StatelessWidget {
  const _PartsHeader({
    required this.searchController,
    required this.onSearchChanged,
    required this.onSearchCleared,
    required this.onLocationTap,
    required this.onNotificationsTap,
    required this.onOrdersTap,
    required this.onSwitchVehicleTap,
    required this.onFilterTap,
  });

  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchCleared;
  final VoidCallback onLocationTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onOrdersTap;
  final VoidCallback onSwitchVehicleTap;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Tsl7tkColors.navy,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.sm,
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.lg,
          ),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: InkWell(
                      onTap: onLocationTap,
                      borderRadius: Tsl7tkRadius.pillBorder,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: Tsl7tkSpacing.xs,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(
                              Icons.location_on_outlined,
                              size: 18,
                              color: Tsl7tkColors.white,
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            Flexible(
                              child: Text(
                                'Nasr City, Cairo',
                                overflow: TextOverflow.ellipsis,
                                style: Tsl7tkTypography.labelLarge.copyWith(
                                  color: Tsl7tkColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 18,
                              color: Tsl7tkColors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: onNotificationsTap,
                    tooltip: 'Notifications',
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: Tsl7tkColors.white,
                    ),
                  ),
                  IconButton(
                    onPressed: onOrdersTap,
                    tooltip: 'Your orders',
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Tsl7tkColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsl7tkSpacing.md,
                  vertical: Tsl7tkSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.navyDark1,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.directions_car_outlined,
                      size: 18,
                      color: Tsl7tkColors.white,
                    ),
                    const SizedBox(width: Tsl7tkSpacing.sm),
                    Expanded(
                      child: Text(
                        'Active Vehicle: Hyundai Elantra 2017',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: Tsl7tkColors.white,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: onSwitchVehicleTap,
                      borderRadius: Tsl7tkRadius.pillBorder,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.sm,
                          vertical: 2,
                        ),
                        child: Text(
                          'switch',
                          style: Tsl7tkTypography.labelSmall.copyWith(
                            color: Tsl7tkColors.infoBackground,
                            decoration: TextDecoration.underline,
                            decorationColor: Tsl7tkColors.infoBackground,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Tsl7tkSearchField(
                      controller: searchController,
                      hintText: 'Search by part name or number',
                      onChanged: onSearchChanged,
                      onClear: onSearchCleared,
                    ),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkCircleIconButton(
                    icon: Icons.tune_rounded,
                    tooltip: 'Sort parts',
                    variant: Tsl7tkCircleIconVariant.navy,
                    onPressed: onFilterTap,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
