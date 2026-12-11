import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Saved addresses screen (UI-only).
class SavedAddressesScreen extends StatelessWidget {
  const SavedAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Saved addresses'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text('Your addresses', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Save locations for parts delivery and roadside requests.',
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('No saved addresses', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.sm),
                  Text(
                    'Add your home, work or another location to use it next time.',
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: Tsl7tkColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Add an address',
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.addressDetails),
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'Service availability is confirmed for each address. The first release pilots Cairo.',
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
