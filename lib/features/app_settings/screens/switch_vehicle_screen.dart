import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../spare_parts_garage/models/spare_parts_garage_models.dart';

/// Page 29: Switch vehicle screen.
class SwitchVehicleScreen extends StatefulWidget {
  const SwitchVehicleScreen({super.key, this.initialVehicleId});

  final String? initialVehicleId;

  @override
  State<SwitchVehicleScreen> createState() => _SwitchVehicleScreenState();
}

class _SwitchVehicleScreenState extends State<SwitchVehicleScreen> {
  late String _selectedVehicleId;

  @override
  void initState() {
    super.initState();
    _selectedVehicleId =
        widget.initialVehicleId ?? defaultGarageVehicles.first.id;
  }

  GarageVehicle get _selectedVehicle {
    return defaultGarageVehicles.firstWhere(
      (GarageVehicle v) => v.id == _selectedVehicleId,
      orElse: () => defaultGarageVehicles.first,
    );
  }

  void _confirmSelection() {
    final GarageVehicle selected = _selectedVehicle;
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(selected);
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Active vehicle set to ${selected.name} (${selected.year}).'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Switch vehicle'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Choose your vehicle',
              style: Tsl7tkTypography.headlineLarge,
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Service and spare-parts results use the selected vehicle.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            ...defaultGarageVehicles.map((GarageVehicle vehicle) {
              final bool isSelected = vehicle.id == _selectedVehicleId;
              final String meta =
                  '${vehicle.year} • ${vehicle.fuelType} • ${vehicle.transmission}';
              final String statusLine = isSelected
                  ? 'Currently selected • ${vehicle.plateNumber}'
                  : '${vehicle.plateNumber} • Saved vehicle';

              return Padding(
                padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                child: Material(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.cardBorder,
                  child: InkWell(
                    onTap: () =>
                        setState(() => _selectedVehicleId = vehicle.id),
                    borderRadius: Tsl7tkRadius.cardBorder,
                    child: Container(
                      padding: Tsl7tkSpacing.cardPadding,
                      decoration: BoxDecoration(
                        borderRadius: Tsl7tkRadius.cardBorder,
                        border: Border.all(
                          color: isSelected
                              ? Tsl7tkColors.navy
                              : Tsl7tkColors.chipBorder,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(
                              isSelected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: isSelected
                                  ? Tsl7tkColors.navy
                                  : Tsl7tkColors.charcoal.withValues(alpha: 0.6),
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  vehicle.name,
                                  style: Tsl7tkTypography.title,
                                ),
                                const SizedBox(height: Tsl7tkSpacing.xs),
                                Text(
                                  meta,
                                  style: Tsl7tkTypography.bodyMedium.copyWith(
                                    color: Tsl7tkColors.charcoal.withValues(
                                      alpha: 0.78,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: Tsl7tkSpacing.xs),
                                Text(
                                  statusLine,
                                  style: Tsl7tkTypography.bodySmall.copyWith(
                                    color: isSelected
                                        ? Tsl7tkColors.navy
                                        : Tsl7tkColors.charcoal.withValues(
                                            alpha: 0.72,
                                          ),
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Tsl7tkButton(
              label: 'Use selected vehicle',
              isFullWidth: true,
              onPressed: _confirmSelection,
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Tsl7tkButton(
              label: 'Add another vehicle',
              variant: Tsl7tkButtonVariant.outlined,
              outlinedColor: Tsl7tkColors.navy,
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.vehicleDetails),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'Manage vehicle details and records in My garage.',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
