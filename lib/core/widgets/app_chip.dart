import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Selectable filter chip with a 48 px minimum accessible touch target.
class Tsl7tkFilterChip extends StatelessWidget {
  const Tsl7tkFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.icon,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final Color background = selected
        ? Tsl7tkColors.darkRed
        : Tsl7tkColors.lightGray;
    final Color foreground = selected
        ? Tsl7tkColors.white
        : Tsl7tkColors.charcoal;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: () => onSelected(!selected),
        borderRadius: Tsl7tkRadius.pillBorder,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: Tsl7tkSizes.minTouchTarget,
          ),
          child: Center(
            widthFactor: 1.0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.lg,
                vertical: Tsl7tkSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: background,
                borderRadius: Tsl7tkRadius.pillBorder,
                border: selected
                    ? null
                    : Border.all(color: Tsl7tkColors.chipBorder, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    Icon(icon, size: 18, color: foreground),
                    const SizedBox(width: Tsl7tkSpacing.xs),
                  ],
                  Text(
                    label,
                    style: Tsl7tkTypography.labelLarge.copyWith(
                      color: foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
