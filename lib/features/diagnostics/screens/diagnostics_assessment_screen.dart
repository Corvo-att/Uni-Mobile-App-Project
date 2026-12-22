import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Driver diagnostics, step 3: what the symptoms probably mean.
class DiagnosticsAssessmentScreen extends StatelessWidget {
  const DiagnosticsAssessmentScreen({
    super.key,
    this.selectedSymptoms = const [],
  });

  final List<String> selectedSymptoms;

  static const String _issue = 'Worn front brake pads';
  static const String _summary =
      'Grinding when braking and a soft pedal usually mean the front pads are '
      'worn and the brake fluid is old. Braking distance grows as the pads '
      'wear, and a soft pedal can point to air in the brake lines.';
  static const List<String> _nextSteps = [
    'Have a mechanic inspect the front pads and discs.',
    'Replace the pads if they are under 3 mm, and check the discs for scoring.',
    'Flush the brake fluid if it is more than 2 years old.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Assessment'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: Tsl7tkSpacing.screenAll,
              children: [
                _stepHeader(
                  3,
                  'What we think is wrong',
                  'Based on the symptoms and answers you gave. A mechanic confirms '
                      'it on inspection.',
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                const Tsl7tkAlert(
                  message:
                      'Have the brakes checked within a week. Avoid long drives '
                      'and heavy traffic until a mechanic inspects the car.',
                  variant: Tsl7tkAlertVariant.error,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                _causeCard(),
                const SizedBox(height: Tsl7tkSpacing.xl),
                Text('What to do next', style: Tsl7tkTypography.headlineMedium),
                const SizedBox(height: Tsl7tkSpacing.md),
                for (int i = 0; i < _nextSteps.length; i++)
                  _step(i + 1, _nextSteps[i]),
                const SizedBox(height: Tsl7tkSpacing.sm),
                _costCard(),
                if (selectedSymptoms.isNotEmpty) ...[
                  const SizedBox(height: Tsl7tkSpacing.xl),
                  Text('Symptoms you reported', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.md),
                  Wrap(
                    spacing: Tsl7tkSpacing.sm,
                    runSpacing: Tsl7tkSpacing.sm,
                    children: [
                      for (final String symptom in selectedSymptoms)
                        _badge(symptom),
                    ],
                  ),
                ],
                const SizedBox(height: Tsl7tkSpacing.xl),
                const Tsl7tkAlert(
                  message:
                      'This assessment is a guide, not a diagnosis. A mechanic '
                      'must inspect the car before any repair.',
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Center(
                  child: Tsl7tkButton(
                    label: 'Start a new check',
                    variant: Tsl7tkButtonVariant.textLink,
                    onPressed: () => Navigator.of(context)
                        .pushNamedAndRemoveUntil(
                          AppRoutes.diagnosticsSymptoms,
                          (Route<dynamic> route) => route.isFirst,
                        ),
                  ),
                ),
              ],
            ),
          ),
          _bottomBar(context),
        ],
      ),
    );
  }

  Widget _causeCard() => Container(
    padding: Tsl7tkSpacing.cardPadding,
    decoration: BoxDecoration(
      color: Tsl7tkColors.white,
      borderRadius: Tsl7tkRadius.cardBorder,
      border: Border.all(color: Tsl7tkColors.chipBorder),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Most likely cause',
                style: Tsl7tkTypography.labelSmall,
              ),
            ),
            _badge('Likely match'),
          ],
        ),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Text(_issue, style: Tsl7tkTypography.headlineLarge),
        const SizedBox(height: Tsl7tkSpacing.md),
        Text(_summary, style: Tsl7tkTypography.bodyMedium),
      ],
    ),
  );

  Widget _step(int number, String text) => Padding(
    padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: Tsl7tkColors.navy,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$number',
              style: Tsl7tkTypography.labelSmall.copyWith(
                color: Tsl7tkColors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Expanded(child: Text(text, style: Tsl7tkTypography.bodyMedium)),
      ],
    ),
  );

  Widget _costCard() => Container(
    padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
    decoration: const BoxDecoration(
      color: Tsl7tkColors.navyTint90,
      borderRadius: Tsl7tkRadius.cardBorder,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Estimated cost', style: Tsl7tkTypography.labelSmall),
        const SizedBox(height: Tsl7tkSpacing.xs),
        Text('EGP 1,200 – 1,800', style: Tsl7tkTypography.headlineMedium),
        const SizedBox(height: Tsl7tkSpacing.xs),
        Text(
          'Parts and labour together. The provider confirms the final price '
          'after inspection.',
          style: Tsl7tkTypography.bodySmall,
        ),
      ],
    ),
  );

  Widget _badge(String label) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: Tsl7tkSpacing.md,
      vertical: Tsl7tkSpacing.xs,
    ),
    decoration: const BoxDecoration(
      color: Tsl7tkColors.infoBackground,
      borderRadius: Tsl7tkRadius.pillBorder,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 16,
          color: Tsl7tkColors.navy,
        ),
        const SizedBox(width: Tsl7tkSpacing.xs),
        Text(
          label,
          style: Tsl7tkTypography.labelSmall.copyWith(color: Tsl7tkColors.navy),
        ),
      ],
    ),
  );

  Widget _bottomBar(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: Tsl7tkColors.white,
      border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Tsl7tkButton(
              label: 'Book a service',
              variant: Tsl7tkButtonVariant.accent,
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.mechanics),
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Tsl7tkButton(
              label: 'Find a mechanic',
              variant: Tsl7tkButtonVariant.secondary,
              isFullWidth: true,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.mechanics),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _stepHeader(int step, String title, String description) {
    const int total = 3;
    final bool done = step >= total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Step $step of $total',
                style: Tsl7tkTypography.labelSmall,
              ),
            ),
            Text(
              done ? 'Complete' : '${(step / total * 100).round()}% complete',
              style: Tsl7tkTypography.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Tsl7tkProgressBar(
          value: step / total,
          variant: done
              ? Tsl7tkProgressVariant.healthy
              : Tsl7tkProgressVariant.navy,
        ),
        const SizedBox(height: Tsl7tkSpacing.lg),
        Text(title, style: Tsl7tkTypography.headlineLarge),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Text(
          description,
          style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
        ),
      ],
    );
  }
}
