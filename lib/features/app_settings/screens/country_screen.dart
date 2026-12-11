import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Country selection screen (UI-only).
class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  String _selectedCountry = 'Egypt';

  static const List<String> _countries = <String>[
    'Egypt',
    'Saudi Arabia',
    'United Arab Emirates',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Country'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
              Text('Country & region', style: Tsl7tkTypography.headlineLarge),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Text(
                'Select your country for currency and service availability.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              ..._countries.map((String country) {
                final bool isSelected = _selectedCountry == country;
                return Padding(
                  padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                  child: InkWell(
                    onTap: () => setState(() => _selectedCountry = country),
                    borderRadius: Tsl7tkRadius.inputBorder,
                    child: Container(
                      padding: Tsl7tkSpacing.cardPadding,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Tsl7tkColors.navyTint90
                            : Tsl7tkColors.lightGray,
                        borderRadius: Tsl7tkRadius.inputBorder,
                        border: Border.all(
                          color: isSelected
                              ? Tsl7tkColors.navy
                              : Tsl7tkColors.inputBorder,
                        ),
                      ),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(country, style: Tsl7tkTypography.title),
                          ),
                          if (isSelected)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: Tsl7tkColors.navy,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkButton(
                label: 'Save changes',
                isFullWidth: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      );
  }
}
