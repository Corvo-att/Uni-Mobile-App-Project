import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';

/// Destinations in the primary Tsl7tk bottom navigation bar.
enum Tsl7tkNavTab { home, mechanics, spareParts, garage, profile }

/// Shared 5-item bottom navigation bar following Tsl7tk design tokens.
class Tsl7tkBottomNav extends StatelessWidget {
  const Tsl7tkBottomNav({
    super.key,
    required this.activeTab,
  });

  final Tsl7tkNavTab activeTab;

  void _onTap(BuildContext context, Tsl7tkNavTab tab) {
    if (tab == activeTab) {
      return;
    }
    switch (tab) {
      case Tsl7tkNavTab.home:
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.spareParts,
          (_) => false,
        );
      case Tsl7tkNavTab.mechanics:
        Navigator.of(context).pushNamed(AppRoutes.ordersHistory);
      case Tsl7tkNavTab.spareParts:
        Navigator.of(context).pushNamed(AppRoutes.spareParts);
      case Tsl7tkNavTab.garage:
        Navigator.of(context).pushNamed(AppRoutes.myGarage);
      case Tsl7tkNavTab.profile:
        Navigator.of(context).pushNamed(AppRoutes.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Tsl7tkColors.white,
        border: Border(
          top: BorderSide(color: Tsl7tkColors.chipBorder, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: <Widget>[
              _NavItem(
                label: 'Home',
                icon: Icons.home_outlined,
                selected: activeTab == Tsl7tkNavTab.home,
                onTap: () => _onTap(context, Tsl7tkNavTab.home),
              ),
              _NavItem(
                label: 'Mechanics',
                icon: Icons.build_outlined,
                selected: activeTab == Tsl7tkNavTab.mechanics,
                onTap: () => _onTap(context, Tsl7tkNavTab.mechanics),
              ),
              _NavItem(
                label: 'Spare Parts',
                icon: Icons.settings_outlined,
                selected: activeTab == Tsl7tkNavTab.spareParts,
                onTap: () => _onTap(context, Tsl7tkNavTab.spareParts),
              ),
              _NavItem(
                label: 'Garage',
                icon: Icons.directions_car_outlined,
                selected: activeTab == Tsl7tkNavTab.garage,
                onTap: () => _onTap(context, Tsl7tkNavTab.garage),
              ),
              _NavItem(
                label: 'Profile',
                icon: Icons.person_outline_rounded,
                selected: activeTab == Tsl7tkNavTab.profile,
                onTap: () => _onTap(context, Tsl7tkNavTab.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color = selected ? Tsl7tkColors.darkRed : Tsl7tkColors.navy;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: Tsl7tkSizes.iconSize, color: color),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tsl7tkTypography.labelSmall.copyWith(
                  color: color,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
