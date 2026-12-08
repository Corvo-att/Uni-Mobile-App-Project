import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Semantic status badge for provider verification and recognition.
class Tsl7tkBadge extends StatelessWidget {
  const Tsl7tkBadge({
    super.key,
    required this.label,
    required this.foregroundColor,
    required this.backgroundColor,
    this.icon,
  });

  const Tsl7tkBadge.verified({super.key, this.label = 'Verified'})
    : foregroundColor = Tsl7tkColors.successForeground,
      backgroundColor = Tsl7tkColors.successBackground,
      icon = Icons.verified_outlined;

  const Tsl7tkBadge.topRated({super.key, this.label = 'Top Rated'})
    : foregroundColor = Tsl7tkColors.highlightForeground,
      backgroundColor = Tsl7tkColors.highlightBackground,
      icon = Icons.emoji_events_outlined;

  final String label;
  final Color foregroundColor;
  final Color backgroundColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Tsl7tkSpacing.md,
        vertical: Tsl7tkSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: Tsl7tkRadius.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 16, color: foregroundColor),
            const SizedBox(width: Tsl7tkSpacing.xs),
          ],
          Text(
            label,
            style: Tsl7tkTypography.labelSmall.copyWith(color: foregroundColor),
          ),
        ],
      ),
    );
  }
}
