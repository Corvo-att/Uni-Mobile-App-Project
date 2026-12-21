import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../widgets/auth_role_toggle.dart';
import '../widgets/auth_social_buttons.dart';

/// Page 1: Login screen.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isProvider = false;
  bool _obscurePassword = true;
  bool _rememberMe = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool canPop = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: Tsl7tkColors.lightGray,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.sm,
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (canPop)
                Align(
                  alignment: Alignment.centerLeft,
                  child: _AuthBackButton(
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                )
              else
                const SizedBox(height: Tsl7tkSpacing.lg),
              const SizedBox(height: Tsl7tkSpacing.sm),
              const Center(child: Tsl7tkLogo.lockup(width: 184)),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Text(
                'Log in to your account',
                style: Tsl7tkTypography.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                _isProvider
                    ? 'Manage workshop requests and customer bookings.'
                    : 'Find trusted mechanics, parts, and roadside help.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              Container(
                padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.white,
                  borderRadius: Tsl7tkRadius.cardBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      AuthRoleToggle(
                        isProvider: _isProvider,
                        onChanged: (bool value) =>
                            setState(() => _isProvider = value),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      Tsl7tkTextField(
                        label: 'Email or mobile phone',
                        hintText: 'mohamed.ahmed@example.com',
                        leadingIcon: Icons.mail_outline_rounded,
                        controller: _identifierController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your email or mobile number.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Tsl7tkTextField(
                        label: 'Password',
                        hintText: 'Enter your password',
                        leadingIcon: Icons.lock_outline_rounded,
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submitLogin(),
                        trailingIcon: IconButton(
                          tooltip: _obscurePassword
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Tsl7tkColors.navy,
                            size: 22,
                          ),
                        ),
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your password.';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: InkWell(
                              onTap: () => setState(
                                () => _rememberMe = !_rememberMe,
                              ),
                              borderRadius: Tsl7tkRadius.buttonBorder,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: Tsl7tkSizes.minTouchTarget,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Checkbox(
                                      value: _rememberMe,
                                      activeColor: Tsl7tkColors.navy,
                                      onChanged: (bool? value) => setState(
                                        () => _rememberMe = value ?? false,
                                      ),
                                    ),
                                    const Flexible(
                                      child: Text(
                                        'Remember me',
                                        style: Tsl7tkTypography.bodyMedium,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _showForgotPasswordSheet(context),
                            style: TextButton.styleFrom(
                              foregroundColor: Tsl7tkColors.darkRed,
                              minimumSize: const Size(
                                0,
                                Tsl7tkSizes.minTouchTarget,
                              ),
                            ),
                            child: Text(
                              'Forgot password?',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.darkRed,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Tsl7tkButton(
                        label: 'Log in',
                        variant: Tsl7tkButtonVariant.primary,
                        isFullWidth: true,
                        onPressed: _submitLogin,
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      const AuthOrDivider(),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      AuthSocialButtons(
                        onGooglePressed: () => _continueWithProvider('Google'),
                        onApplePressed: () => _continueWithProvider('Apple'),
                      ),
                      const SizedBox(height: Tsl7tkSpacing.lg),
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Text(
                            "Don't have an account?",
                            style: Tsl7tkTypography.bodyMedium.copyWith(
                              color: Tsl7tkColors.charcoal.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.createAccount),
                            style: TextButton.styleFrom(
                              foregroundColor: Tsl7tkColors.darkRed,
                              minimumSize: const Size(
                                0,
                                Tsl7tkSizes.minTouchTarget,
                              ),
                            ),
                            child: Text(
                              'Sign up',
                              style: Tsl7tkTypography.labelLarge.copyWith(
                                color: Tsl7tkColors.darkRed,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (_) => false,
    );
  }

  void _continueWithProvider(String providerName) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$providerName sign-in preview — opening Home.'),
        ),
      );
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (_) => false,
    );
  }

  void _showForgotPasswordSheet(BuildContext context) {
    final TextEditingController emailController = TextEditingController(
      text: _identifierController.text.trim(),
    );
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            Tsl7tkSpacing.lg,
            Tsl7tkSpacing.xl,
            Tsl7tkSpacing.lg,
            MediaQuery.of(sheetContext).viewInsets.bottom + Tsl7tkSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Reset your password',
                style: Tsl7tkTypography.headlineMedium,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                'Enter your registered email and we will send a reset link.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkTextField(
                label: 'Email address',
                hintText: 'mohamed.ahmed@example.com',
                leadingIcon: Icons.mail_outline_rounded,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkButton(
                label: 'Send reset link',
                isFullWidth: true,
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Password reset link preview sent to your email.',
                        ),
                      ),
                    );
                },
              ),
            ],
          ),
        );
      },
    ).whenComplete(emailController.dispose);
  }
}

class _AuthBackButton extends StatelessWidget {
  const _AuthBackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Back',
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
                  color: Tsl7tkColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Tsl7tkColors.chipBorder),
                ),
                child: const Icon(
                  Icons.chevron_left_rounded,
                  color: Tsl7tkColors.charcoal,
                  size: Tsl7tkSizes.iconSize,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
