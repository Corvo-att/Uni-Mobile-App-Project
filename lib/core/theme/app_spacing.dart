import 'package:material_ui/material_ui.dart';

/// 8 px grid spacing tokens for Tsl7tk screens and components.
abstract final class Tsl7tkSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 40.0;

  static const EdgeInsets screenHorizontal = EdgeInsets.symmetric(
    horizontal: lg,
  );
  static const EdgeInsets screenAll = EdgeInsets.all(lg);
  static const EdgeInsets cardPadding = EdgeInsets.all(lg);
}

/// Corner radius tokens for Tsl7tk components.
abstract final class Tsl7tkRadius {
  static const double sm = 8.0;
  static const double button = 12.0;
  static const double input = 12.0;
  static const double alert = 12.0;
  static const double card = 16.0;
  static const double pill = 999.0;

  static const BorderRadius buttonBorder = BorderRadius.all(
    Radius.circular(button),
  );
  static const BorderRadius inputBorder = BorderRadius.all(
    Radius.circular(input),
  );
  static const BorderRadius alertBorder = BorderRadius.all(
    Radius.circular(alert),
  );
  static const BorderRadius cardBorder = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius pillBorder = BorderRadius.all(
    Radius.circular(pill),
  );
}

/// Standard dimensions and touch target constants for Tsl7tk components.
abstract final class Tsl7tkSizes {
  static const double minTouchTarget = 48.0;
  static const double buttonHeight = 48.0;
  static const double buttonHorizontalPadding = 24.0;
  static const double iconButtonDiameter = 40.0;
  static const double iconSize = 24.0;
  static const double textAreaMinHeight = 96.0;
  static const double progressBarHeight = 6.0;
  static const double focusOutlineWidth = 2.0;
  static const double outlinedBorderWidth = 1.5;
}
