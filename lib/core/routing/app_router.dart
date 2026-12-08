import 'package:material_ui/material_ui.dart';

import '../../features/profile_orders/profile_orders.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';
import 'app_routes.dart';

/// Central route generator for the Tsl7tk application.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Currently boots directly to Profile (Page 31) so Group 5 pages can be
      // previewed end-to-end; swap to Login or MainShell when teammates integrate.
      case AppRoutes.root:
      case AppRoutes.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AccountProfileScreen(),
        );
      case AppRoutes.settings:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const SettingsScreen(),
        );
      case AppRoutes.referFriend:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ReferFriendScreen(),
        );
      case AppRoutes.vouchers:
        final VouchersTab initialTab = settings.arguments is VouchersTab
            ? settings.arguments! as VouchersTab
            : VouchersTab.active;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => VouchersScreen(initialTab: initialTab),
        );
      case AppRoutes.vouchersUsed:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const VouchersScreen(initialTab: VouchersTab.used),
        );
      case AppRoutes.vouchersExpired:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const VouchersScreen(initialTab: VouchersTab.expired),
        );
      case AppRoutes.ordersHistory:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const OrdersHistoryScreen(),
        );
      case AppRoutes.aboutApp:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AboutAppScreen(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => _UnknownRouteScreen(routeName: settings.name),
        );
    }
  }
}

class _UnknownRouteScreen extends StatelessWidget {
  const _UnknownRouteScreen({this.routeName});

  final String? routeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Page not found'),
      body: Padding(
        padding: Tsl7tkSpacing.screenAll,
        child: Center(
          child: Tsl7tkSectionPlaceholder(
            icon: Icons.error_outline_rounded,
            title: 'Route unavailable',
            description:
                'No screen is registered for "${routeName ?? 'unknown'}".',
            primaryActionLabel: 'Go to Home',
            onPrimaryAction: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(AppRoutes.root, (_) => false),
          ),
        ),
      ),
    );
  }
}
