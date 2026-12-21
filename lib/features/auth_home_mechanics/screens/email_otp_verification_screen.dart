import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../widgets/auth_social_buttons.dart';

/// Page 3: Client Email OTP Verification screen.
class EmailOtpVerificationScreen extends StatefulWidget {
  const EmailOtpVerificationScreen({
    super.key,
    this.email = 'mohamed.ahmed@example.com',
    this.isProvider = false,
  });

  final String email;
  final bool isProvider;

  @override
  State<EmailOtpVerificationScreen> createState() =>
      _EmailOtpVerificationScreenState();
}

class _EmailOtpVerificationScreenState
    extends State<EmailOtpVerificationScreen> {
  static const int _otpLength = 6;
  static const int _initialSeconds = 118; // 01:58

  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  Timer? _timer;
  int _secondsRemaining = _initialSeconds;
  String? _errorMessage;
  String? _infoMessage;

  @override
  void initState() {
    super.initState();
    _controllers = List<TextEditingController>.generate(
      _otpLength,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(_otpLength, (_) => FocusNode());
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final TextEditingController controller in _controllers) {
      controller.dispose();
    }
    for (final FocusNode node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsRemaining = _initialSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 0) {
        timer.cancel();
        return;
      }
      setState(() => _secondsRemaining--);
    });
  }

  String get _formattedTime {
    final int minutes = _secondsRemaining ~/ 60;
    final int seconds = _secondsRemaining % 60;
    final String mm = minutes.toString().padLeft(2, '0');
    final String ss = seconds.toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  String get _currentCode =>
      _controllers.map((TextEditingController c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    final String roleBannerLabel = widget.isProvider
        ? 'Provider verification'
        : 'Car owner verification';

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
                    onTap: () => Navigator.of(context).pop(),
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
                'Verify your email',
                style: Tsl7tkTypography.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                'We have sent a 6-digit confirmation code to your registered email address',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                widget.email,
                style: Tsl7tkTypography.labelLarge.copyWith(
                  color: Tsl7tkColors.navy,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Role badge bar
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Tsl7tkSpacing.md,
                        vertical: Tsl7tkSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: Tsl7tkColors.infoBackground,
                        borderRadius: Tsl7tkRadius.buttonBorder,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Icon(
                            widget.isProvider
                                ? Icons.build_outlined
                                : Icons.person_outline_rounded,
                            size: 18,
                            color: Tsl7tkColors.navy,
                          ),
                          const SizedBox(width: Tsl7tkSpacing.sm),
                          Text(
                            roleBannerLabel,
                            style: Tsl7tkTypography.labelLarge.copyWith(
                              color: Tsl7tkColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xl),
                    const Text(
                      'Enter 6-digit code',
                      style: Tsl7tkTypography.labelLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    // 6 OTP input boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List<Widget>.generate(_otpLength, (int index) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: index == _otpLength - 1
                                  ? 0
                                  : Tsl7tkSpacing.sm,
                            ),
                            child: _OtpDigitBox(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              hasError: _errorMessage != null,
                              onChanged: (String value) =>
                                  _handleDigitChanged(index, value),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    // Countdown row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Icon(
                          Icons.schedule_outlined,
                          size: 18,
                          color: Tsl7tkColors.navy,
                        ),
                        const SizedBox(width: Tsl7tkSpacing.xs),
                        Text(
                          _secondsRemaining > 0
                              ? 'Code expires in '
                              : 'Code expired. ',
                          style: Tsl7tkTypography.bodyMedium,
                        ),
                        if (_secondsRemaining > 0)
                          Text(
                            _formattedTime,
                            style: Tsl7tkTypography.labelLarge.copyWith(
                              color: Tsl7tkColors.navy,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          "Didn't receive email?",
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.charcoal.withValues(
                              alpha: 0.78,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _resendCode,
                          style: TextButton.styleFrom(
                            foregroundColor: Tsl7tkColors.darkRed,
                            minimumSize: const Size(
                              0,
                              Tsl7tkSizes.minTouchTarget,
                            ),
                          ),
                          child: Text(
                            'Resend code',
                            style: Tsl7tkTypography.labelLarge.copyWith(
                              color: Tsl7tkColors.darkRed,
                              decoration: TextDecoration.underline,
                              decorationColor: Tsl7tkColors.darkRed,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (_errorMessage != null) ...<Widget>[
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      Tsl7tkAlert(
                        message: _errorMessage!,
                        variant: Tsl7tkAlertVariant.error,
                      ),
                    ],
                    if (_infoMessage != null) ...<Widget>[
                      const SizedBox(height: Tsl7tkSpacing.sm),
                      Tsl7tkAlert(
                        message: _infoMessage!,
                        variant: Tsl7tkAlertVariant.success,
                        onDismiss: () => setState(() => _infoMessage = null),
                      ),
                    ],
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    Tsl7tkButton(
                      label: 'Verify & continue',
                      variant: Tsl7tkButtonVariant.primary,
                      isFullWidth: true,
                      onPressed: _verifyOtp,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    const AuthOrDivider(),
                    const SizedBox(height: Tsl7tkSpacing.lg),
                    Tsl7tkButton(
                      label: 'Change email address',
                      leadingIcon: Icons.edit_outlined,
                      variant: Tsl7tkButtonVariant.secondary,
                      isFullWidth: true,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(height: Tsl7tkSpacing.md),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          'Already have an account?',
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.charcoal.withValues(
                              alpha: 0.78,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(
                            context,
                          ).pushNamedAndRemoveUntil(
                            AppRoutes.login,
                            (_) => false,
                          ),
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
            ],
          ),
        ),
      ),
    );
  }

  void _handleDigitChanged(int index, String value) {
    if (_errorMessage != null) {
      setState(() => _errorMessage = null);
    }

    if (value.length > 1) {
      final String digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
      for (int i = 0; i < _otpLength; i++) {
        _controllers[i].text = i < digitsOnly.length ? digitsOnly[i] : '';
      }
      final int target = digitsOnly.length.clamp(0, _otpLength - 1);
      _focusNodes[target].requestFocus();
      return;
    }

    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _resendCode() {
    for (final TextEditingController controller in _controllers) {
      controller.clear();
    }
    _focusNodes.first.requestFocus();
    _startTimer();
    setState(() {
      _errorMessage = null;
      _infoMessage = 'A new 6-digit code has been sent to ${widget.email}.';
    });
  }

  void _verifyOtp() {
    if (_currentCode.length < _otpLength) {
      setState(() {
        _infoMessage = null;
        _errorMessage = 'Please enter all 6 digits to verify your email.';
      });
      return;
    }

    _timer?.cancel();
    Navigator.of(context).pushNamed(AppRoutes.vehicleSetup);
  }
}

class _OtpDigitBox extends StatelessWidget {
  const _OtpDigitBox({
    required this.controller,
    required this.focusNode,
    required this.hasError,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasError;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final OutlineInputBorder normalBorder = OutlineInputBorder(
      borderRadius: Tsl7tkRadius.inputBorder,
      borderSide: BorderSide(
        color: hasError
            ? Tsl7tkColors.errorForeground
            : Tsl7tkColors.inputBorder,
        width: hasError ? Tsl7tkSizes.outlinedBorderWidth : 1,
      ),
    );

    return SizedBox(
      height: 54,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
        style: Tsl7tkTypography.headlineMedium.copyWith(
          color: Tsl7tkColors.navy,
          fontWeight: FontWeight.w700,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: Tsl7tkColors.lightGray,
          hintText: '-',
          hintStyle: Tsl7tkTypography.headlineMedium.copyWith(
            color: Tsl7tkColors.gray,
          ),
          contentPadding: EdgeInsets.zero,
          border: normalBorder,
          enabledBorder: normalBorder,
          focusedBorder: const OutlineInputBorder(
            borderRadius: Tsl7tkRadius.inputBorder,
            borderSide: BorderSide(
              color: Tsl7tkColors.navy,
              width: Tsl7tkSizes.focusOutlineWidth,
            ),
          ),
        ),
      ),
    );
  }
}
