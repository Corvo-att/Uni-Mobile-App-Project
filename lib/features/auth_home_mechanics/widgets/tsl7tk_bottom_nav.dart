import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';

/// Shared bottom navigation bar matching Tsl7tk Design System §3:
/// Home, Map, Requests, Garage, Profile.
class Tsl7tkBottomNav extends StatelessWidget {
  const Tsl7tkBottomNav({
    super.key,
    required this.currentIndex,
    this.hasNewRequests = true,
  });

  final int currentIndex;
  final bool hasNewRequests;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Tsl7tkColors.white,
        border: Border(
          top: BorderSide(color: Tsl7tkColors.chipBorder, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (int index) => _handleTap(context, index),
        items: <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                const Icon(Icons.description_outlined),
                if (hasNewRequests)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Tsl7tkColors.darkRed,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Requests',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.directions_car_outlined),
            label: 'Garage',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _handleTap(BuildContext context, int index) {
    if (index == currentIndex) {
      return;
    }

    switch (index) {
      case 0:
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.home,
          (_) => false,
        );
      case 1:
        Navigator.of(context).pushNamed(AppRoutes.mechanics);
      case 2:
        Navigator.of(context).pushNamed(AppRoutes.ordersHistory);
      case 3:
        Navigator.of(context).pushNamed(AppRoutes.switchVehicle);
      case 4:
        Navigator.of(context).pushNamed(AppRoutes.profile);
    }
  }
}
