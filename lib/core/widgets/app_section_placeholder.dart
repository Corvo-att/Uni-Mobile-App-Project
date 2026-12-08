import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import 'app_button.dart';

/// Starter placeholder card used by feature stubs until teammates implement them.
class Tsl7tkSectionPlaceholder extends StatelessWidget {
  const Tsl7tkSectionPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.primaryActionLabel,
    this.onPrimaryAction,
  });

  final IconData icon;
  final String title;
  final String description;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Tsl7tkSpacing.xl),
      decoration: const BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: Tsl7tkColors.infoBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Tsl7tkColors.navy,
              size: 28,
            ),
          ),
          const SizedBox(height: Tsl7tkSpacing.lg),
          Text(
            title,
            style: Tsl7tkTypography.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Tsl7tkSpacing.sm),
          Text(
            description,
            style: Tsl7tkTypography.bodyMedium,
            textAlign: TextAlign.center,
          ),
          if (primaryActionLabel != null && onPrimaryAction != null) ...<Widget>[
            const SizedBox(height: Tsl7tkSpacing.xl),
            Tsl7tkButton(
              label: primaryActionLabel!,
              onPressed: onPrimaryAction,
            ),
          ],
        ],
      ),
    );
  }
}
