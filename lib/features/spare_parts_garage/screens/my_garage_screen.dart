import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';
import '../widgets/garage_vehicle_card.dart';
import '../widgets/tsl7tk_bottom_nav.dart';

/// Page 13: My Garage vehicle management screen.
class MyGarageScreen extends StatefulWidget {
  const MyGarageScreen({super.key});

  @override
  State<MyGarageScreen> createState() => _MyGarageScreenState();
}

class _MyGarageScreenState extends State<MyGarageScreen> {
  late List<GarageVehicle> _vehicles;

  @override
  void initState() {
    super.initState();
    _vehicles = List<GarageVehicle>.from(defaultGarageVehicles);
  }

  void _manageVehicle(GarageVehicle vehicle) {
    Navigator.of(context).pushNamed(
      AppRoutes.maintenanceHistory,
      arguments: vehicle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(
        title: 'MY GARAGE',
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('My vehicles', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'Manage your cars, all in one place.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            ..._vehicles.map((GarageVehicle vehicle) {
              return Padding(
                padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.lg),
                child: GarageVehicleCard(
                  vehicle: vehicle,
                  onManageVehicle: () => _manageVehicle(vehicle),
                  onMoreOptions: () {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(
                            'Options for ${vehicle.name} (${vehicle.plateNumber}).',
                          ),
                        ),
                      );
                  },
                ),
              );
            }),
            Tsl7tkButton(
              label: 'Add new vehicle',
              variant: Tsl7tkButtonVariant.primary,
              leadingIcon: Icons.add_rounded,
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.vehicleDetails),
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Center(
              child: Text(
                'Add another car anytime using the same quick vehicle setup.',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Icon(
                  Icons.lock_outline_rounded,
                  size: 16,
                  color: Tsl7tkColors.gray,
                ),
                const SizedBox(width: Tsl7tkSpacing.xs),
                Text(
                  'Your vehicle data is encrypted & secured',
                  style: Tsl7tkTypography.bodySmall.copyWith(
                    color: Tsl7tkColors.gray,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: const Tsl7tkBottomNav(
        activeTab: Tsl7tkNavTab.garage,
      ),
    );
  }
}
