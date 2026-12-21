import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';

/// Role segmented toggle (`Car Owner` / `Provider`) shared by Login and Sign Up.
class AuthRoleToggle extends StatelessWidget {
  const AuthRoleToggle({
    super.key,
    required this.isProvider,
    required this.onChanged,
  });

  final bool isProvider;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Tsl7tkSpacing.xs),
      decoration: BoxDecoration(
        color: Tsl7tkColors.lightGray,
        borderRadius: Tsl7tkRadius.pillBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _RoleSegment(
              label: 'Car owner',
              icon: Icons.person_outline_rounded,
              selected: !isProvider,
              onTap: () => onChanged(false),
            ),
          ),
          const SizedBox(width: Tsl7tkSpacing.xs),
          Expanded(
            child: _RoleSegment(
              label: 'Provider',
              icon: Icons.build_outlined,
              selected: isProvider,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleSegment extends StatelessWidget {
  const _RoleSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color background =
        selected ? Tsl7tkColors.navy : Colors.transparent;
    final Color foreground =
        selected ? Tsl7tkColors.white : Tsl7tkColors.charcoal;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: background,
        borderRadius: Tsl7tkRadius.pillBorder,
        child: InkWell(
          onTap: onTap,
          borderRadius: Tsl7tkRadius.pillBorder,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: Tsl7tkSizes.minTouchTarget,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.md,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(icon, size: 18, color: foreground),
                  const SizedBox(width: Tsl7tkSpacing.xs),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tsl7tkTypography.labelLarge.copyWith(
                        color: foreground,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
