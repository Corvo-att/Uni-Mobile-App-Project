import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Semantic alert variants for [Tsl7tkAlert].
enum Tsl7tkAlertVariant { error, success, info }

/// Inline feedback banner matching Tsl7tk alert tokens.
class Tsl7tkAlert extends StatelessWidget {
  const Tsl7tkAlert({
    super.key,
    required this.message,
    this.title,
    this.variant = Tsl7tkAlertVariant.info,
    this.onDismiss,
  });

  final String message;
  final String? title;
  final Tsl7tkAlertVariant variant;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final _AlertStyle style = _resolveStyle();

    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: Tsl7tkSpacing.lg,
          vertical: Tsl7tkSpacing.md,
        ),
        decoration: BoxDecoration(
          color: style.backgroundColor,
          borderRadius: Tsl7tkRadius.alertBorder,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Icon(
              style.icon,
              color: style.foregroundColor,
              size: Tsl7tkSizes.iconSize,
            ),
            const SizedBox(width: Tsl7tkSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (title != null) ...<Widget>[
                    Text(
                      title!,
                      style: Tsl7tkTypography.labelLarge.copyWith(
                        color: style.foregroundColor,
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                  ],
                  Text(
                    message,
                    style: Tsl7tkTypography.bodyMedium.copyWith(
                      color: style.foregroundColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (onDismiss != null)
              IconButton(
                onPressed: onDismiss,
                tooltip: 'Dismiss alert',
                constraints: const BoxConstraints(
                  minWidth: Tsl7tkSizes.minTouchTarget,
                  minHeight: Tsl7tkSizes.minTouchTarget,
                ),
                icon: Icon(
                  Icons.close_rounded,
                  color: style.foregroundColor,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }

  _AlertStyle _resolveStyle() {
    switch (variant) {
      case Tsl7tkAlertVariant.error:
        return const _AlertStyle(
          backgroundColor: Tsl7tkColors.errorBackground,
          foregroundColor: Tsl7tkColors.errorForeground,
          icon: Icons.error_outline_rounded,
        );
      case Tsl7tkAlertVariant.success:
        return const _AlertStyle(
          backgroundColor: Tsl7tkColors.successBackground,
          foregroundColor: Tsl7tkColors.successForeground,
          icon: Icons.check_circle_outline_rounded,
        );
      case Tsl7tkAlertVariant.info:
        return const _AlertStyle(
          backgroundColor: Tsl7tkColors.infoBackground,
          foregroundColor: Tsl7tkColors.infoForeground,
          icon: Icons.info_outline_rounded,
        );
    }
  }
}

class _AlertStyle {
  const _AlertStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final IconData icon;
}
