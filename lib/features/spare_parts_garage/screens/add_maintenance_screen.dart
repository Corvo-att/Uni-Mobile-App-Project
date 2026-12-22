import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/spare_parts_garage_models.dart';

/// Page 15: Add Maintenance log form screen.
class AddMaintenanceScreen extends StatefulWidget {
  const AddMaintenanceScreen({
    super.key,
    required this.vehicle,
  });

  final GarageVehicle vehicle;

  @override
  State<AddMaintenanceScreen> createState() => _AddMaintenanceScreenState();
}

class _AddMaintenanceScreenState extends State<AddMaintenanceScreen> {
  late final TextEditingController _serviceTypeController;
  late final TextEditingController _dateController;
  late final TextEditingController _odometerController;
  late final TextEditingController _costController;
  late final TextEditingController _workshopController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _serviceTypeController = TextEditingController(text: 'Engine oil & filter');
    _dateController = TextEditingController(text: '22 Jun 2026');
    _odometerController = TextEditingController(
      text: formatWithCommas(widget.vehicle.odometerKm + 500),
    );
    _costController = TextEditingController(text: '1,650');
    _workshopController = TextEditingController(text: 'Auto Care Center');
    _notesController = TextEditingController(
      text: 'Changed engine oil and oil filter. Next service at 50,500 km.',
    );
  }

  @override
  void dispose() {
    _serviceTypeController.dispose();
    _dateController.dispose();
    _odometerController.dispose();
    _costController.dispose();
    _workshopController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveMaintenance() {
    final int parsedOdometer = int.tryParse(
          _odometerController.text.replaceAll(',', '').replaceAll(' ', ''),
        ) ??
        widget.vehicle.odometerKm;
    final int? parsedCost = int.tryParse(
      _costController.text.replaceAll(',', '').replaceAll(' ', ''),
    );

    final MaintenanceRecord newRecord = MaintenanceRecord(
      id: 'mnt-${DateTime.now().millisecondsSinceEpoch}',
      serviceType: _serviceTypeController.text.trim().isEmpty
          ? 'Maintenance service'
          : _serviceTypeController.text.trim(),
      dateLabel: _dateController.text.trim().isEmpty
          ? 'Today'
          : _dateController.text.trim(),
      odometerKm: parsedOdometer,
      workshopName: _workshopController.text.trim().isEmpty
          ? 'Auto Care Center'
          : _workshopController.text.trim(),
      costEgp: parsedCost,
      notes: _notesController.text.trim(),
    );

    Navigator.of(context).pop(newRecord);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'MY GARAGE'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Add maintenance', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'Save the date, service and odometer reading.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Container(
              padding: Tsl7tkSpacing.cardPadding,
              decoration: BoxDecoration(
                color: Tsl7tkColors.lightGray,
                borderRadius: Tsl7tkRadius.cardBorder,
                border: Border.all(color: Tsl7tkColors.chipBorder),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.directions_car_outlined,
                    color: Tsl7tkColors.navy,
                  ),
                  const SizedBox(width: Tsl7tkSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          widget.vehicle.name,
                          style: Tsl7tkTypography.title.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          widget.vehicle.shortSubtitle,
                          style: Tsl7tkTypography.bodySmall.copyWith(
                            color: Tsl7tkColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'SERVICE TYPE',
              hintText: 'e.g. Engine oil & filter',
              controller: _serviceTypeController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Row(
              children: <Widget>[
                Expanded(
                  child: Tsl7tkTextField(
                    label: 'MAINTENANCE DATE',
                    hintText: '22 Jun 2026',
                    controller: _dateController,
                    textInputAction: TextInputAction.next,
                  ),
                ),
                const SizedBox(width: Tsl7tkSpacing.md),
                Expanded(
                  child: Tsl7tkTextField(
                    label: 'ODOMETER (KM)',
                    hintText: '45,500',
                    controller: _odometerController,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Tsl7tkTextField(
              label: 'TOTAL COST (OPTIONAL - EGP)',
              hintText: '1,650',
              controller: _costController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Tsl7tkTextField(
              label: 'WORKSHOP (OPTIONAL)',
              hintText: 'Auto Care Center',
              controller: _workshopController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Tsl7tkTextField(
              label: 'NOTES (OPTIONAL)',
              hintText: 'Enter notes or next service reminders...',
              controller: _notesController,
              isTextArea: true,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Save maintenance',
              variant: Tsl7tkButtonVariant.primary,
              isFullWidth: true,
              onPressed: _saveMaintenance,
            ),
          ],
        ),
      ),
    );
  }
}
