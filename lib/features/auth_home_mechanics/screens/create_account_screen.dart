import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../models/mechanic_models.dart';
import '../widgets/auth_role_toggle.dart';
import '../widgets/auth_social_buttons.dart';

/// Page 2: Create an Account screen.
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isProvider = false;
  bool _obscurePassword = true;
  bool _acceptedTerms = true;
  String? _termsError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              Align(
                alignment: Alignment.centerLeft,
                child: Tooltip(
                  message: 'Back',
                  child: InkWell(
                    onTap: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login);
                      }
                    },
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
              ),
              const Center(child: Tsl7tkLogo.lockup(width: 170)),
              const SizedBox(height: Tsl7tkSpacing.md),
              const Text(
                'Create an account',
                style: Tsl7tkTypography.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                'Join Tsl7tk to keep your car taken care of.',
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
                        label: 'Full name',
                        hintText: 'Mohamed Ahmed',
                        leadingIcon: Icons.person_outline_rounded,
                        controller: _fullNameController,
                        textInputAction: TextInputAction.next,
                        validator: (String? value) {
                          if (value == null || value.trim().length < 2) {
                            return 'Enter your full name.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Tsl7tkTextField(
                        label: 'Email',
                        hintText: 'mohamed.ahmed@example.com',
                        leadingIcon: Icons.mail_outline_rounded,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (String? value) {
                          final String trimmed = value?.trim() ?? '';
                          if (trimmed.isEmpty || !trimmed.contains('@')) {
                            return 'Enter a valid email address.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Tsl7tkTextField(
                        label: 'Password',
                        hintText: 'Create a strong password',
                        leadingIcon: Icons.lock_outline_rounded,
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submitCreateAccount(),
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
                          if (value == null || value.length < 6) {
                            return 'Password must be at least 6 characters.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      InkWell(
                        onTap: () => setState(() {
                          _acceptedTerms = !_acceptedTerms;
                          if (_acceptedTerms) {
                            _termsError = null;
                          }
                        }),
                        borderRadius: Tsl7tkRadius.buttonBorder,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: Tsl7tkSizes.minTouchTarget,
                          ),
                          child: Row(
                            children: <Widget>[
                              Checkbox(
                                value: _acceptedTerms,
                                activeColor: Tsl7tkColors.navy,
                                onChanged: (bool? value) => setState(() {
                                  _acceptedTerms = value ?? false;
                                  if (_acceptedTerms) {
                                    _termsError = null;
                                  }
                                }),
                              ),
                              Expanded(
                                child: Text(
                                  'I agree to the terms & conditions',
                                  style: Tsl7tkTypography.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_termsError != null) ...<Widget>[
                        const SizedBox(height: Tsl7tkSpacing.xs),
                        Tsl7tkAlert(
                          message: _termsError!,
                          variant: Tsl7tkAlertVariant.error,
                        ),
                      ],
                      const SizedBox(height: Tsl7tkSpacing.md),
                      Tsl7tkButton(
                        label: 'Create account',
                        variant: Tsl7tkButtonVariant.primary,
                        isFullWidth: true,
                        onPressed: _submitCreateAccount,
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
                            'Already have an account?',
                            style: Tsl7tkTypography.bodyMedium.copyWith(
                              color: Tsl7tkColors.charcoal.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                Navigator.of(
                                  context,
                                ).pushReplacementNamed(AppRoutes.login);
                              }
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: Tsl7tkColors.darkRed,
                              minimumSize: const Size(
                                0,
                                Tsl7tkSizes.minTouchTarget,
                              ),
                            ),
                            child: Text(
                              'Log in',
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

  void _submitCreateAccount() {
    final bool validForm = _formKey.currentState?.validate() ?? false;
    if (!_acceptedTerms) {
      setState(() {
        _termsError = 'Please accept the terms & conditions to continue.';
      });
    }
    if (!validForm || !_acceptedTerms) {
      return;
    }

    Navigator.of(context).pushNamed(
      AppRoutes.otpVerification,
      arguments: OtpVerificationArgs(
        email: _emailController.text.trim(),
        isProvider: _isProvider,
      ),
    );
  }

  void _continueWithProvider(String providerName) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$providerName sign-up preview — continuing to setup.'),
        ),
      );
    Navigator.of(context).pushNamed(AppRoutes.vehicleSetup);
  }
}
