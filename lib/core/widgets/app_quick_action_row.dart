import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Three equal-width quick actions (Call, Chat, Directions) for provider detail.
class Tsl7tkQuickActionRow extends StatelessWidget {
  const Tsl7tkQuickActionRow({
    super.key,
    required this.onCall,
    required this.onChat,
    required this.onDirections,
  });

  final VoidCallback? onCall;
  final VoidCallback? onChat;
  final VoidCallback? onDirections;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: _QuickActionButton(
            icon: Icons.phone_outlined,
            label: 'Call',
            backgroundColor: Tsl7tkColors.navy,
            onTap: onCall,
          ),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.chat_bubble_outline_rounded,
            label: 'Chat',
            backgroundColor: Tsl7tkColors.darkRed,
            onTap: onChat,
          ),
        ),
        const SizedBox(width: Tsl7tkSpacing.md),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.directions_outlined,
            label: 'Directions',
            backgroundColor: Tsl7tkColors.navy,
            onTap: onDirections,
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onTap != null;

    final Widget content = Material(
      color: backgroundColor,
      borderRadius: Tsl7tkRadius.buttonBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.buttonBorder,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: Tsl7tkSizes.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.sm,
              vertical: Tsl7tkSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  icon,
                  color: Tsl7tkColors.white,
                  size: Tsl7tkSizes.iconSize,
                ),
                const SizedBox(height: Tsl7tkSpacing.xs),
                Text(
                  label,
                  style: Tsl7tkTypography.labelSmall.copyWith(
                    color: Tsl7tkColors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return isEnabled
        ? content
        : Opacity(opacity: Tsl7tkColors.disabledOpacity, child: content);
  }
}
