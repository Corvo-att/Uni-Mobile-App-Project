import 'package:material_ui/material_ui.dart';

import '../../features/app_settings/app_settings.dart';
import '../../features/auth_home_mechanics/auth_home_mechanics.dart';
import '../../features/diagnostics/screens/diagnostics_assessment_screen.dart';
import '../../features/diagnostics/screens/diagnostics_chat_screen.dart';
import '../../features/diagnostics/screens/diagnostics_symptoms_screen.dart';
import '../../features/maintenance/screens/update_mileage_screen.dart';
import '../../features/profile_orders/profile_orders.dart';
import '../../features/spare_parts_garage/spare_parts_garage.dart';
import '../../features/support/screens/help_center_screen.dart';
import '../../features/support/screens/support_chat_screen.dart';
import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Named route constants, static route map, and argument-aware route generator.
class AppRoutes {
  static const String root = '/';

  // Group 1: Authentication, Home & Mechanics (Pages 1–7)
  static const String login = '/login';
  static const String createAccount = '/create-account';
  static const String otpVerification = '/otp-verification';
  static const String vehicleSetup = '/vehicle-setup';
  static const String home = '/home';
  static const String mechanics = '/mechanics';
  static const String mechanicInfo = '/mechanic-info';

  // Group: Spare Parts, Ordering & Garage (Pages 8–15)
  static const String spareParts = '/spare_parts';
  static const String partInfo = '/part_info';
  static const String orderDeliveryDetails = '/order_delivery_details';
  static const String checkout = '/checkout';
  static const String orderPlaced = '/order_placed';
  static const String myGarage = '/my_garage';
  static const String maintenanceHistory = '/maintenance_history';
  static const String addMaintenance = '/add_maintenance';

  // Group 5: Profile, Vouchers & Orders (Pages 31–38)
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String accountInfo = '/account_info';
  static const String savedAddresses = '/saved_addresses';
  static const String addressDetails = '/address_details';
  static const String notifications = '/notifications';
  static const String language = '/language';
  static const String country = '/country';
  static const String switchVehicle = '/switch_vehicle';
  static const String vehicleDetails = '/vehicle_details';
  static const String proSubscription = '/pro_subscription';
  static const String referFriend = '/refer-friend';
  static const String vouchers = '/vouchers';
  static const String vouchersUsed = '/vouchers/used';
  static const String vouchersExpired = '/vouchers/expired';
  static const String ordersHistory = '/orders';
  static const String aboutApp = '/about';
  // Group 3: Maintenance, Support & Diagnostics
  static const String updateMileage = '/maintenance/mileage';
  static const String supportHelpCenter = '/support';
  static const String supportChat = '/support/chat';
  static const String diagnosticsSymptoms = '/diagnostics';
  static const String diagnosticsChat = '/diagnostics/chat';
  static const String diagnosticsAssessment = '/diagnostics/assessment';

