import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

/// Driver diagnostics, step 1: pick the symptoms.
class DiagnosticsSymptomsScreen extends StatefulWidget {
  const DiagnosticsSymptomsScreen({super.key});

  @override
  State<DiagnosticsSymptomsScreen> createState() => _SymptomsState();
}

class _SymptomsState extends State<DiagnosticsSymptomsScreen> {
  /// Symptom group, then the symptoms a driver can pick in it.
  static const Map<String, List<String>> _groups = {
    'Engine and performance': [
      'Engine will not start',
      'Rough idle or shaking',
      'Loss of power uphill', //
      'Check engine light', 'Knocking sound', 'High fuel use',
    ],
    'Brakes and steering': [
      'Squealing when braking',
      'Grinding when braking',
      'Soft or low brake pedal', //
      'Car pulls to one side', 'Steering wheel shakes',
    ],
    'Electrical and battery': [
      'Battery drains overnight', 'Dim headlights', //
      'Clicking when starting', 'Warning lights flashing',
    ],
    'Cooling and air conditioning': [
      'AC blows warm air',
      'High temperature',
      'Coolant leak',
      'Sweet smell from vents', //
    ],
    'Body and suspension': [
      'Clunking over bumps', 'Uneven tire wear', 'Sits low on one side', //
      'Vibration at high speed',
    ],
  };

  static const Map<String, IconData> _icons = {
    'Engine and performance': Icons.settings_suggest_outlined,
    'Brakes and steering': Icons.build_outlined,
    'Electrical and battery': Icons.bolt_outlined,
    'Cooling and air conditioning': Icons.ac_unit_outlined,
    'Body and suspension': Icons.directions_car_outlined,
  };

  final TextEditingController _search = TextEditingController();
  final Set<String> _picked = {};

  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<String> _visible(String group) => _query.isEmpty
      ? _groups[group]!
      : _groups[group]!
            .where((String s) => s.toLowerCase().contains(_query))
            .toList();

  @override
  Widget build(BuildContext context) {
    final bool anyVisible = _groups.keys.any(
      (String g) => _visible(g).isNotEmpty,
    );

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Check your car'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: Tsl7tkSpacing.screenAll,
              children: [
                _stepHeader(
                  1,
                  'What is your car doing?',
                  'Pick every symptom you notice. The more you pick, the closer the '
                      'assessment gets.',
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkSearchField(
                  controller: _search,
                  hintText: 'Search symptoms',
                  onChanged: (String value) =>
                      setState(() => _query = value.trim().toLowerCase()),
                  onClear: () => setState(() {
                    _search.clear();
                    _query = '';
                  }),
                ),
                const SizedBox(height: Tsl7tkSpacing.xl),
                if (!anyVisible)
                  const Tsl7tkAlert(
                    message:
                        'No symptom matches that word. Try another word, or '
                        'describe the problem in the support chat.',
                  )
                else
                  for (final String group in _groups.keys)
                    if (_visible(group).isNotEmpty) _groupCard(group),
              ],
            ),
          ),
          _bottomBar(context),
        ],
      ),
    );
  }

  Widget _groupCard(String group) {
    final List<String> symptoms = _visible(group);
    return Padding(
      padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(_icons[group], size: 20, color: Tsl7tkColors.navy),
              const SizedBox(width: Tsl7tkSpacing.sm),
              Expanded(child: Text(group, style: Tsl7tkTypography.title)),
            ],
          ),
          const SizedBox(height: Tsl7tkSpacing.md),
          Container(
            decoration: BoxDecoration(
              color: Tsl7tkColors.white,
              borderRadius: Tsl7tkRadius.cardBorder,
              border: Border.all(color: Tsl7tkColors.chipBorder),
            ),
            child: ClipRRect(
              borderRadius: Tsl7tkRadius.cardBorder,
              child: Column(
                children: [
                  for (int i = 0; i < symptoms.length; i++) ...[
                    if (i > 0)
                      const Divider(
                        indent: Tsl7tkSpacing.lg,
                        endIndent: Tsl7tkSpacing.lg,
                      ),
                    InkWell(
                      onTap: () => setState(() {
                        if (!_picked.remove(symptoms[i])) {
                          _picked.add(symptoms[i]);
                        }
                      }),
                      child: Container(
                        constraints: const BoxConstraints(
                          minHeight: Tsl7tkSizes.minTouchTarget,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: Tsl7tkSpacing.lg,
                          vertical: Tsl7tkSpacing.md,
                        ),
                        color: _picked.contains(symptoms[i])
                            ? Tsl7tkColors.infoBackground
                            : Tsl7tkColors.white,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                symptoms[i],
                                style: Tsl7tkTypography.bodyLarge,
                              ),
                            ),
                            const SizedBox(width: Tsl7tkSpacing.md),
                            Icon(
                              _picked.contains(symptoms[i])
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked,
                              size: 20,
                              color: _picked.contains(symptoms[i])
                                  ? Tsl7tkColors.navy
                                  : Tsl7tkColors.gray,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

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
            Text(
              _picked.isEmpty
                  ? 'No symptoms selected yet'
                  : '${_picked.length} ${_picked.length == 1 ? 'symptom' : 'symptoms'} selected',
              style: Tsl7tkTypography.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Tsl7tkButton(
              label: 'Continue',
              isFullWidth: true,
              onPressed: _picked.isEmpty
                  ? null
                  : () => Navigator.of(context).pushNamed(
                      AppRoutes.diagnosticsChat,
                      arguments: _picked.toList(),
                    ),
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
