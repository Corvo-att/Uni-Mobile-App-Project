import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

/// Branded text input and multiline text area matching Tsl7tk tokens.
class Tsl7tkTextField extends StatelessWidget {
  const Tsl7tkTextField({
    super.key,
    this.label,
    this.hintText,
    this.helperText,
    this.errorText,
    this.leadingIcon,
    this.trailingIcon,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.isTextArea = false,
    this.fillColor = Tsl7tkColors.lightGray,
  });

  final String? label;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final IconData? leadingIcon;
  final Widget? trailingIcon;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool enabled;
  final bool isTextArea;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final Widget field = TextFormField(
      controller: controller,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      validator: validator,
      keyboardType: isTextArea ? TextInputType.multiline : keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      enabled: enabled,
      minLines: isTextArea ? 4 : 1,
      maxLines: isTextArea ? 6 : 1,
      style: Tsl7tkTypography.bodyMedium,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor,
        hintText: hintText,
        errorText: errorText,
        prefixIcon: leadingIcon != null
            ? Icon(leadingIcon, color: Tsl7tkColors.navy, size: 22)
            : null,
        suffixIcon: trailingIcon,
        constraints: isTextArea
            ? const BoxConstraints(minHeight: Tsl7tkSizes.textAreaMinHeight)
            : const BoxConstraints(minHeight: Tsl7tkSizes.minTouchTarget),
      ),
    );

    if (label == null && helperText == null) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (label != null) ...<Widget>[
          Text(label!, style: Tsl7tkTypography.labelSmall),
          const SizedBox(height: Tsl7tkSpacing.xs),
        ],
        field,
        if (helperText != null && errorText == null) ...<Widget>[
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(helperText!, style: Tsl7tkTypography.bodySmall),
        ],
      ],
    );
  }
}

/// Search field with a leading search icon and optional clear action.
class Tsl7tkSearchField extends StatelessWidget {
  const Tsl7tkSearchField({
    super.key,
    this.controller,
    this.hintText = 'Search mechanics, parts, or services',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.fillColor = Tsl7tkColors.lightGray,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return Tsl7tkTextField(
      controller: controller,
      hintText: hintText,
      leadingIcon: Icons.search_rounded,
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      fillColor: fillColor,
      trailingIcon: onClear != null
          ? IconButton(
              onPressed: onClear,
              tooltip: 'Clear search',
              icon: const Icon(
                Icons.close_rounded,
                color: Tsl7tkColors.navy,
                size: 20,
              ),
            )
          : null,
    );
  }
}

/// Read-only selector field with trailing chevron that opens a bottom sheet.
class Tsl7tkDropdownField extends StatelessWidget {
  const Tsl7tkDropdownField({
    super.key,
    required this.onTap,
    this.label,
    this.value,
    this.placeholder = 'Select an option',
    this.leadingIcon,
    this.errorText,
    this.fillColor = Tsl7tkColors.lightGray,
  });

  final VoidCallback onTap;
  final String? label;
  final String? value;
  final String placeholder;
  final IconData? leadingIcon;
  final String? errorText;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final bool hasValue = value != null && value!.isNotEmpty;
    final Color borderColor = errorText != null
        ? Tsl7tkColors.errorForeground
        : Tsl7tkColors.inputBorder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (label != null) ...<Widget>[
          Text(label!, style: Tsl7tkTypography.labelSmall),
          const SizedBox(height: Tsl7tkSpacing.xs),
        ],
        Material(
          color: fillColor,
          borderRadius: Tsl7tkRadius.inputBorder,
          child: InkWell(
            onTap: onTap,
            borderRadius: Tsl7tkRadius.inputBorder,
            child: Container(
              constraints: const BoxConstraints(
                minHeight: Tsl7tkSizes.minTouchTarget,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.md,
                vertical: Tsl7tkSpacing.md,
              ),
              decoration: BoxDecoration(
                borderRadius: Tsl7tkRadius.inputBorder,
                border: Border.all(
                  color: borderColor,
                  width: errorText != null
                      ? Tsl7tkSizes.outlinedBorderWidth
                      : 1,
                ),
              ),
              child: Row(
                children: <Widget>[
                  if (leadingIcon != null) ...<Widget>[
                    Icon(leadingIcon, color: Tsl7tkColors.navy, size: 22),
                    const SizedBox(width: Tsl7tkSpacing.md),
                  ],
                  Expanded(
                    child: Text(
                      hasValue ? value! : placeholder,
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: hasValue
                            ? Tsl7tkColors.charcoal
                            : Tsl7tkColors.gray,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: Tsl7tkSpacing.sm),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Tsl7tkColors.navy,
                    size: Tsl7tkSizes.iconSize,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (errorText != null) ...<Widget>[
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text(
            errorText!,
            style: Tsl7tkTypography.bodySmall.copyWith(
              color: Tsl7tkColors.errorForeground,
            ),
          ),
        ],
      ],
    );
  }
}
