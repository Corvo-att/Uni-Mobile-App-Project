import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';

/// 3-step checkout progress header: 1 Delivery -> 2 Review -> 3 Request sent.
class OrderStepIndicator extends StatelessWidget {
  const OrderStepIndicator({
    super.key,
    required this.currentStep,
  });

  /// 1 = Delivery, 2 = Review, 3 = Request sent.
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _StepBadge(
          stepNumber: 1,
          label: 'Delivery',
          isActive: currentStep == 1,
          isCompleted: currentStep > 1,
        ),
        const Expanded(
          child: Divider(
            color: Tsl7tkColors.chipBorder,
            thickness: 1.5,
            indent: Tsl7tkSpacing.sm,
            endIndent: Tsl7tkSpacing.sm,
          ),
        ),
        _StepBadge(
          stepNumber: 2,
          label: 'Review',
          isActive: currentStep == 2,
          isCompleted: currentStep > 2,
        ),
        const Expanded(
          child: Divider(
            color: Tsl7tkColors.chipBorder,
            thickness: 1.5,
            indent: Tsl7tkSpacing.sm,
            endIndent: Tsl7tkSpacing.sm,
          ),
        ),
        _StepBadge(
          stepNumber: 3,
          label: 'Request sent',
          isActive: currentStep == 3,
          isCompleted: false,
        ),
      ],
    );
  }
}

class _StepBadge extends StatelessWidget {
  const _StepBadge({
    required this.stepNumber,
    required this.label,
    required this.isActive,
    required this.isCompleted,
  });

  final int stepNumber;
  final String label;
  final bool isActive;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final Color circleBg = isCompleted
        ? Tsl7tkColors.green
        : isActive
            ? Tsl7tkColors.navy
            : Tsl7tkColors.lightGray;
    final Color circleFg = (isCompleted || isActive)
        ? Tsl7tkColors.white
        : Tsl7tkColors.gray;
    final Color textColor = (isCompleted || isActive)
        ? Tsl7tkColors.charcoal
        : Tsl7tkColors.gray;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: circleBg,
            shape: BoxShape.circle,
            border: (isCompleted || isActive)
                ? null
                : Border.all(color: Tsl7tkColors.chipBorder),
          ),
          alignment: Alignment.center,
          child: isCompleted
              ? const Icon(Icons.check_rounded, size: 14, color: Tsl7tkColors.white)
              : Text(
                  '$stepNumber',
                  style: Tsl7tkTypography.labelSmall.copyWith(color: circleFg),
                ),
        ),
        const SizedBox(width: Tsl7tkSpacing.xs),
        Text(
          label,
          style: Tsl7tkTypography.labelSmall.copyWith(
            color: textColor,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
