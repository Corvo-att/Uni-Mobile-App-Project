import 'package:material_ui/material_ui.dart';

import '../routing/app_routes.dart';
import '../theme/theme.dart';

/// Destinations in the unified Tsl7tk bottom navigation bar.
enum Tsl7tkNavTab { home, mechanics, spareParts, garage, profile }

/// Shared 5-item bottom navigation bar following Tsl7tk design tokens.
class Tsl7tkBottomNav extends StatelessWidget {
  const Tsl7tkBottomNav({super.key, required this.activeTab});

  final Tsl7tkNavTab activeTab;

  String _routeFor(Tsl7tkNavTab tab) {
    switch (tab) {
      case Tsl7tkNavTab.home:
        return AppRoutes.home;
      case Tsl7tkNavTab.mechanics:
        return AppRoutes.mechanics;
      case Tsl7tkNavTab.spareParts:
        return AppRoutes.spareParts;
      case Tsl7tkNavTab.garage:
        return AppRoutes.myGarage;
      case Tsl7tkNavTab.profile:
        return AppRoutes.profile;
    }
  }

  void _onTap(BuildContext context, Tsl7tkNavTab tab) {
    if (tab == activeTab) {
      return;
    }
    if (tab == Tsl7tkNavTab.home) {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
      return;
    }
    final String route = _routeFor(tab);
    if (activeTab == Tsl7tkNavTab.home) {
      Navigator.of(context).pushNamed(route);
    } else {
      Navigator.of(context).pushReplacementNamed(route);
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
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: Tsl7tkSizes.minTouchTarget,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(icon, size: Tsl7tkSizes.iconSize, color: color),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Tsl7tkTypography.labelSmall.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
