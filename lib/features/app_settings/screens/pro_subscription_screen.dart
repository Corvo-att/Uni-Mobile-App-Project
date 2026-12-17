import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Tsl7tk Pro subscription screen (UI-only).
class ProSubscriptionScreen extends StatefulWidget {
  const ProSubscriptionScreen({super.key});

  @override
  State<ProSubscriptionScreen> createState() => _ProSubscriptionScreenState();
}

class _ProSubscriptionScreenState extends State<ProSubscriptionScreen> {
  bool _isYearly = true;

  @override
  Widget build(BuildContext context) {
    final String renewalText = _isYearly
        ? 'EGP 0.00 due today · then EGP 1,290/year'
        : 'EGP 0.00 due today · then EGP 149/month';

    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Tsl7tk Pro'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Hero Pro offer banner
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[Tsl7tkColors.navy, Tsl7tkColors.navyDark1],
                ),
                borderRadius: Tsl7tkRadius.cardBorder,
              ),
              child: Stack(
                children: <Widget>[
                  Positioned(
                    right: -18,
                    top: -18,
                    child: Icon(
                      Icons.workspace_premium_rounded,
                      size: 132,
                      color: Tsl7tkColors.white.withValues(alpha: 0.07),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(Tsl7tkSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: Tsl7tkSpacing.sm,
                                vertical: Tsl7tkSpacing.xs,
                              ),
                              decoration: const BoxDecoration(
                                color: Tsl7tkColors.darkRed,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(Tsl7tkRadius.sm),
                                ),
                              ),
                              child: Text(
                                'PRO',
                                style: Tsl7tkTypography.labelSmall.copyWith(
                                  color: Tsl7tkColors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: Tsl7tkSpacing.sm),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: Tsl7tkSpacing.sm,
                                vertical: Tsl7tkSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: Tsl7tkColors.white.withValues(
                                  alpha: 0.14,
                                ),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(Tsl7tkRadius.sm),
                                ),
                              ),
                              child: Text(
                                '2 MONTHS FREE',
                                style: Tsl7tkTypography.labelSmall.copyWith(
                                  color: Tsl7tkColors.white,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        Text(
                          '2 months of Pro for free',
                          style: Tsl7tkTypography.headlineLarge.copyWith(
                            color: Tsl7tkColors.white,
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.sm),
                        Text(
                          'Priority roadside care, zero parts delivery fees, and exclusive member savings at verified workshops.',
                          style: Tsl7tkTypography.bodyMedium.copyWith(
                            color: Tsl7tkColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: Tsl7tkSpacing.lg),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Tsl7tkSpacing.md,
                            vertical: Tsl7tkSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: Tsl7tkColors.white.withValues(alpha: 0.1),
                            borderRadius: Tsl7tkRadius.inputBorder,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              _HeroStat(value: '0 EGP', label: 'Delivery'),
                              _HeroStat(value: 'Up to 15%', label: 'Service off'),
                              _HeroStat(value: '24/7', label: 'Priority'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),

            // Plan benefits
            Text(
              'Everything included in Pro',
              style: Tsl7tkTypography.headlineMedium,
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Container(
              padding: Tsl7tkSpacing.cardPadding,
              decoration: BoxDecoration(
                color: Tsl7tkColors.white,
                borderRadius: Tsl7tkRadius.cardBorder,
                border: Border.all(color: Tsl7tkColors.chipBorder),
              ),
              child: const Column(
                children: <Widget>[
                  _ProBenefitRow(
                    icon: Icons.local_shipping_outlined,
                    title: 'Free spare-parts delivery',
                    subtitle: 'Zero delivery fees on all eligible parts orders.',
                  ),
                  Divider(height: Tsl7tkSpacing.xl),
                  _ProBenefitRow(
                    icon: Icons.flash_on_outlined,
                    title: 'Priority roadside support',
                    subtitle: 'Faster mechanic dispatch and 24/7 priority care.',
                  ),
                  Divider(height: Tsl7tkSpacing.xl),
                  _ProBenefitRow(
                    icon: Icons.build_circle_outlined,
                    title: 'Up to 15% off maintenance',
                    subtitle: 'Member pricing at verified partner workshops.',
                  ),
                  Divider(height: Tsl7tkSpacing.xl),
                  _ProBenefitRow(
                    icon: Icons.confirmation_number_outlined,
                    title: 'Exclusive monthly vouchers',
                    subtitle: 'Extra promo codes and double reward points.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),

            // Plan selection
            Text('Choose your plan', style: Tsl7tkTypography.headlineMedium),
            const SizedBox(height: Tsl7tkSpacing.md),
            Row(
              children: <Widget>[
                Expanded(
                  child: _PlanOptionCard(
                    title: 'Monthly',
                    price: 'EGP 149',
                    period: 'per month',
                    isSelected: !_isYearly,
                    onTap: () => setState(() => _isYearly = false),
                  ),
                ),
                const SizedBox(width: Tsl7tkSpacing.md),
                Expanded(
                  child: _PlanOptionCard(
                    title: 'Yearly',
                    price: 'EGP 1,290',
                    period: 'per year',
                    badgeText: 'Save 28%',
                    isSelected: _isYearly,
                    onTap: () => setState(() => _isYearly = true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.md,
                vertical: Tsl7tkSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: Tsl7tkColors.lightGray,
                borderRadius: Tsl7tkRadius.inputBorder,
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.verified_outlined,
                    size: 18,
                    color: Tsl7tkColors.green,
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  Expanded(
                    child: Text(
                      renewalText,
                      style: Tsl7tkTypography.bodySmall.copyWith(
                        color: Tsl7tkColors.charcoal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Tsl7tkSpacing.xl),

            // Primary CTA
            Tsl7tkButton(
              label: 'Start 2-month free trial',
              isFullWidth: true,
              onPressed: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Pro subscription preview — backend will be connected later.',
                      ),
                    ),
                  );
              },
            ),
            const SizedBox(height: Tsl7tkSpacing.md),
            Text(
              'No payment is charged during your 2-month free trial. Cancel anytime before renewal.',
              textAlign: TextAlign.center,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          value,
          style: Tsl7tkTypography.title.copyWith(color: Tsl7tkColors.white),
        ),
        Text(
          label,
          style: Tsl7tkTypography.labelSmall.copyWith(
            color: Tsl7tkColors.white.withValues(alpha: 0.75),
          ),
        ),
      ],
    );
  }
}

class _ProBenefitRow extends StatelessWidget {
  const _ProBenefitRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Tsl7tkColors.navyTint90,
            borderRadius: BorderRadius.all(Radius.circular(Tsl7tkRadius.sm)),
          ),
          child: Icon(icon, color: Tsl7tkColors.navy, size: 22),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: Tsl7tkTypography.title),
              const SizedBox(height: Tsl7tkSpacing.xs),
              Text(
                subtitle,
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: Tsl7tkSpacing.sm),
        const Icon(
          Icons.check_circle_rounded,
          color: Tsl7tkColors.green,
          size: 18,
        ),
      ],
    );
  }
}

class _PlanOptionCard extends StatelessWidget {
  const _PlanOptionCard({
    required this.title,
    required this.price,
    required this.period,
    this.badgeText,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String price;
  final String period;
  final String? badgeText;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: Container(
        padding: Tsl7tkSpacing.cardPadding,
        decoration: BoxDecoration(
          color: isSelected ? Tsl7tkColors.navyTint90 : Tsl7tkColors.white,
          borderRadius: Tsl7tkRadius.cardBorder,
          border: Border.all(
            color: isSelected ? Tsl7tkColors.navy : Tsl7tkColors.chipBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: isSelected ? Tsl7tkColors.navy : Tsl7tkColors.gray,
                ),
                const SizedBox(width: Tsl7tkSpacing.xs),
                Expanded(child: Text(title, style: Tsl7tkTypography.title)),
                if (badgeText != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: const BoxDecoration(
                      color: Tsl7tkColors.successBackground,
                      borderRadius: BorderRadius.all(
                        Radius.circular(Tsl7tkRadius.sm),
                      ),
                    ),
                    child: Text(
                      badgeText!,
                      style: Tsl7tkTypography.labelSmall.copyWith(
                        color: Tsl7tkColors.green,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(price, style: Tsl7tkTypography.headlineMedium),
            const SizedBox(height: Tsl7tkSpacing.xs),
            Text(
              period,
              style: Tsl7tkTypography.bodySmall.copyWith(
                color: Tsl7tkColors.gray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
