import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Typography scale for Tsl7tk.
///
/// Headlines and labels use `Plus Jakarta Sans`, and body copy uses `Inter`.
/// To bundle the fonts natively, add `.ttf` files under `assets/fonts/` and
/// declare them in `pubspec.yaml` (or wire `google_fonts` when online) — every
/// style in the app references these constants automatically.
abstract final class Tsl7tkTypography {
  static const String headlineFontFamily = 'Plus Jakarta Sans';
  static const String bodyFontFamily = 'Inter';
  static const String labelFontFamily = 'Plus Jakarta Sans';
  static const List<String> fontFallback = <String>['Roboto', 'sans-serif'];

  static const TextStyle display = TextStyle(
    fontFamily: headlineFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle headlineLarge = TextStyle(
    fontFamily: headlineFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: headlineFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle title = TextStyle(
    fontFamily: headlineFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: bodyFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle labelLarge = TextStyle(
    fontFamily: labelFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    color: Tsl7tkColors.charcoal,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: labelFontFamily,
    fontFamilyFallback: fontFallback,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    color: Tsl7tkColors.charcoal,
  );
}
