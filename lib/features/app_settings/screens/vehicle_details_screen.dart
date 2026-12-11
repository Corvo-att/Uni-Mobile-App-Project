import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Vehicle details form screen (UI-only).
class VehicleDetailsScreen extends StatefulWidget {
  const VehicleDetailsScreen({super.key});

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  final TextEditingController _makeModelController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _fuelTypeController = TextEditingController();
  final TextEditingController _transmissionController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();

  @override
  void dispose() {
    _makeModelController.dispose();
    _yearController.dispose();
    _fuelTypeController.dispose();
    _transmissionController.dispose();
    _plateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Vehicle details'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text('Your vehicle details', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Enter your vehicle information for accurate service and parts matching.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkTextField(
              label: 'Make & model',
              hintText: 'e.g. Toyota Corolla',
              controller: _makeModelController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Year',
              hintText: 'e.g. 2022',
              controller: _yearController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Fuel type',
              hintText: 'e.g. Petrol',
              controller: _fuelTypeController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Transmission',
              hintText: 'e.g. Automatic',
              controller: _transmissionController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Plate number',
              hintText: 'e.g. أ ب ج 4321',
              controller: _plateController,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Save vehicle',
              isFullWidth: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
