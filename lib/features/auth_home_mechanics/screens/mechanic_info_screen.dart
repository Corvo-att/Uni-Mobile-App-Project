import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';

/// Page 7: Mechanic Info / Provider Detail screen.
class MechanicInfoScreen extends StatefulWidget {
  const MechanicInfoScreen({
    super.key,
    required this.mechanic,
  });

  final MechanicProfile mechanic;

  @override
  State<MechanicInfoScreen> createState() => _MechanicInfoScreenState();
}

class _MechanicInfoScreenState extends State<MechanicInfoScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _isFavorite = false;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging &&
          _selectedTabIndex != _tabController.index) {
        setState(() => _selectedTabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MechanicProfile mechanic = widget.mechanic;

    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Tsl7tkColors.white,
          border: Border(
            top: BorderSide(color: Tsl7tkColors.chipBorder, width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              Tsl7tkSpacing.lg,
              Tsl7tkSpacing.md,
              Tsl7tkSpacing.lg,
              Tsl7tkSpacing.md,
            ),
            child: Tsl7tkButton(
              label: 'Book a service',
              variant: Tsl7tkButtonVariant.accent,
              leadingIcon: Icons.calendar_today_outlined,
              isFullWidth: true,
              onPressed: () => _showBookingSheet(context, mechanic),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Hero workshop banner + overlapping identity sheet
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                // Navy hero photo placeholder with subtle overlay
                Container(
                  height: 220,
                  width: double.infinity,
                  color: Tsl7tkColors.navy,
                  child: Stack(
                    children: <Widget>[
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              mechanic.icon,
                              size: 64,
                              color: Tsl7tkColors.white.withValues(alpha: 0.25),
                            ),
                            const SizedBox(height: Tsl7tkSpacing.sm),
                            Text(
                              mechanic.area,
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.white.withValues(
                                  alpha: 0.65,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Subtle navy gradient overlay (allowed by Design.md §6 & §8)
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: <Color>[
                                Tsl7tkColors.navyDark1.withValues(alpha: 0.5),
                                Colors.transparent,
                                Tsl7tkColors.navyDark1.withValues(alpha: 0.72),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Floating top bar buttons: Back, Favorite, Share
                      SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Tsl7tkSpacing.md,
                            vertical: Tsl7tkSpacing.sm,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              _HeroCircleButton(
                                icon: Icons.arrow_back_rounded,
                                tooltip: 'Back',
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              Row(
                                children: <Widget>[
                                  _HeroCircleButton(
                                    icon: _isFavorite
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    tooltip: _isFavorite
                                        ? 'Remove from favorites'
                                        : 'Save workshop',
                                    iconColor: _isFavorite
                                        ? Tsl7tkColors.darkRed
                                        : Tsl7tkColors.white,
                                    onPressed: () {
                                      setState(
                                        () => _isFavorite = !_isFavorite,
                                      );
                                      _showInfoSnack(
                                        context,
                                        _isFavorite
                                            ? 'Saved ${mechanic.name} to favorites.'
                                            : 'Removed ${mechanic.name} from favorites.',
                                      );
                                    },
                                  ),
                                  const SizedBox(width: Tsl7tkSpacing.sm),
                                  _HeroCircleButton(
                                    icon: Icons.share_outlined,
                                    tooltip: 'Share workshop',
                                    onPressed: () => _showInfoSnack(
                                      context,
                                      'Shared ${mechanic.name} link.',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Overlapping white sheet
                Container(
                  margin: const EdgeInsets.only(top: 184),
                  padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
                  decoration: const BoxDecoration(
                    color: Tsl7tkColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Status pill + distance
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Tsl7tkSpacing.md,
                                  vertical: Tsl7tkSpacing.xs,
                                ),
                                decoration: BoxDecoration(
                                  color: mechanic.isOpen
                                      ? Tsl7tkColors.successBackground
                                      : Tsl7tkColors.errorBackground,
                                  borderRadius: Tsl7tkRadius.pillBorder,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Icon(
                                      mechanic.isOpen
                                          ? Icons.check_circle_outline_rounded
                                          : Icons.schedule_outlined,
                                      size: 14,
                                      color: mechanic.isOpen
                                          ? Tsl7tkColors.green
                                          : Tsl7tkColors.darkRed,
                                    ),
                                    const SizedBox(width: Tsl7tkSpacing.xs),
                                    Flexible(
                                      child: Text(
                                        mechanic.hoursSummary,
                                        style: Tsl7tkTypography.labelSmall
                                            .copyWith(
                                              color: mechanic.isOpen
                                                  ? Tsl7tkColors.green
                                                  : Tsl7tkColors.darkRed,
                                            ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.sm),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(
                                Icons.near_me_outlined,
                                size: 16,
                                color: Tsl7tkColors.navy,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${mechanic.distanceKm.toStringAsFixed(1)} km',
                                style: Tsl7tkTypography.labelSmall.copyWith(
                                  color: Tsl7tkColors.navy,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      // Identity row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  mechanic.name,
                                  style: Tsl7tkTypography.headlineLarge,
                                ),
                                const SizedBox(height: Tsl7tkSpacing.xs),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Padding(
                                      padding: EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.location_on_outlined,
                                        size: 16,
                                        color: Tsl7tkColors.navy,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        mechanic.address,
                                        style: Tsl7tkTypography.bodyMedium
                                            .copyWith(
                                              color: Tsl7tkColors.charcoal
                                                  .withValues(alpha: 0.78),
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.md),
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Tsl7tkColors.navy,
                              borderRadius: Tsl7tkRadius.cardBorder,
                            ),
                            child: const Icon(
                              Icons.directions_car_outlined,
                              color: Tsl7tkColors.white,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      // Rating + badges
                      Tsl7tkRatingRow(
                        rating: mechanic.rating,
                        reviewCount: mechanic.reviewCount,
                      ),
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      Wrap(
                        spacing: Tsl7tkSpacing.sm,
                        runSpacing: Tsl7tkSpacing.sm,
                        children: <Widget>[
                          if (mechanic.isVerified)
                            const Tsl7tkBadge.verified(
                              label: 'Verified workshop',
                            ),
                          if (mechanic.isTopRated)
                            const Tsl7tkBadge.topRated(),
                          if (mechanic.isPartner)
                            const Tsl7tkBadge(
                              label: 'Tsl7tk partner',
                              foregroundColor: Tsl7tkColors.navy,
                              backgroundColor: Tsl7tkColors.infoBackground,
                              icon: Icons.workspace_premium_outlined,
                            ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      const Text(
                        'Specialized brands',
                        style: Tsl7tkTypography.labelSmall,
                      ),
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      Wrap(
                        spacing: Tsl7tkSpacing.sm,
                        runSpacing: Tsl7tkSpacing.sm,
                        children: mechanic.specializedBrands
                            .map(
                              (String brand) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Tsl7tkSpacing.md,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Tsl7tkColors.lightGray,
                                  borderRadius: Tsl7tkRadius.pillBorder,
                                  border: Border.all(
                                    color: Tsl7tkColors.chipBorder,
                                  ),
                                ),
                                child: Text(
                                  brand,
                                  style: Tsl7tkTypography.labelSmall.copyWith(
                                    color: Tsl7tkColors.charcoal,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      // Quick Action Row (Call, Chat, Directions)
                      Tsl7tkQuickActionRow(
                        onCall: () => _showInfoSnack(
                          context,
                          'Calling ${mechanic.name}: ${mechanic.phoneNumber}',
                        ),
                        onChat: () => _showInfoSnack(
                          context,
                          'Opening chat with ${mechanic.name}...',
                        ),
                        onDirections: () => _showInfoSnack(
                          context,
                          'Directions to ${mechanic.address}',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(),
            // Tabs: About, Services & pricing, Reviews
            Container(
              color: Tsl7tkColors.white,
              child: TabBar(
                controller: _tabController,
                onTap: (int index) => setState(() => _selectedTabIndex = index),
                tabs: const <Tab>[
                  Tab(text: 'About'),
                  Tab(text: 'Services & pricing'),
                  Tab(text: 'Reviews'),
                ],
              ),
            ),
            // Tab content
            Padding(
              padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
              child: _buildSelectedTab(mechanic),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedTab(MechanicProfile mechanic) {
    switch (_selectedTabIndex) {
      case 0:
        return _AboutTab(mechanic: mechanic);
      case 1:
        return _ServicesTab(
          mechanic: mechanic,
          onBookService: (MechanicServiceItem service) =>
              _showBookingSheet(context, mechanic, preselected: service),
        );
      case 2:
        return _ReviewsTab(mechanic: mechanic);
      default:
        return _AboutTab(mechanic: mechanic);
    }
  }

  void _showBookingSheet(
    BuildContext context,
    MechanicProfile mechanic, {
    MechanicServiceItem? preselected,
  }) {
    MechanicServiceItem selectedService = preselected ?? mechanic.services.first;
    String selectedSlot = 'Tomorrow · 10:00 am';
    const List<String> slots = <String>[
      'Today · 4:00 pm',
      'Tomorrow · 10:00 am',
      'Tomorrow · 2:00 pm',
      'Wed · 11:00 am',
    ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  MediaQuery.of(sheetContext).viewInsets.bottom +
                      Tsl7tkSpacing.lg,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      'Book a service',
                      style: Tsl7tkTypography.headlineMedium,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(
                      '${mechanic.name} · $kDefaultActiveVehicle',
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    const Text(
                      'Select service',
                      style: Tsl7tkTypography.labelSmall,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    ...mechanic.services.take(3).map(
                          (MechanicServiceItem service) {
                            final bool isSelected = service == selectedService;
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: Tsl7tkSpacing.sm,
                              ),
                              child: InkWell(
                                onTap: () => setSheetState(
                                  () => selectedService = service,
                                ),
                                borderRadius: Tsl7tkRadius.buttonBorder,
                                child: Container(
                                  padding: const EdgeInsets.all(
                                    Tsl7tkSpacing.md,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Tsl7tkColors.infoBackground
                                        : Tsl7tkColors.lightGray,
                                    borderRadius: Tsl7tkRadius.buttonBorder,
                                    border: Border.all(
                                      color: isSelected
                                          ? Tsl7tkColors.navy
                                          : Tsl7tkColors.chipBorder,
                                      width: isSelected ? 1.5 : 1,
                                    ),
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      Icon(
                                        isSelected
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        color: Tsl7tkColors.navy,
                                        size: 20,
                                      ),
                                      const SizedBox(width: Tsl7tkSpacing.sm),
                                      Expanded(
                                        child: Text(
                                          service.name,
                                          style: Tsl7tkTypography.labelLarge,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        'EGP ${service.priceEgp}',
                                        style: Tsl7tkTypography.labelLarge
                                            .copyWith(color: Tsl7tkColors.navy),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    const Text(
                      'Preferred time',
                      style: Tsl7tkTypography.labelSmall,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    Wrap(
                      spacing: Tsl7tkSpacing.sm,
                      runSpacing: Tsl7tkSpacing.xs,
                      children: slots.map((String slot) {
                        return Tsl7tkFilterChip(
                          label: slot,
                          selected: slot == selectedSlot,
                          onSelected: (_) =>
                              setSheetState(() => selectedSlot = slot),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    Tsl7tkButton(
                      label: 'Confirm request',
                      variant: Tsl7tkButtonVariant.accent,
                      isFullWidth: true,
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _showInfoSnack(
                          this.context,
                          'Request confirmed! ${selectedService.name} at ${mechanic.name} ($selectedSlot).',
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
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

class _HeroCircleButton extends StatelessWidget {
  const _HeroCircleButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.iconColor = Tsl7tkColors.white,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: Tsl7tkSizes.minTouchTarget,
            height: Tsl7tkSizes.minTouchTarget,
            child: Center(
              child: Container(
                width: Tsl7tkSizes.iconButtonDiameter,
                height: Tsl7tkSizes.iconButtonDiameter,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.navyDark1.withValues(alpha: 0.78),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Tsl7tkColors.white.withValues(alpha: 0.25),
                  ),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab({required this.mechanic});

  final MechanicProfile mechanic;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _InfoCard(
          title: 'About the center',
          child: Text(
            mechanic.about,
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.88),
            ),
          ),
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        _InfoCard(
          title: 'Workshop highlights',
          child: Column(
            children: mechanic.highlights
                .map(
                  (String highlight) => Padding(
                    padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.check_circle_outline_rounded,
                          color: Tsl7tkColors.green,
                          size: 20,
                        ),
                        const SizedBox(width: Tsl7tkSpacing.sm),
                        Expanded(
                          child: Text(
                            highlight,
                            style: Tsl7tkTypography.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        _InfoCard(
          title: 'Opening hours',
          child: Column(
            children: mechanic.weeklyHours.entries
                .map(
                  (MapEntry<String, String> entry) => Padding(
                    padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          entry.key,
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          entry.value,
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.charcoal.withValues(
                              alpha: 0.78,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _ServicesTab extends StatelessWidget {
  const _ServicesTab({
    required this.mechanic,
    required this.onBookService,
  });

  final MechanicProfile mechanic;
  final ValueChanged<MechanicServiceItem> onBookService;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: mechanic.services
          .map(
            (MechanicServiceItem service) => Padding(
              padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
              child: Container(
                padding: Tsl7tkSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.cardBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            service.name,
                            style: Tsl7tkTypography.title,
                          ),
                        ),
                        const SizedBox(width: Tsl7tkSpacing.sm),
                        Text(
                          'EGP ${service.priceEgp}',
                          style: Tsl7tkTypography.title.copyWith(
                            color: Tsl7tkColors.navy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(
                      service.description,
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(
                              Icons.schedule_outlined,
                              size: 16,
                              color: Tsl7tkColors.navy,
                            ),
                            const SizedBox(width: Tsl7tkSpacing.xs),
                            Text(
                              'Est. ${service.durationLabel}',
                              style: Tsl7tkTypography.bodySmall.copyWith(
                                color: Tsl7tkColors.navy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Tsl7tkButton(
                          label: 'Select',
                          variant: Tsl7tkButtonVariant.textLink,
                          onPressed: () => onBookService(service),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  const _ReviewsTab({required this.mechanic});

  final MechanicProfile mechanic;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Summary card with progress bars
        Container(
          padding: Tsl7tkSpacing.cardPadding,
          decoration: BoxDecoration(
            color: Tsl7tkColors.white,
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder),
          ),
          child: Row(
            children: <Widget>[
              Column(
                children: <Widget>[
                  Text(
                    mechanic.rating.toStringAsFixed(1),
                    style: Tsl7tkTypography.display.copyWith(
                      color: Tsl7tkColors.navy,
                    ),
                  ),
                  Text(
                    '${mechanic.reviewCount} reviews',
                    style: Tsl7tkTypography.bodySmall,
                  ),
                ],
              ),
              const SizedBox(width: Tsl7tkSpacing.xl),
              const Expanded(
                child: Column(
                  children: <Widget>[
                    _RatingBarRow(label: '5', value: 0.78),
                    SizedBox(height: Tsl7tkSpacing.xs),
                    _RatingBarRow(label: '4', value: 0.16),
                    SizedBox(height: Tsl7tkSpacing.xs),
                    _RatingBarRow(label: '3', value: 0.04),
                    SizedBox(height: Tsl7tkSpacing.xs),
                    _RatingBarRow(label: '2', value: 0.01),
                    SizedBox(height: Tsl7tkSpacing.xs),
                    _RatingBarRow(label: '1', value: 0.01),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        ...mechanic.reviews.map(
          (MechanicReview review) => Padding(
            padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
            child: Container(
              padding: Tsl7tkSpacing.cardPadding,
              decoration: BoxDecoration(
                color: Tsl7tkColors.white,
                borderRadius: Tsl7tkRadius.cardBorder,
                border: Border.all(color: Tsl7tkColors.chipBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Tsl7tkColors.infoBackground,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          review.authorName.isNotEmpty
                              ? review.authorName[0].toUpperCase()
                              : '?',
                          style: Tsl7tkTypography.labelLarge.copyWith(
                            color: Tsl7tkColors.navy,
                          ),
                        ),
                      ),
                      const SizedBox(width: Tsl7tkSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              review.authorName,
                              style: Tsl7tkTypography.labelLarge,
                            ),
                            Text(
                              '${review.dateLabel} · ${review.serviceTag}',
                              style: Tsl7tkTypography.bodySmall.copyWith(
                                color: Tsl7tkColors.charcoal.withValues(
                                  alpha: 0.72,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (review.isVerifiedVisit)
                        const Tsl7tkBadge.verified(label: 'Verified'),
                    ],
                  ),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Tsl7tkRatingRow(rating: review.rating, reviewCount: 1),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Text(
                    review.comment,
                    style: Tsl7tkTypography.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RatingBarRow extends StatelessWidget {
  const _RatingBarRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: 14,
          child: Text(label, style: Tsl7tkTypography.labelSmall),
        ),
        const SizedBox(width: Tsl7tkSpacing.sm),
        Expanded(
          child: Tsl7tkProgressBar(
            value: value,
            variant: Tsl7tkProgressVariant.attention,
            semanticLabel: '$label star rating proportion',
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: Tsl7tkTypography.title),
          const SizedBox(height: Tsl7tkSpacing.sm),
          child,
        ],
      ),
    );
  }
}
