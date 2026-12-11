# Tsl7tk Mobile App

Flutter application connecting car owners in Egypt with mechanics, repair centers, and spare-parts sellers.

## Project Structure

```text
lib/
├── app.dart                              # MaterialApp root with tsl7tkTheme & AppRouter
├── main.dart                             # Entry point launching Tsl7tkApp
├── core/
│   ├── assets/
│   │   ├── app_assets.dart               # Tsl7tkAssets path constants
│   │   └── assets.dart                   # Barrel export
│   ├── routing/
│   │   ├── app_routes.dart               # Named route constants
│   │   ├── app_router.dart               # Central onGenerateRoute handler
│   │   └── routing.dart                  # Barrel export
│   ├── theme/
│   │   ├── app_colors.dart               # Tsl7tkColors palette, tints, and states
│   │   ├── app_spacing.dart              # Tsl7tkSpacing, Tsl7tkRadius, Tsl7tkSizes
│   │   ├── app_typography.dart           # Tsl7tkTypography scale
│   │   ├── app_theme.dart                # tsl7tkTheme() ThemeData
│   │   └── theme.dart                    # Barrel export
│   └── widgets/
│       ├── app_alert.dart                # Tsl7tkAlert (error, success, info)
│       ├── app_badge.dart                # Tsl7tkBadge (.verified, .topRated)
│       ├── app_button.dart               # Tsl7tkButton (primary, accent, secondary, inverted, outlined, textLink)
│       ├── app_chip.dart                 # Tsl7tkFilterChip
│       ├── app_icon_button.dart          # Tsl7tkCircleIconButton
│       ├── app_logo.dart                 # Tsl7tkLogo SVG vector widget
│       ├── app_progress_bar.dart         # Tsl7tkProgressBar
│       ├── app_quick_action_row.dart     # Tsl7tkQuickActionRow (Call, Chat, Directions)
│       ├── app_rating_row.dart           # Tsl7tkRatingRow
│       ├── app_section_placeholder.dart  # Starter placeholder card
│       ├── app_service_tile.dart         # Home 2x2 service grid tile
│       ├── app_text_field.dart           # Tsl7tkTextField, Tsl7tkSearchField, Tsl7tkDropdownField
│       ├── app_top_bar.dart              # Tsl7tkAppBar
│       └── widgets.dart                  # Barrel export
└── features/
    └── profile_orders/                   # Group 5: Profile, Vouchers & Orders (Pages 31–38)
        ├── models/
        │   └── profile_orders_models.dart
        ├── screens/
        │   ├── about_app_screen.dart     # Page 38: About App & Network
        │   ├── account_profile_screen.dart # Page 31: Account / Profile
        │   ├── orders_history_screen.dart  # Page 37: Orders & Parts History
        │   ├── refer_friend_screen.dart  # Page 33: Refer a Friend
        │   ├── settings_screen.dart      # Page 32: Settings
        │   └── vouchers_screen.dart      # Pages 34–36: Vouchers shell + Got a code?
        ├── widgets/
        │   ├── voucher_card.dart
        │   ├── vouchers_active_tab.dart  # Page 34: Vouchers — Active
        │   ├── vouchers_expired_tab.dart # Page 36: Vouchers — Expired
        │   └── vouchers_used_tab.dart    # Page 35: Vouchers — Used
        └── profile_orders.dart           # Barrel export
```

## Team Guidelines

1. **Adding your feature pages & routes:**
   - Create your assigned feature folder under `lib/features/<group_name>/`.
   - Add your route constants to `AppRoutes` in `lib/core/routing/app_routes.dart`.
   - Register the routes in `AppRouter.onGenerateRoute` in `lib/core/routing/app_router.dart` (and replace the root `'/'` screen when your team connects the auth/home entry).
2. **Always import `material_ui`, not `flutter/material.dart`:**
   This project runs on Flutter 3.50+, where `package:flutter/material.dart` is deprecated in favor of:
   ```dart
   import 'package:material_ui/material_ui.dart';
   ```
3. **Use the barrel imports for shared UI & routing:**
   ```dart
   import 'package:mobile_app_project/core/theme/theme.dart';
   import 'package:mobile_app_project/core/widgets/widgets.dart';
   import 'package:mobile_app_project/core/routing/routing.dart';
   ```
4. **Never hardcode colors, text styles, or spacing:**
   Always pull from `Tsl7tkColors`, `Tsl7tkTypography`, `Tsl7tkSpacing`, `Tsl7tkRadius`, and `Tsl7tkSizes`.
5. **Using the brand logo (`Tsl7tkLogo`):**
   Use `Tsl7tkLogo` from `core/widgets/widgets.dart` (powered by the official SVGs in `assets/logo/`):
   ```dart
   const Tsl7tkLogo.lockup(width: 220)       // Full lockup on light backgrounds (>= 200 px)
   const Tsl7tkLogo.lockupWhite(width: 220)  // Reversed white lockup on navy/dark headers
   const Tsl7tkLogo.mark(width: 48)          // Square car + wrench mark for smaller spaces (< 200 px)
   const Tsl7tkLogo.lockupArabic(width: 220) // Arabic lockup
   ```
6. **Adding the bundled fonts (`Plus Jakarta Sans` & `Inter`):**
   `Tsl7tkTypography` already references `'Plus Jakarta Sans'` and `'Inter'`. When you are ready to bundle the `.ttf` font files, place them under `assets/fonts/` and register both families in `pubspec.yaml` under `flutter.fonts` — all screens and widgets will pick them up automatically.

## Verification

Run static analysis and widget tests before pushing:

```powershell
flutter analyze
flutter test
```
