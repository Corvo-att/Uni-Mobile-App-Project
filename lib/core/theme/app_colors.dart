import 'package:material_ui/material_ui.dart';

/// Color tokens for the Tsl7tk design system.
///
/// Always pull colors from this class rather than hard-coding hex values.
abstract final class Tsl7tkColors {
  // Core palette
  static const Color navy = Color(0xFF17365D); // primary
  static const Color darkRed = Color(0xFF790D16); // secondary / accent / CTA
  static const Color green = Color(0xFF2E7D32); // tertiary / success / verified
  static const Color charcoal = Color(0xFF1F2937); // neutral / primary text
  static const Color lightGray = Color(0xFFF4F6F9); // surface / background
  static const Color gray = Color(0xFF8A9AA6); // muted (decorative / >=14px)
  static const Color white = Color(0xFFFFFFFF);

  // Semantic tints
  static const Color errorForeground = darkRed;
  static const Color errorBackground = Color(0xFFFDECEC);

  static const Color successForeground = green;
  static const Color successBackground = Color(0xFFE8F5E9);

  static const Color highlightForeground = Color(0xFFB45309); // Top Rated
  static const Color highlightBackground = Color(0xFFFFF3E0);

  static const Color infoForeground = navy;
  static const Color infoBackground = Color(0xFFE3ECFB);

  // Borders
  static const Color inputBorder = Color(0xFFC9D1DB);
  static const Color chipBorder = Color(0xFFD5DBE3);

  // Tonal pressed states (Dark 1 = 28% black mix) & pale tints (Tint 90)
  static const Color navyDark1 = Color(0xFF112743);
  static const Color darkRedDark1 = Color(0xFF570910);
  static const Color greenDark1 = Color(0xFF215A24);
  static const Color charcoalDark1 = Color(0xFF161E28);
  static const Color infoBackgroundPressed = Color(0xFFD0DFF7);

  static const Color navyTint90 = Color(0xFFE8EBEF);
  static const Color darkRedTint90 = Color(0xFFF2E7E8);
  static const Color greenTint90 = Color(0xFFEAEFEA);

  // Opacity
  static const double disabledOpacity = 0.40;
}
