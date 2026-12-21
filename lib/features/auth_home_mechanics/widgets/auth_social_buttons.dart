import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';

/// Divider with centered `"or"` label used in authentication cards.
class AuthOrDivider extends StatelessWidget {
  const AuthOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Tsl7tkSpacing.md),
          child: Text(
            'or',
            style: Tsl7tkTypography.bodyMedium.copyWith(
              color: Tsl7tkColors.charcoal.withValues(alpha: 0.72),
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

/// Google & Apple continuation buttons matching Tsl7tk outlined button tokens.
class AuthSocialButtons extends StatelessWidget {
  const AuthSocialButtons({
    super.key,
    required this.onGooglePressed,
    required this.onApplePressed,
  });

  final VoidCallback onGooglePressed;
  final VoidCallback onApplePressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _SocialButton(
          label: 'Continue with Google',
          leading: Text(
            'G',
            style: Tsl7tkTypography.title.copyWith(
              color: Tsl7tkColors.navy,
              fontWeight: FontWeight.w700,
            ),
          ),
          onPressed: onGooglePressed,
        ),
        const SizedBox(height: Tsl7tkSpacing.md),
        _SocialButton(
          label: 'Continue with Apple',
          leading: const Icon(
            Icons.apple_rounded,
            size: 22,
            color: Tsl7tkColors.charcoal,
          ),
          onPressed: onApplePressed,
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.leading,
    required this.onPressed,
  });

  final String label;
  final Widget leading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, Tsl7tkSizes.buttonHeight),
          backgroundColor: Tsl7tkColors.lightGray,
          foregroundColor: Tsl7tkColors.charcoal,
          side: const BorderSide(color: Tsl7tkColors.inputBorder, width: 1),
          shape: const RoundedRectangleBorder(
            borderRadius: Tsl7tkRadius.buttonBorder,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: Tsl7tkSizes.buttonHorizontalPadding,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(width: 24, child: Center(child: leading)),
            const SizedBox(width: Tsl7tkSpacing.sm),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tsl7tkTypography.labelLarge.copyWith(
                  color: Tsl7tkColors.charcoal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
