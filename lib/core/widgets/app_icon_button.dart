import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Semantic color variants for [Tsl7tkCircleIconButton].
enum Tsl7tkCircleIconVariant { navy, darkRed, green }

/// 40 px circular icon button wrapped in a 48 x 48 px accessible touch target.
class Tsl7tkCircleIconButton extends StatelessWidget {
  const Tsl7tkCircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.variant = Tsl7tkCircleIconVariant.navy,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Tsl7tkCircleIconVariant variant;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null;
    final Color fillColor = _resolveColor();

    final Widget button = Semantics(
      button: true,
      enabled: isEnabled,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: Tsl7tkSizes.minTouchTarget,
              height: Tsl7tkSizes.minTouchTarget,
              child: Center(
                child: Container(
                  width: Tsl7tkSizes.iconButtonDiameter,
                  height: Tsl7tkSizes.iconButtonDiameter,
                  decoration: BoxDecoration(
                    color: fillColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: Tsl7tkColors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    return isEnabled
        ? button
        : Opacity(opacity: Tsl7tkColors.disabledOpacity, child: button);
  }

  Color _resolveColor() {
    switch (variant) {
      case Tsl7tkCircleIconVariant.navy:
        return Tsl7tkColors.navy;
      case Tsl7tkCircleIconVariant.darkRed:
        return Tsl7tkColors.darkRed;
      case Tsl7tkCircleIconVariant.green:
        return Tsl7tkColors.green;
    }
  }
}
