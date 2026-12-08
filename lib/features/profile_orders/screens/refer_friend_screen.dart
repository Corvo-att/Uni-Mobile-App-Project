import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Page 33: Refer a Friend screen.
class ReferFriendScreen extends StatelessWidget {
  const ReferFriendScreen({
    super.key,
    this.referralCode = 'SHAHDHA-582190',
  });

  final String referralCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Refer a friend'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(Tsl7tkSpacing.xl),
          decoration: BoxDecoration(
            color: Tsl7tkColors.white,
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Center(child: _ReferralIllustration()),
              const SizedBox(height: Tsl7tkSpacing.xl),
              const Text(
                'Spread the word, get EGP 60',
                style: Tsl7tkTypography.headlineLarge,
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              const _ReferralStepRow(
                icon: Icons.confirmation_number_outlined,
                badgeColor: Tsl7tkColors.navy,
                title: 'Share your code',
                description:
                    'Get EGP 60 worth of vouchers to spend at verified workshops for every friend who signs up.',
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              const _ReferralStepRow(
                icon: Icons.monetization_on_outlined,
                badgeColor: Tsl7tkColors.darkRed,
                title: 'Treat your friends',
                description:
                    'They get EGP 150 in vouchers to spend across 3 maintenance services or spare parts orders (valid only for new users).',
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              const _ReferralStepRow(
                icon: Icons.card_giftcard_outlined,
                badgeColor: Tsl7tkColors.green,
                title: 'Enjoy your reward',
                description:
                    'After their first service or parts order, the vouchers will be added to your account.',
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: Tsl7tkSpacing.lg,
                  vertical: Tsl7tkSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: Tsl7tkColors.lightGray,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                  border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Your code',
                            style: Tsl7tkTypography.labelSmall.copyWith(
                              color: Tsl7tkColors.charcoal.withValues(
                                alpha: 0.72,
                              ),
                            ),
                          ),
                          const SizedBox(height: Tsl7tkSpacing.xs),
                          Text(
                            referralCode,
                            style: Tsl7tkTypography.headlineMedium.copyWith(
                              color: Tsl7tkColors.navy,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _copyCode(context),
                      tooltip: 'Copy referral code',
                      constraints: const BoxConstraints(
                        minWidth: Tsl7tkSizes.minTouchTarget,
                        minHeight: Tsl7tkSizes.minTouchTarget,
                      ),
                      icon: const Icon(
                        Icons.copy_outlined,
                        color: Tsl7tkColors.navy,
                        size: Tsl7tkSizes.iconSize,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkButton(
                label: 'Share referral code',
                variant: Tsl7tkButtonVariant.accent,
                leadingIcon: Icons.share_outlined,
                isFullWidth: true,
                onPressed: () => _shareCode(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: referralCode));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Referral code copied to clipboard.')),
      );
  }

  Future<void> _shareCode(BuildContext context) async {
    await Clipboard.setData(
      ClipboardData(
        text: 'Use my Tsl7tk referral code $referralCode to get EGP 150 in vouchers!',
      ),
    );
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Referral invite with $referralCode copied — ready to share.',
          ),
        ),
      );
  }
}

class _ReferralIllustration extends StatelessWidget {
  const _ReferralIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: const BoxDecoration(
        color: Tsl7tkColors.infoBackground,
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Transform.rotate(
            angle: -0.18,
            child: Container(
              width: 52,
              height: 74,
              decoration: BoxDecoration(
                color: Tsl7tkColors.navy,
                borderRadius: Tsl7tkRadius.buttonBorder,
                border: Border.all(color: Tsl7tkColors.white, width: 2),
              ),
              child: const Icon(
                Icons.confirmation_number_outlined,
                color: Tsl7tkColors.white,
                size: 24,
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(18, 8),
            child: Transform.rotate(
              angle: 0.16,
              child: Container(
                width: 52,
                height: 74,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.darkRed,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                  border: Border.all(color: Tsl7tkColors.white, width: 2),
                ),
                child: const Icon(
                  Icons.card_giftcard_outlined,
                  color: Tsl7tkColors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReferralStepRow extends StatelessWidget {
  const _ReferralStepRow({
    required this.icon,
    required this.badgeColor,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final Color badgeColor;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: Tsl7tkSizes.iconButtonDiameter,
          height: Tsl7tkSizes.iconButtonDiameter,
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: Tsl7tkRadius.buttonBorder,
          ),
          child: Icon(icon, color: Tsl7tkColors.white, size: 20),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: Tsl7tkTypography.title),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                description,
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.charcoal.withValues(alpha: 0.80),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
