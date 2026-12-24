import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Standard navy top bar used across Tsl7tk sub-screens and root tabs.
class Tsl7tkAppBar extends StatelessWidget implements PreferredSizeWidget {
  const Tsl7tkAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onBackPressed,
    this.actions,
    this.bottom,
  });

  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0.0),
  );

  @override
  Widget build(BuildContext context) {
    final bool canPop =
        showBackButton &&
        (onBackPressed != null || Navigator.of(context).canPop());

    return AppBar(
      backgroundColor: Tsl7tkColors.navy,
      foregroundColor: Tsl7tkColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      leading: canPop
          ? IconButton(
              onPressed: onBackPressed ?? () => Navigator.of(context).maybePop(),
              tooltip: 'Back',
              constraints: const BoxConstraints(
                minWidth: Tsl7tkSizes.minTouchTarget,
                minHeight: Tsl7tkSizes.minTouchTarget,
              ),
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: Tsl7tkColors.white,
                size: Tsl7tkSizes.iconSize,
              ),
            )
          : null,
      titleSpacing: canPop ? 0 : Tsl7tkSpacing.lg,
      title: Text(
        title,
        style: Tsl7tkTypography.headlineMedium.copyWith(
          color: Tsl7tkColors.white,
        ),
      ),
      actions: actions,
      bottom: bottom,
    );
  }
}
