import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';

/// Page 4: Client Account Verification / Vehicle Setup screen.
class VehicleSetupScreen extends StatefulWidget {
  const VehicleSetupScreen({super.key});

  @override
  State<VehicleSetupScreen> createState() => _VehicleSetupScreenState();
}

class _VehicleSetupScreenState extends State<VehicleSetupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _yearController = TextEditingController(
    text: '2022',
  );
  final TextEditingController _plateLettersController = TextEditingController();
  final TextEditingController _plateNumbersController = TextEditingController();
  final TextEditingController _mileageController = TextEditingController();

  String? _selectedMake;
  String? _makeError;
  bool _enableRoadsideAlerts = true;

  @override
  void dispose() {
    _modelController.dispose();
    _yearController.dispose();
    _plateLettersController.dispose();
    _plateNumbersController.dispose();
    _mileageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.sm,
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Top row: Back button + Step 3 of 3 pill
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Tooltip(
                    message: 'Back',
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: Tsl7tkSizes.minTouchTarget,
                        height: Tsl7tkSizes.minTouchTarget,
                        child: Center(
                          child: Container(
                            width: Tsl7tkSizes.iconButtonDiameter,
                            height: Tsl7tkSizes.iconButtonDiameter,
                            decoration: BoxDecoration(
                              color: Tsl7tkColors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Tsl7tkColors.chipBorder,
                              ),
                            ),
                            child: const Icon(
                              Icons.chevron_left_rounded,
                              color: Tsl7tkColors.charcoal,
                              size: Tsl7tkSizes.iconSize,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Tsl7tkSpacing.md,
                      vertical: Tsl7tkSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: Tsl7tkColors.infoBackground,
                      borderRadius: Tsl7tkRadius.pillBorder,
                    ),
                    child: Text(
                      'Step 3 of 3',
                      style: Tsl7tkTypography.labelSmall.copyWith(
                        color: Tsl7tkColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              const Center(child: Tsl7tkLogo.lockup(width: 150)),
              const SizedBox(height: Tsl7tkSpacing.md),
              Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: Tsl7tkColors.successBackground,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Tsl7tkColors.green,
                    size: 32,
                  ),
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              const Text(
                'Account verified!',
                style: Tsl7tkTypography.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                'Your email has been verified. Add your vehicle to get personalized maintenance alerts & service tracking.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              Container(
                padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.cardBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Role indicator banner
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.md,
                          vertical: Tsl7tkSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: Tsl7tkColors.infoBackground,
                          borderRadius: Tsl7tkRadius.buttonBorder,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            const Icon(
                              Icons.person_outline_rounded,
                              size: 18,
                              color: Tsl7tkColors.navy,
                            ),
                            const SizedBox(width: Tsl7tkSpacing.sm),
                            Text(
                              'Car owner profile',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.navy,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      Tsl7tkDropdownField(
                        label: 'Vehicle make / brand',
                        value: _selectedMake,
                        placeholder: 'Select make (e.g. Toyota, Hyundai)',
                        leadingIcon: Icons.directions_car_outlined,
                        errorText: _makeError,
                        onTap: () => _showMakePicker(context),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            flex: 3,
                            child: Tsl7tkTextField(
                              label: 'Model name',
                              hintText: 'e.g. Corolla / Elantra',
                              controller: _modelController,
                              textInputAction: TextInputAction.next,
                              validator: (String? value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Enter model.';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.md),
                          Expanded(
                            flex: 2,
                            child: Tsl7tkTextField(
                              label: 'Year',
                              hintText: '2022',
                              controller: _yearController,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                              validator: (String? value) {
                                final int? year = int.tryParse(
                                  value?.trim() ?? '',
                                );
                                if (year == null ||
                                    year < 1980 ||
                                    year > 2027) {
                                  return 'Invalid.';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      const Text(
                        'License plate (Egyptian standard)',
                        style: Tsl7tkTypography.labelSmall,
                      ),
                      const SizedBox(height: Tsl7tkSpacing.xs),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Tsl7tkTextField(
                              hintText: 'أ ب ج',
                              controller: _plateLettersController,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                          const SizedBox(width: Tsl7tkSpacing.md),
                          Expanded(
                            child: Tsl7tkTextField(
                              hintText: '1 2 3 4',
                              controller: _plateNumbersController,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          const Text(
                            'Current mileage',
                            style: Tsl7tkTypography.labelSmall,
                          ),
                          Text(
                            'Optional',
                            style: Tsl7tkTypography.bodySmall.copyWith(
                              color: Tsl7tkColors.charcoal.withValues(
                                alpha: 0.65,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.xs),
                      Tsl7tkTextField(
                        hintText: 'e.g. 45,000',
                        controller: _mileageController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        trailingIcon: Padding(
                          padding: const EdgeInsets.only(
                            right: Tsl7tkSpacing.md,
                          ),
                          child: Align(
                            widthFactor: 1.0,
                            alignment: Alignment.center,
                            child: Text(
                              'km',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.navy,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      InkWell(
                        onTap: () => setState(
                          () => _enableRoadsideAlerts = !_enableRoadsideAlerts,
                        ),
                        borderRadius: Tsl7tkRadius.buttonBorder,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: Tsl7tkSpacing.xs,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Checkbox(
                                value: _enableRoadsideAlerts,
                                activeColor: Tsl7tkColors.navy,
                                onChanged: (bool? value) => setState(
                                  () => _enableRoadsideAlerts = value ?? false,
                                ),
                              ),
                              const Expanded(
                                child: Text(
                                  'Enable 24/7 roadside assistance & emergency towing alerts for this car',
                                  style: Tsl7tkTypography.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      Tsl7tkButton(
                        label: 'Finish & start exploring',
                        variant: Tsl7tkButtonVariant.primary,
                        trailingIcon: Icons.arrow_forward_rounded,
                        isFullWidth: true,
                        onPressed: _submitSetup,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMakePicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.lg,
                  Tsl7tkSpacing.sm,
                ),
                child: Text(
                  'Select vehicle make',
                  style: Tsl7tkTypography.headlineMedium,
                ),
              ),
              const Divider(),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: kVehicleBrands.length,
                  separatorBuilder: (_, _) => const Divider(indent: 16),
                  itemBuilder: (BuildContext context, int index) {
                    final String make = kVehicleBrands[index];
                    final bool isSelected = make == _selectedMake;
                    return ListTile(
                      minTileHeight: Tsl7tkSizes.minTouchTarget,
                      title: Text(
                        make,
                        style: Tsl7tkTypography.bodyLarge.copyWith(
                          color: isSelected
                              ? Tsl7tkColors.darkRed
                              : Tsl7tkColors.charcoal,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Tsl7tkColors.darkRed,
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedMake = make;
                          _makeError = null;
                        });
                        Navigator.of(sheetContext).pop();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submitSetup() {
    final bool validForm = _formKey.currentState?.validate() ?? false;
    if (_selectedMake == null) {
      setState(() => _makeError = 'Please select your vehicle make.');
    }
    if (!validForm || _selectedMake == null) {
      return;
    }

    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (_) => false,
    );
  }
}
