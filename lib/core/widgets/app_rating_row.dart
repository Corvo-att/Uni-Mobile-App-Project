import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Displays dark red star icons alongside numeric score and review count.
class Tsl7tkRatingRow extends StatelessWidget {
  const Tsl7tkRatingRow({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.maxStars = 5,
  });

  final double rating;
  final int reviewCount;
  final int maxStars;

  @override
  Widget build(BuildContext context) {
    final double clampedRating = rating.clamp(0.0, maxStars.toDouble());
    final String reviewLabel = reviewCount == 1 ? 'review' : 'reviews';

    return Semantics(
      label: '${clampedRating.toStringAsFixed(1)} out of $maxStars stars, $reviewCount $reviewLabel',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ...List<Widget>.generate(maxStars, (int index) {
            final double starThreshold = index + 1;
            final IconData icon;
            final Color color;

            if (clampedRating >= starThreshold) {
              icon = Icons.star_rounded;
              color = Tsl7tkColors.darkRed;
            } else if (clampedRating >= index + 0.5) {
              icon = Icons.star_half_rounded;
              color = Tsl7tkColors.darkRed;
            } else {
              icon = Icons.star_outline_rounded;
              color = Tsl7tkColors.gray;
            }

            return Icon(icon, size: 16, color: color);
          }),
          const SizedBox(width: Tsl7tkSpacing.xs),
          Text(
            '${clampedRating.toStringAsFixed(1)} ($reviewCount $reviewLabel)',
            style: Tsl7tkTypography.bodySmall,
          ),
        ],
      ),
    );
  }
}
