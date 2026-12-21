import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';
import '../widgets/home_location_header.dart';
import '../widgets/mechanic_list_card.dart';
import '../widgets/tsl7tk_bottom_nav.dart';

enum _MechanicSortMode { closest, highestRated, lowestPrice }

/// Page 6: Mechanics listing and filter screen.
class MechanicsScreen extends StatefulWidget {
  const MechanicsScreen({super.key});

  @override
  State<MechanicsScreen> createState() => _MechanicsScreenState();
}

class _MechanicsScreenState extends State<MechanicsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedLocation = kDefaultLocation;
  String _searchQuery = '';
  bool _onlyTopRated = false;
  bool _onlyOpenNow = false;
  bool _sortByPrice = false;
  String _selectedServiceType = kMechanicServiceTypes.first;
  _MechanicSortMode _sortMode = _MechanicSortMode.closest;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MechanicProfile> get _filteredMechanics {
    final String q = _searchQuery.trim().toLowerCase();
    final List<MechanicProfile> results = kSampleMechanics.where((
      MechanicProfile mechanic,
    ) {
      if (_onlyTopRated && !mechanic.isTopRated) {
        return false;
      }
      if (_onlyOpenNow && !mechanic.isOpen) {
        return false;
      }
      if (_selectedServiceType != kMechanicServiceTypes.first &&
          !mechanic.servicesTags.contains(_selectedServiceType)) {
        return false;
      }
      if (q.isNotEmpty) {
        final bool nameMatch = mechanic.name.toLowerCase().contains(q);
        final bool areaMatch = mechanic.area.toLowerCase().contains(q);
        final bool tagMatch = mechanic.servicesTags.any(
          (String tag) => tag.toLowerCase().contains(q),
        );
        final bool brandMatch = mechanic.specializedBrands.any(
          (String brand) => brand.toLowerCase().contains(q),
        );
        return nameMatch || areaMatch || tagMatch || brandMatch;
      }
      return true;
    }).toList();

    switch (_sortMode) {
      case _MechanicSortMode.closest:
        results.sort(
          (MechanicProfile a, MechanicProfile b) =>
              a.distanceKm.compareTo(b.distanceKm),
        );
      case _MechanicSortMode.highestRated:
        results.sort(
          (MechanicProfile a, MechanicProfile b) =>
              b.rating.compareTo(a.rating),
        );
      case _MechanicSortMode.lowestPrice:
        results.sort(
          (MechanicProfile a, MechanicProfile b) =>
              a.priceLevel.compareTo(b.priceLevel),
        );
    }

    return results;
  }

  String get _sortLabel {
    switch (_sortMode) {
      case _MechanicSortMode.closest:
        return 'Closest';
      case _MechanicSortMode.highestRated:
        return 'Top rated';
      case _MechanicSortMode.lowestPrice:
        return 'Lowest price';
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<MechanicProfile> mechanics = _filteredMechanics;

    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      bottomNavigationBar: const Tsl7tkBottomNav(currentIndex: 1),
      body: Column(
        children: <Widget>[
          HomeLocationHeader(
            showBackButton: true,
            title: 'Mechanics',
            location: _selectedLocation,
            activeVehicle: kDefaultActiveVehicle,
            searchController: _searchController,
            searchHint: 'Search mechanics by name, area, or service',
            onSearchChanged: (String value) =>
                setState(() => _searchQuery = value),
            onSearchClear: _searchQuery.isNotEmpty
                ? () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  }
                : null,
            onLocationTap: () => _showLocationSheet(context),
            onSwitchVehicle: () =>
                Navigator.of(context).pushNamed(AppRoutes.switchVehicle),
            onNotificationsTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.notifications),
            onCartTap: () => _showInfoSnack(
              context,
              'Your cart is empty. Browse spare parts to add items.',
            ),
            onFilterTap: () => _showServiceTypeSheet(context),
          ),
          // Horizontal filter chips row
          Container(
            color: Tsl7tkColors.white,
            padding: const EdgeInsets.symmetric(vertical: Tsl7tkSpacing.sm),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: Tsl7tkSpacing.screenHorizontal,
              child: Row(
                children: <Widget>[
                  Tsl7tkFilterChip(
                    label: 'Nearest',
                    icon: Icons.near_me_outlined,
                    selected: _sortMode == _MechanicSortMode.closest,
                    onSelected: (_) => setState(() {
                      _sortMode = _MechanicSortMode.closest;
                      _sortByPrice = false;
                    }),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: 'Top rated',
                    icon: Icons.star_outline_rounded,
                    selected: _onlyTopRated,
                    onSelected: (bool value) =>
                        setState(() => _onlyTopRated = value),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: 'Open now',
                    icon: Icons.schedule_outlined,
                    selected: _onlyOpenNow,
                    onSelected: (bool value) =>
                        setState(() => _onlyOpenNow = value),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: 'Price',
                    icon: Icons.payments_outlined,
                    selected: _sortByPrice,
                    onSelected: (bool value) => setState(() {
                      _sortByPrice = value;
                      _sortMode = value
                          ? _MechanicSortMode.lowestPrice
                          : _MechanicSortMode.closest;
                    }),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Tsl7tkFilterChip(
                    label: _selectedServiceType == kMechanicServiceTypes.first
                        ? 'Service type'
                        : _selectedServiceType,
                    icon: Icons.build_outlined,
                    selected:
                        _selectedServiceType != kMechanicServiceTypes.first,
                    onSelected: (_) => _showServiceTypeSheet(context),
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                Tsl7tkSpacing.lg,
                Tsl7tkSpacing.md,
                Tsl7tkSpacing.lg,
                Tsl7tkSpacing.xl,
              ),
              children: <Widget>[
                // Results count + sort header
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Wrap(
                        spacing: Tsl7tkSpacing.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Text(
                            'Mechanics in Cairo',
                            style: Tsl7tkTypography.title.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Tsl7tkSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Tsl7tkColors.infoBackground,
                              borderRadius: Tsl7tkRadius.pillBorder,
                            ),
                            child: Text(
                              '${mechanics.length} found',
                              style: Tsl7tkTypography.labelSmall.copyWith(
                                color: Tsl7tkColors.navy,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _cycleSortMode,
                      style: TextButton.styleFrom(
                        foregroundColor: Tsl7tkColors.navy,
                        minimumSize: const Size(0, Tsl7tkSizes.minTouchTarget),
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.sm,
                        ),
                      ),
                      icon: const Icon(Icons.swap_vert_rounded, size: 18),
                      label: Text(
                        'Sort: $_sortLabel',
                        style: Tsl7tkTypography.labelSmall.copyWith(
                          color: Tsl7tkColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                if (mechanics.isEmpty) ...<Widget>[
                  const SizedBox(height: Tsl7tkSpacing.md),
                  const Tsl7tkAlert(
                    message:
                        'No mechanics match your current filters. Clear filters to see all nearby workshops.',
                    variant: Tsl7tkAlertVariant.info,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                  Tsl7tkButton(
                    label: 'Clear filters',
                    variant: Tsl7tkButtonVariant.secondary,
                    isFullWidth: true,
                    onPressed: _clearFilters,
                  ),
                ] else
                  ...mechanics.map(
                    (MechanicProfile mechanic) => Padding(
                      padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                      child: MechanicListCard(
                        mechanic: mechanic,
                        onTap: () => Navigator.of(context).pushNamed(
                          AppRoutes.mechanicInfo,
                          arguments: mechanic,
                        ),
                        onCall: () => _showCallSheet(context, mechanic),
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

  void _cycleSortMode() {
    setState(() {
      switch (_sortMode) {
        case _MechanicSortMode.closest:
          _sortMode = _MechanicSortMode.highestRated;
          _sortByPrice = false;
        case _MechanicSortMode.highestRated:
          _sortMode = _MechanicSortMode.lowestPrice;
          _sortByPrice = true;
        case _MechanicSortMode.lowestPrice:
          _sortMode = _MechanicSortMode.closest;
          _sortByPrice = false;
      }
    });
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _onlyTopRated = false;
      _onlyOpenNow = false;
      _sortByPrice = false;
      _selectedServiceType = kMechanicServiceTypes.first;
      _sortMode = _MechanicSortMode.closest;
    });
  }

  void _showServiceTypeSheet(BuildContext context) {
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.sm,
                ),
                child: Text(
                  'Filter by service type',
                  style: Tsl7tkTypography.headlineMedium,
                ),
              ),
              const Divider(),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: kMechanicServiceTypes.length,
                  separatorBuilder: (_, _) => const Divider(indent: 16),
                  itemBuilder: (BuildContext context, int index) {
                    final String type = kMechanicServiceTypes[index];
                    final bool isSelected = type == _selectedServiceType;
                    return ListTile(
                      minTileHeight: Tsl7tkSizes.minTouchTarget,
                      title: Text(
                        type,
                        style: Tsl7tkTypography.bodyLarge.copyWith(
                          color: isSelected
                              ? Tsl7tkColors.darkRed
                              : Tsl7tkColors.charcoal,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Tsl7tkColors.darkRed,
                            )
                          : null,
                      onTap: () {
                        setState(() => _selectedServiceType = type);
                        Navigator.of(sheetContext).pop();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLocationSheet(BuildContext context) {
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.sm,
                ),
                child: Text(
                  'Choose your area',
                  style: Tsl7tkTypography.headlineMedium,
                ),
              ),
              const Divider(),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: kCairoAreas.length,
                  separatorBuilder: (_, _) => const Divider(indent: 16),
                  itemBuilder: (BuildContext context, int index) {
                    final String area = kCairoAreas[index];
                    final bool isSelected = area == _selectedLocation;
                    return ListTile(
                      minTileHeight: Tsl7tkSizes.minTouchTarget,
                      leading: Icon(
                        Icons.location_on_outlined,
                        color: isSelected
                            ? Tsl7tkColors.darkRed
                            : Tsl7tkColors.navy,
                      ),
                      title: Text(
                        area,
                        style: Tsl7tkTypography.bodyLarge.copyWith(
                          color: isSelected
                              ? Tsl7tkColors.darkRed
                              : Tsl7tkColors.charcoal,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        setState(() => _selectedLocation = area);
                        Navigator.of(sheetContext).pop();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCallSheet(BuildContext context, MechanicProfile mechanic) {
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  mechanic.name,
                  style: Tsl7tkTypography.headlineMedium,
                ),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  mechanic.phoneNumber,
                  style: Tsl7tkTypography.title.copyWith(
                    color: Tsl7tkColors.navy,
                  ),
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkButton(
                  label: 'Call workshop',
                  leadingIcon: Icons.phone_outlined,
                  isFullWidth: true,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    _showInfoSnack(
                      context,
                      'Calling ${mechanic.name} (${mechanic.phoneNumber})...',
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInfoSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
