import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Visual variants for [Tsl7tkButton].
enum Tsl7tkButtonVariant {
  primary,
  accent,
  secondary,
  inverted,
  outlined,
  textLink,
}

/// Branded button implementing all Tsl7tk variants, states, and 48 px sizing.
class Tsl7tkButton extends StatelessWidget {
  const Tsl7tkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = Tsl7tkButtonVariant.primary,
    this.leadingIcon,
    this.trailingIcon,
    this.isFullWidth = false,
    this.isLoading = false,
    this.outlinedColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final Tsl7tkButtonVariant variant;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool isFullWidth;
  final bool isLoading;
  final Color? outlinedColor;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isLoading;
    final _ButtonColors colors = _resolveColors();
    final IconData? resolvedTrailingIcon =
        trailingIcon ??
        (variant == Tsl7tkButtonVariant.textLink
            ? Icons.arrow_forward_rounded
            : null);

    final ButtonStyle style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll<Size>(
        Size(isFullWidth ? double.infinity : 0, Tsl7tkSizes.buttonHeight),
      ),
      padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(
        variant == Tsl7tkButtonVariant.textLink
            ? const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.sm,
                vertical: Tsl7tkSpacing.md,
              )
            : const EdgeInsets.symmetric(
                horizontal: Tsl7tkSizes.buttonHorizontalPadding,
              ),
      ),
      elevation: const WidgetStatePropertyAll<double>(0),
      shadowColor: const WidgetStatePropertyAll<Color>(Colors.transparent),
      shape: const WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(borderRadius: Tsl7tkRadius.buttonBorder),
      ),
      textStyle: const WidgetStatePropertyAll<TextStyle>(
        Tsl7tkTypography.labelLarge,
      ),
      foregroundColor: WidgetStatePropertyAll<Color>(colors.foreground),
      backgroundColor: WidgetStateProperty.resolveWith<Color>((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.pressed)) {
          return colors.pressedBackground;
        }
        return colors.background;
      }),
      overlayColor: const WidgetStatePropertyAll<Color>(Colors.transparent),
      side: WidgetStateProperty.resolveWith<BorderSide?>((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.focused)) {
          return const BorderSide(
            color: Tsl7tkColors.navy,
            width: Tsl7tkSizes.focusOutlineWidth,
          );
        }
        if (variant == Tsl7tkButtonVariant.outlined) {
          return BorderSide(
            color: colors.borderColor,
            width: Tsl7tkSizes.outlinedBorderWidth,
          );
        }
        return BorderSide.none;
      }),
    );

    final Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (isLoading) ...<Widget>[
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(colors.foreground),
            ),
          ),
          const SizedBox(width: Tsl7tkSpacing.sm),
        ] else if (leadingIcon != null) ...<Widget>[
          Icon(leadingIcon, size: 20, color: colors.foreground),
          const SizedBox(width: Tsl7tkSpacing.sm),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
        if (!isLoading && resolvedTrailingIcon != null) ...<Widget>[
          const SizedBox(width: Tsl7tkSpacing.sm),
          Icon(resolvedTrailingIcon, size: 20, color: colors.foreground),
        ],
      ],
    );

    final Widget button = TextButton(
      onPressed: isEnabled ? onPressed : null,
      style: style,
      child: content,
    );

    final Widget wrapped = isEnabled
        ? button
        : Opacity(opacity: Tsl7tkColors.disabledOpacity, child: button);

    return isFullWidth
        ? SizedBox(width: double.infinity, child: wrapped)
        : wrapped;
  }

  _ButtonColors _resolveColors() {
    switch (variant) {
      case Tsl7tkButtonVariant.primary:
        return const _ButtonColors(
          background: Tsl7tkColors.navy,
          pressedBackground: Tsl7tkColors.navyDark1,
          foreground: Tsl7tkColors.white,
          borderColor: Colors.transparent,
        );
      case Tsl7tkButtonVariant.accent:
        return const _ButtonColors(
          background: Tsl7tkColors.darkRed,
          pressedBackground: Tsl7tkColors.darkRedDark1,
          foreground: Tsl7tkColors.white,
          borderColor: Colors.transparent,
        );
      case Tsl7tkButtonVariant.secondary:
        return const _ButtonColors(
          background: Tsl7tkColors.infoBackground,
          pressedBackground: Tsl7tkColors.infoBackgroundPressed,
          foreground: Tsl7tkColors.navy,
          borderColor: Colors.transparent,
        );
      case Tsl7tkButtonVariant.inverted:
        return const _ButtonColors(
          background: Tsl7tkColors.charcoal,
          pressedBackground: Tsl7tkColors.charcoalDark1,
          foreground: Tsl7tkColors.white,
          borderColor: Colors.transparent,
        );
      case Tsl7tkButtonVariant.outlined:
        final Color borderAndText = outlinedColor ?? Tsl7tkColors.darkRed;
        final Color pressedTint = borderAndText == Tsl7tkColors.navy
            ? Tsl7tkColors.infoBackground
            : Tsl7tkColors.errorBackground;
        return _ButtonColors(
          background: Colors.transparent,
          pressedBackground: pressedTint,
          foreground: borderAndText,
          borderColor: borderAndText,
        );
      case Tsl7tkButtonVariant.textLink:
        return const _ButtonColors(
          background: Colors.transparent,
          pressedBackground: Tsl7tkColors.errorBackground,
          foreground: Tsl7tkColors.darkRed,
          borderColor: Colors.transparent,
        );
    }
  }
}

class _ButtonColors {
  const _ButtonColors({
    required this.background,
    required this.pressedBackground,
    required this.foreground,
    required this.borderColor,
  });

  final Color background;
  final Color pressedBackground;
  final Color foreground;
  final Color borderColor;
}
