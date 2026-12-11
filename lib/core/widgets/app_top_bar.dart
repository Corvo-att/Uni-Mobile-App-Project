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
      backgroundColor: Tsl7tkColors.white,
      foregroundColor: Tsl7tkColors.charcoal,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      leadingWidth: canPop ? 64 : null,
      leading: canPop
          ? Padding(
              padding: const EdgeInsets.only(left: Tsl7tkSpacing.lg),
              child: Center(
                child: Tooltip(
                  message: 'Back',
                  child: InkWell(
                    onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: Tsl7tkSizes.iconButtonDiameter,
                      height: Tsl7tkSizes.iconButtonDiameter,
                      decoration: BoxDecoration(
                        color: Tsl7tkColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Tsl7tkColors.chipBorder),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Tsl7tkColors.charcoal,
                        size: Tsl7tkSizes.iconSize,
                      ),
                    ),
                  ),
                ),
              ),
            )
          : null,
      titleSpacing: canPop ? Tsl7tkSpacing.md : Tsl7tkSpacing.lg,
      title: Text(
        title,
        style: Tsl7tkTypography.headlineMedium.copyWith(
          color: Tsl7tkColors.charcoal,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: actions,
      bottom: bottom,
    );
  }
}
