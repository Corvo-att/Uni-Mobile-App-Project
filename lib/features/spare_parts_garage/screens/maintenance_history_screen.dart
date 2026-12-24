import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';

/// Page 14: Maintenance History screen.
class MaintenanceHistoryScreen extends StatefulWidget {
  const MaintenanceHistoryScreen({super.key, required this.vehicle});

  final GarageVehicle vehicle;

  @override
  State<MaintenanceHistoryScreen> createState() =>
      _MaintenanceHistoryScreenState();
}

class _MaintenanceHistoryScreenState extends State<MaintenanceHistoryScreen> {
  late GarageVehicle _currentVehicle;
  late List<MaintenanceRecord> _records;

  @override
  void initState() {
    super.initState();
    _currentVehicle = widget.vehicle;
    _records = List<MaintenanceRecord>.from(defaultMaintenanceRecords);
  }

  void _addNewRecord(MaintenanceRecord record) {
    setState(() {
      _records.insert(0, record);
      if (record.odometerKm > _currentVehicle.odometerKm) {
        _currentVehicle = GarageVehicle(
          id: _currentVehicle.id,
          name: _currentVehicle.name,
          year: _currentVehicle.year,
          fuelType: _currentVehicle.fuelType,
          transmission: _currentVehicle.transmission,
          plateNumber: _currentVehicle.plateNumber,
          odometerKm: record.odometerKm,
          isPrimary: _currentVehicle.isPrimary,
          roadsideAssistanceEnabled: _currentVehicle.roadsideAssistanceEnabled,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'My garage'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Maintenance', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'Keep every service in your car\'s story.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _VehicleSelectorCard(
              vehicle: _currentVehicle,
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRoutes.switchVehicle),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            _OdometerCard(
              odometerKm: _currentVehicle.odometerKm,
              onUpdateOdometer: () async {
                final Object? result = await Navigator.of(context).pushNamed(
                  AppRoutes.updateMileage,
                  arguments: _currentVehicle,
                );
                if (result is int && mounted) {
                  setState(() {
                    _currentVehicle = GarageVehicle(
                      id: _currentVehicle.id,
                      name: _currentVehicle.name,
                      year: _currentVehicle.year,
                      fuelType: _currentVehicle.fuelType,
                      transmission: _currentVehicle.transmission,
                      plateNumber: _currentVehicle.plateNumber,
                      odometerKm: result,
                      isPrimary: _currentVehicle.isPrimary,
                      roadsideAssistanceEnabled:
                          _currentVehicle.roadsideAssistanceEnabled,
                    );
                  });
                }
              },
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text('Service history', style: Tsl7tkTypography.title),
                Text(
                  '${_records.length} records',
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                    color: Tsl7tkColors.gray,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            ..._records.map(
              (MaintenanceRecord record) => Padding(
                padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                child: _MaintenanceRecordCard(record: record),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            const Tsl7tkAlert(
              variant: Tsl7tkAlertVariant.info,
              title: 'Next oil service',
              message: 'At 50,000 km or 20 Dec 2026, whichever is first.',
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Add maintenance',
              variant: Tsl7tkButtonVariant.primary,
              leadingIcon: Icons.add_rounded,
              isFullWidth: true,
              onPressed: () async {
                final Object? newRecord = await Navigator.of(context).pushNamed(
                  AppRoutes.addMaintenance,
                  arguments: _currentVehicle,
                );
                if (newRecord is MaintenanceRecord && mounted) {
                  _addNewRecord(newRecord);
                }
              },
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Center(
              child: Tsl7tkButton(
                label: 'View fuel log',
                variant: Tsl7tkButtonVariant.textLink,
                onPressed: () {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text('Opening Fuel Log history...'),
                      ),
                    );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehicleSelectorCard extends StatelessWidget {
  const _VehicleSelectorCard({required this.vehicle, required this.onTap});

  final GarageVehicle vehicle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tsl7tkColors.lightGray,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Container(
          padding: Tsl7tkSpacing.cardPadding,
          decoration: BoxDecoration(
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder),
          ),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.directions_car_outlined,
                color: Tsl7tkColors.navy,
                size: 24,
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      vehicle.name,
                      style: Tsl7tkTypography.title.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      vehicle.shortSubtitle,
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Tsl7tkColors.navy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OdometerCard extends StatelessWidget {
  const _OdometerCard({
    required this.odometerKm,
    required this.onUpdateOdometer,
  });

  final int odometerKm;
  final VoidCallback onUpdateOdometer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.navy,
        borderRadius: Tsl7tkRadius.cardBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'CURRENT ODOMETER',
            style: Tsl7tkTypography.labelSmall.copyWith(
              color: Tsl7tkColors.navyTint90,
              fontSize: 11,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${formatWithCommas(odometerKm)} km',
                style: Tsl7tkTypography.headlineLarge.copyWith(
                  color: Tsl7tkColors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              OutlinedButton(
                onPressed: onUpdateOdometer,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Tsl7tkColors.white,
                  textStyle: Tsl7tkTypography.labelSmall.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                  side: const BorderSide(color: Tsl7tkColors.white, width: 1),
                  shape: const RoundedRectangleBorder(
                    borderRadius: Tsl7tkRadius.buttonBorder,
                  ),
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(
                    horizontal: Tsl7tkSpacing.md,
                  ),
                ),
                child: Text(
                  'Update',
                  style: Tsl7tkTypography.labelSmall.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MaintenanceRecordCard extends StatelessWidget {
  const _MaintenanceRecordCard({required this.record});

  final MaintenanceRecord record;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                record.serviceType,
                style: Tsl7tkTypography.title.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (record.costEgp != null)
                Text(
                  'EGP ${formatWithCommas(record.costEgp!)}',
                  style: Tsl7tkTypography.title.copyWith(
                    color: Tsl7tkColors.navy,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            '${record.dateLabel} · ${formatWithCommas(record.odometerKm)} km',
            style: Tsl7tkTypography.bodySmall.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            record.workshopName,
            style: Tsl7tkTypography.bodySmall.copyWith(
              color: Tsl7tkColors.charcoal,
            ),
          ),
          if (record.notes != null && record.notes!.isNotEmpty) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              record.notes!,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
