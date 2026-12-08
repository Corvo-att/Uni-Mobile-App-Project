import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Page 38: About App & Network screen.
class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'About App & Network'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // TODO: Replace with Tsl7tk logo asset when provided.
            Text(
              'Tsl7tk',
              style: Tsl7tkTypography.display.copyWith(
                color: Tsl7tkColors.navy,
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              'Car care, connected.',
              style: Tsl7tkTypography.bodyMedium.copyWith(
                color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            const Text(
              'For drivers in Egypt',
              style: Tsl7tkTypography.headlineMedium,
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            const Text(
              'Find mechanics, repair centers and spare-parts sellers. Send requests and track provider confirmations in one place.',
              style: Tsl7tkTypography.bodyMedium,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            const _AboutInfoCard(
              icon: Icons.location_on_outlined,
              title: 'Pilot area: Cairo',
              description:
                  'Service and delivery coverage depend on your location and the provider.',
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            const _AboutInfoCard(
              icon: Icons.hub_outlined,
              title: 'A network, not a workshop',
              description:
                  'Tsl7tk connects you with providers. The platform does not operate workshops or hold spare-parts inventory.',
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            const _AboutInfoCard(
              icon: Icons.verified_outlined,
              title: 'Provider information',
              description:
                  'Providers update their availability, prices and stock. Check the latest update time before making a request.',
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: 'Get Help & Support',
              variant: Tsl7tkButtonVariant.primary,
              leadingIcon: Icons.support_agent_outlined,
              isFullWidth: true,
              onPressed: () {
                // TODO(group-3): Navigate to Customer Support Help Center.
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Help & Support will connect when Group 3 adds Customer Support.',
                      ),
                    ),
                  );
              },
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Center(
              child: Column(
                children: <Widget>[
                  Text(
                    'Maintenance records, fuel tracking and guided diagnostics',
                    style: Tsl7tkTypography.bodySmall.copyWith(
                      color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.xs),
                  Text(
                    'Version 1.0.0',
                    style: Tsl7tkTypography.labelSmall.copyWith(
                      color: Tsl7tkColors.navy,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutInfoCard extends StatelessWidget {
  const _AboutInfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Tsl7tkSpacing.cardPadding,
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: Tsl7tkSizes.iconButtonDiameter,
            height: Tsl7tkSizes.iconButtonDiameter,
            decoration: BoxDecoration(
              color: Tsl7tkColors.infoBackground,
              borderRadius: Tsl7tkRadius.buttonBorder,
            ),
            child: Icon(
              icon,
              color: Tsl7tkColors.navy,
              size: 20,
            ),
          ),
          const SizedBox(width: Tsl7tkSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: Tsl7tkTypography.title),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  description,
                  style: Tsl7tkTypography.bodyMedium.copyWith(
                    color: Tsl7tkColors.charcoal.withValues(alpha: 0.80),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
