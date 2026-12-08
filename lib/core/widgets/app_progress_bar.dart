import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Semantic progress bar variants for [Tsl7tkProgressBar].
enum Tsl7tkProgressVariant { navy, attention, healthy }

/// 4-6 px rounded linear progress indicator on a pale tint track.
class Tsl7tkProgressBar extends StatelessWidget {
  const Tsl7tkProgressBar({
    super.key,
    required this.value,
    this.variant = Tsl7tkProgressVariant.navy,
    this.height = Tsl7tkSizes.progressBarHeight,
    this.semanticLabel,
  });

  final double value;
  final Tsl7tkProgressVariant variant;
  final double height;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final double clampedValue = value.clamp(0.0, 1.0);
    final Color fillColor = _resolveFillColor();
    final Color trackColor = _resolveTrackColor();

    return Semantics(
      label: semanticLabel,
      value: '${(clampedValue * 100).round()}%',
      child: ClipRRect(
        borderRadius: Tsl7tkRadius.pillBorder,
        child: LinearProgressIndicator(
          value: clampedValue,
          minHeight: height,
          backgroundColor: trackColor,
          valueColor: AlwaysStoppedAnimation<Color>(fillColor),
        ),
      ),
    );
  }

  Color _resolveFillColor() {
    switch (variant) {
      case Tsl7tkProgressVariant.navy:
        return Tsl7tkColors.navy;
      case Tsl7tkProgressVariant.attention:
        return Tsl7tkColors.darkRed;
      case Tsl7tkProgressVariant.healthy:
        return Tsl7tkColors.green;
    }
  }

  Color _resolveTrackColor() {
    switch (variant) {
      case Tsl7tkProgressVariant.navy:
        return Tsl7tkColors.navyTint90;
      case Tsl7tkProgressVariant.attention:
        return Tsl7tkColors.darkRedTint90;
      case Tsl7tkProgressVariant.healthy:
        return Tsl7tkColors.greenTint90;
    }
  }
}