  /// Simple screens that don't require route arguments.
  static Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    root: (context) => const LoginScreen(),
    login: (context) => const LoginScreen(),
    createAccount: (context) => const CreateAccountScreen(),
    vehicleSetup: (context) => const VehicleSetupScreen(),
    home: (context) => const HomeScreen(),
    mechanics: (context) => const MechanicsScreen(),
    spareParts: (context) => const PartsScreen(),
    myGarage: (context) => const MyGarageScreen(),
    profile: (context) => const AccountProfileScreen(),
    settings: (context) => const SettingsScreen(),
    accountInfo: (context) => const AccountInfoScreen(),
    savedAddresses: (context) => const SavedAddressesScreen(),
    addressDetails: (context) => const AddressDetailsScreen(),
    notifications: (context) => const NotificationsScreen(),
    language: (context) => const LanguageScreen(),
    country: (context) => const CountryScreen(),
    switchVehicle: (context) => const SwitchVehicleScreen(),
    vehicleDetails: (context) => const VehicleDetailsScreen(),
    proSubscription: (context) => const ProSubscriptionScreen(),
    referFriend: (context) => const ReferFriendScreen(),
    vouchersUsed: (context) =>
        const VouchersScreen(initialTab: VouchersTab.used),
    vouchersExpired: (context) =>
        const VouchersScreen(initialTab: VouchersTab.expired),
    ordersHistory: (context) => const OrdersHistoryScreen(),
    aboutApp: (context) => const AboutAppScreen(),
    supportHelpCenter: (context) => const HelpCenterScreen(),
    supportChat: (context) => const SupportChatScreen(),
    diagnosticsSymptoms: (context) => const DiagnosticsSymptomsScreen(),
  };

  /// Handles routes that accept arguments, falls back to [routes], and
  /// shows [_UnknownRouteScreen] for unregistered routes.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.otpVerification:
        final Object? args = settings.arguments;
        if (args is OtpVerificationArgs) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => EmailOtpVerificationScreen(
              email: args.email,
              isProvider: args.isProvider,
            ),
          );
        }
        if (args is String && args.isNotEmpty) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => EmailOtpVerificationScreen(email: args),
          );
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const EmailOtpVerificationScreen(),
        );
      case AppRoutes.mechanicInfo:
        final MechanicProfile mechanic = settings.arguments is MechanicProfile
            ? settings.arguments! as MechanicProfile
            : kSampleMechanics.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => MechanicInfoScreen(mechanic: mechanic),
        );
      case AppRoutes.partInfo:
        final SparePartItem part = settings.arguments is SparePartItem
            ? settings.arguments! as SparePartItem
            : defaultSpareParts.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => PartInfoScreen(part: part),
        );

      case AppRoutes.orderDeliveryDetails:
        final SparePartOrderDraft draft =
            settings.arguments is SparePartOrderDraft
            ? settings.arguments! as SparePartOrderDraft
            : SparePartOrderDraft(part: defaultSpareParts.first);
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => OrderDeliveryDetailsScreen(draft: draft),
        );

      case AppRoutes.checkout:
        final SparePartOrderDraft draft =
            settings.arguments is SparePartOrderDraft
            ? settings.arguments! as SparePartOrderDraft
            : SparePartOrderDraft(part: defaultSpareParts.first);
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CheckoutScreen(draft: draft),
        );

      case AppRoutes.orderPlaced:
        final SparePartOrderDraft draft =
            settings.arguments is SparePartOrderDraft
            ? settings.arguments! as SparePartOrderDraft
            : SparePartOrderDraft(part: defaultSpareParts.first);
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => OrderPlacedScreen(draft: draft),
        );

      case AppRoutes.maintenanceHistory:
        final GarageVehicle vehicle = settings.arguments is GarageVehicle
            ? settings.arguments! as GarageVehicle
            : defaultGarageVehicles.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => MaintenanceHistoryScreen(vehicle: vehicle),
        );

      case AppRoutes.addMaintenance:
        final GarageVehicle vehicle = settings.arguments is GarageVehicle
            ? settings.arguments! as GarageVehicle
            : defaultGarageVehicles.first;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => AddMaintenanceScreen(vehicle: vehicle),
        );
      case AppRoutes.updateMileage:
        final Object? args = settings.arguments;
        if (args is GarageVehicle) {
          return MaterialPageRoute<Object?>(
            settings: settings,
            builder: (_) => UpdateMileageScreen(
              initialMileage: args.odometerKm,
              vehicleName: args.name,
            ),
          );
        }
        if (args is int) {
          return MaterialPageRoute<Object?>(
            settings: settings,
            builder: (_) => UpdateMileageScreen(initialMileage: args),
          );
        }
        return MaterialPageRoute<Object?>(
          settings: settings,
          builder: (_) => const UpdateMileageScreen(),
        );
      case AppRoutes.diagnosticsChat:
        final List<String> symptoms = settings.arguments is List<String>
            ? settings.arguments! as List<String>
            : const <String>[];
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => DiagnosticsChatScreen(selectedSymptoms: symptoms),
        );
      case AppRoutes.diagnosticsAssessment:
        final List<String> symptoms = settings.arguments is List<String>
            ? settings.arguments! as List<String>
            : const <String>[];
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) =>
              DiagnosticsAssessmentScreen(selectedSymptoms: symptoms),
        );
      case AppRoutes.vouchers:
        final VouchersTab initialTab = settings.arguments is VouchersTab
            ? settings.arguments! as VouchersTab
            : VouchersTab.active;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => VouchersScreen(initialTab: initialTab),
        );
    }

    final WidgetBuilder? builder = routes[settings.name];
    if (builder != null) {
      return MaterialPageRoute<void>(settings: settings, builder: builder);
    }

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => _UnknownRouteScreen(routeName: settings.name),
    );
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
            onPrimaryAction: () =>
                Navigator.of(context)
                    .pushNamedAndRemoveUntil(AppRoutes.home, (_) => false),
          ),
        ),
      ),
    );
  }
}
