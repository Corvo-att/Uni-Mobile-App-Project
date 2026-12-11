import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Language selection screen (UI-only).
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selectedLanguage = 'English';

  static const List<String> _languages = <String>['English', 'العربية'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Language'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
              Text('App language', style: Tsl7tkTypography.headlineLarge),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Text(
                'Select your preferred display language.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              ..._languages.map((String lang) {
                final bool isSelected = _selectedLanguage == lang;
                return Padding(
                  padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                  child: InkWell(
                    onTap: () => setState(() => _selectedLanguage = lang),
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
                            child: Text(lang, style: Tsl7tkTypography.title),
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
                label: 'Apply Language',
                isFullWidth: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
                const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'Arabic uses a right-to-left layout. Your account details will stay the same.',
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
