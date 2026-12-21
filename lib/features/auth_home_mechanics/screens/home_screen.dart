import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';
import '../widgets/home_location_header.dart';
import '../widgets/mechanic_list_card.dart';
import '../widgets/tsl7tk_bottom_nav.dart';

/// Page 5: Home Page screen.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedLocation = kDefaultLocation;
  final String _activeVehicle = kDefaultActiveVehicle;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      bottomNavigationBar: const Tsl7tkBottomNav(currentIndex: 0),
      body: Column(
        children: <Widget>[
          HomeLocationHeader(
            location: _selectedLocation,
            activeVehicle: _activeVehicle,
            headline: 'What does your car need today?',
            searchController: _searchController,
            onLocationTap: () => _showLocationSheet(context),
            onSwitchVehicle: () =>
                Navigator.of(context).pushNamed(AppRoutes.switchVehicle),
            onNotificationsTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.notifications),
            onCartTap: () => _showInfoSnack(
              context,
              'Your cart is empty. Browse spare parts to add items.',
            ),
            onFilterTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.mechanics),
            onSearchSubmitted: (String query) {
              Navigator.of(context).pushNamed(AppRoutes.mechanics);
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                Tsl7tkSpacing.lg,
                Tsl7tkSpacing.lg,
                Tsl7tkSpacing.lg,
                Tsl7tkSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Marketing highlight panel (Design.md §6)
                  _MarketingBanner(
                    onExplorePressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.mechanics),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  // Services section (3 cards matching Page 5 wireframe)
                  const Text(
                    'Services',
                    style: Tsl7tkTypography.headlineMedium,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Expanded(
                          child: _CompactServiceTile(
                            icon: Icons.build_outlined,
                            title: 'Find a mechanic',
                            onTap: () => Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.mechanics),
                          ),
                        ),
                        const SizedBox(width: Tsl7tkSpacing.sm),
                        Expanded(
                          child: _CompactServiceTile(
                            icon: Icons.settings_outlined,
                            title: 'Spare parts',
                            onTap: () => _showInfoSnack(
                              context,
                              'Spare parts catalog will connect when Group 2 adds Parts.',
                            ),
                          ),
                        ),
                        const SizedBox(width: Tsl7tkSpacing.sm),
                        Expanded(
                          child: _CompactServiceTile(
                            icon: Icons.local_gas_station_outlined,
                            title: 'Maintenance & fuel',
                            onTap: () => _showInfoSnack(
                              context,
                              'Maintenance & fuel logs will connect when Groups 3 & 6 finish.',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  // AI help & support section
                  const Text(
                    'AI help & support',
                    style: Tsl7tkTypography.headlineMedium,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Expanded(
                          child: _AiSupportCard(
                            icon: Icons.monitor_heart_outlined,
                            title: 'Car diagnostics',
                            subtitle: 'Check symptoms with DSS',
                            onTap: () => _showInfoSnack(
                              context,
                              'Driver Diagnostics will connect when Group 3 adds DSS.',
                            ),
                          ),
                        ),
                        const SizedBox(width: Tsl7tkSpacing.md),
                        Expanded(
                          child: _AiSupportCard(
                            icon: Icons.chat_bubble_outline_rounded,
                            title: 'AI customer support',
                            subtitle: 'Orders, delivery & app help',
                            onTap: () => _showInfoSnack(
                              context,
                              'AI Customer Support will connect when Group 3 adds Support.',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  // Nearby mechanics preview section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Expanded(
                        child: Text(
                          'Nearby mechanics',
                          style: Tsl7tkTypography.headlineMedium,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pushNamed(AppRoutes.mechanics),
                        style: TextButton.styleFrom(
                          foregroundColor: Tsl7tkColors.darkRed,
                          minimumSize: const Size(
                            0,
                            Tsl7tkSizes.minTouchTarget,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              'See all (30)',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.darkRed,
                              ),
                            ),
                            const SizedBox(width: 2),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: Tsl7tkColors.darkRed,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  ...kSampleMechanics.take(2).map(
                        (MechanicProfile mechanic) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: Tsl7tkSpacing.md,
                          ),
                          child: MechanicListCard(
                            mechanic: mechanic,
                            compact: true,
                            onTap: () => Navigator.of(context).pushNamed(
                              AppRoutes.mechanicInfo,
                              arguments: mechanic,
                            ),
                            onCall: () => _showInfoSnack(
                              context,
                              'Call ${mechanic.name}: ${mechanic.phoneNumber}',
                            ),
                          ),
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
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Tsl7tkColors.darkRed,
                            )
                          : null,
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

  void _showInfoSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _MarketingBanner extends StatelessWidget {
  const _MarketingBanner({required this.onExplorePressed});

  final VoidCallback onExplorePressed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: Tsl7tkRadius.cardBorder,
      child: Material(
        color: Tsl7tkColors.navy,
        child: InkWell(
          onTap: onExplorePressed,
          child: CustomPaint(
            painter: _AngledStripePainter(),
            child: Padding(
              padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Better care for your car',
                    style: Tsl7tkTypography.headlineMedium.copyWith(
                      color: Tsl7tkColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xs),
                  Container(
                    width: 48,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Tsl7tkColors.darkRed,
                      borderRadius: Tsl7tkRadius.pillBorder,
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Text(
                    'Book verified mechanics in Cairo, compare services, and keep your car running smoothly.',
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        'Explore mechanics',
                        style: Tsl7tkTypography.labelLarge.copyWith(
                          color: Tsl7tkColors.white,
                        ),
                      ),
                      const SizedBox(width: Tsl7tkSpacing.xs),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: Tsl7tkColors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AngledStripePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint stripePaint = Paint()
      ..color = Tsl7tkColors.darkRed.withValues(alpha: 0.92)
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(size.width * 0.78, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.66, size.height)
      ..close();

    canvas.drawPath(path, stripePaint);

    final Paint accentPaint = Paint()
      ..color = Tsl7tkColors.navyDark1.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    final Path accentPath = Path()
      ..moveTo(size.width * 0.88, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width * 0.76, size.height)
      ..close();

    canvas.drawPath(accentPath, accentPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CompactServiceTile extends StatelessWidget {
  const _CompactServiceTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tsl7tkColors.navyTint90,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Padding(
          padding: const EdgeInsets.all(Tsl7tkSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                width: Tsl7tkSizes.iconButtonDiameter,
                height: Tsl7tkSizes.iconButtonDiameter,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: Icon(
                  icon,
                  color: Tsl7tkColors.navy,
                  size: 22,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Text(
                title,
                style: Tsl7tkTypography.labelLarge.copyWith(
                  color: Tsl7tkColors.charcoal,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: Tsl7tkColors.darkRed,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Tsl7tkColors.white,
                    size: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AiSupportCard extends StatelessWidget {
  const _AiSupportCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tsl7tkColors.white,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Container(
          padding: const EdgeInsets.all(Tsl7tkSpacing.md),
          decoration: BoxDecoration(
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: Tsl7tkSizes.iconButtonDiameter,
                height: Tsl7tkSizes.iconButtonDiameter,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.infoBackground,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: Icon(
                  icon,
                  color: Tsl7tkColors.navy,
                  size: 22,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Text(
                title,
                style: Tsl7tkTypography.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                subtitle,
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
