import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Switch vehicle screen (UI-only, empty garage state).
class SwitchVehicleScreen extends StatelessWidget {
  const SwitchVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Switch vehicle'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text('Choose your vehicle', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Service and spare-parts results use the selected vehicle.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Container(
              padding: Tsl7tkSpacing.cardPadding,
              decoration: BoxDecoration(
                color: Tsl7tkColors.lightGray,
                borderRadius: Tsl7tkRadius.cardBorder,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const Icon(
                    Icons.sentiment_dissatisfied_rounded,
                    size: 40,
                    color: Tsl7tkColors.gray,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Text('Empty garage', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Text(
                    'You have no saved vehicles yet. Add a vehicle to get tailored service and spare-parts results.',
                    textAlign: TextAlign.center,
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Use selected vehicle',
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.profile),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.vehicleDetails),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Tsl7tkColors.white,
                  foregroundColor: Tsl7tkColors.charcoal,
                  overlayColor: Colors.transparent,
                  side: const BorderSide(
                    color: Tsl7tkColors.chipBorder,
                    width: 1.5,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: Tsl7tkRadius.buttonBorder,
                  ),
                  minimumSize: const Size(0, Tsl7tkSizes.buttonHeight),
                  padding: const EdgeInsets.symmetric(
                    horizontal: Tsl7tkSizes.buttonHorizontalPadding,
                  ),
                ),
                child: const Text(
                  'Add vehicle',
                  style: Tsl7tkTypography.labelLarge,
                ),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'Manage vehicle details and records in My garage.',
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
