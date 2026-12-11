import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Address details form screen (UI-only).
class AddressDetailsScreen extends StatefulWidget {
  const AddressDetailsScreen({super.key});

  @override
  State<AddressDetailsScreen> createState() => _AddressDetailsScreenState();
}

class _AddressDetailsScreenState extends State<AddressDetailsScreen> {
  final TextEditingController _labelController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _floorController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();

  bool _isDefault = false;

  @override
  void dispose() {
    _labelController.dispose();
    _cityController.dispose();
    _streetController.dispose();
    _floorController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Address details'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Use the same form to add a new address or edit a saved one.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkTextField(
              label: 'Address label',
              hintText: 'Home / Work / Other',
              controller: _labelController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'City / area',
              hintText: 'New Cairo',
              controller: _cityController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Street and building',
              hintText: 'Enter street and building',
              controller: _streetController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Floor / apartment (optional)',
              hintText: 'Enter floor and apartment',
              controller: _floorController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              label: 'Delivery instructions (optional)',
              hintText: 'Enter a nearby landmark',
              controller: _instructionsController,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            InkWell(
              onTap: () => setState(() => _isDefault = !_isDefault),
              borderRadius: Tsl7tkRadius.inputBorder,
              child: Container(
                padding: Tsl7tkSpacing.cardPadding,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.inputBorder,
                  border: Border.all(
                    color: _isDefault
                        ? Tsl7tkColors.navy
                        : Tsl7tkColors.chipBorder,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      _isDefault
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked,
                      color: _isDefault
                          ? Tsl7tkColors.navy
                          : Tsl7tkColors.charcoal,
                      size: 20,
                    ),
                    const SizedBox(width: Tsl7tkSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Set as default address',
                            style: Tsl7tkTypography.title,
                          ),
                          const SizedBox(height: Tsl7tkSpacing.xs),
                          Text(
                            'Use this location for future requests.',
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
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Save address',
              isFullWidth: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
