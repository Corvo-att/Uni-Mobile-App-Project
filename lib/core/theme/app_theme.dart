import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds the Material 3 theme for the Tsl7tk application.
ThemeData tsl7tkTheme() {
  const ColorScheme colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Tsl7tkColors.navy,
    onPrimary: Tsl7tkColors.white,
    secondary: Tsl7tkColors.darkRed,
    onSecondary: Tsl7tkColors.white,
    tertiary: Tsl7tkColors.green,
    onTertiary: Tsl7tkColors.white,
    error: Tsl7tkColors.errorForeground,
    onError: Tsl7tkColors.white,
    surface: Tsl7tkColors.lightGray,
    onSurface: Tsl7tkColors.charcoal,
    outline: Tsl7tkColors.inputBorder,
    surfaceContainerLowest: Tsl7tkColors.white,
  );

  const OutlineInputBorder defaultInputBorder = OutlineInputBorder(
    borderRadius: Tsl7tkRadius.inputBorder,
    borderSide: BorderSide(color: Tsl7tkColors.inputBorder, width: 1),
  );

  const OutlineInputBorder focusedInputBorder = OutlineInputBorder(
    borderRadius: Tsl7tkRadius.inputBorder,
    borderSide: BorderSide(
      color: Tsl7tkColors.navy,
      width: Tsl7tkSizes.focusOutlineWidth,
    ),
  );

  const OutlineInputBorder errorInputBorder = OutlineInputBorder(
    borderRadius: Tsl7tkRadius.inputBorder,
    borderSide: BorderSide(
      color: Tsl7tkColors.errorForeground,
      width: Tsl7tkSizes.outlinedBorderWidth,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: Tsl7tkColors.white,
    textTheme: const TextTheme(
      displayMedium: Tsl7tkTypography.display,
      headlineLarge: Tsl7tkTypography.headlineLarge,
      headlineMedium: Tsl7tkTypography.headlineMedium,
      titleMedium: Tsl7tkTypography.title,
      bodyLarge: Tsl7tkTypography.bodyLarge,
      bodyMedium: Tsl7tkTypography.bodyMedium,
      bodySmall: Tsl7tkTypography.bodySmall,
      labelLarge: Tsl7tkTypography.labelLarge,
      labelSmall: Tsl7tkTypography.labelSmall,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Tsl7tkColors.white,
      foregroundColor: Tsl7tkColors.charcoal,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: Tsl7tkTypography.headlineMedium.copyWith(
        color: Tsl7tkColors.charcoal,
        fontWeight: FontWeight.w700,
      ),
      iconTheme: const IconThemeData(
        color: Tsl7tkColors.charcoal,
        size: Tsl7tkSizes.iconSize,
      ),
    ),
    cardTheme: const CardThemeData(
      color: Tsl7tkColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: Tsl7tkRadius.cardBorder),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Tsl7tkColors.lightGray,
      hintStyle: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Tsl7tkSpacing.lg,
        vertical: Tsl7tkSpacing.md,
      ),
      border: defaultInputBorder,
      enabledBorder: defaultInputBorder,
      focusedBorder: focusedInputBorder,
      errorBorder: errorInputBorder,
      focusedErrorBorder: errorInputBorder,
      errorStyle: Tsl7tkTypography.bodySmall.copyWith(
        color: Tsl7tkColors.errorForeground,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll<Color>(Tsl7tkColors.white),
      trackColor: WidgetStateProperty.resolveWith<Color>((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.selected)) {
          return Tsl7tkColors.darkRed;
        }
        return Tsl7tkColors.gray;
      }),
      trackOutlineColor: const WidgetStatePropertyAll<Color>(
        Colors.transparent,
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: Tsl7tkColors.darkRed,
      unselectedLabelColor: Tsl7tkColors.charcoal,
      indicatorColor: Tsl7tkColors.darkRed,
      labelStyle: Tsl7tkTypography.labelLarge,
      unselectedLabelStyle: Tsl7tkTypography.labelLarge,
    ),
    dividerTheme: const DividerThemeData(
      color: Tsl7tkColors.chipBorder,
      thickness: 1,
      space: 1,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Tsl7tkColors.white,
      selectedItemColor: Tsl7tkColors.darkRed,
      unselectedItemColor: Tsl7tkColors.navy,
      selectedLabelStyle: Tsl7tkTypography.labelSmall,
      unselectedLabelStyle: Tsl7tkTypography.labelSmall,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    iconTheme: const IconThemeData(
      color: Tsl7tkColors.navy,
      size: Tsl7tkSizes.iconSize,
    ),
  );
}
