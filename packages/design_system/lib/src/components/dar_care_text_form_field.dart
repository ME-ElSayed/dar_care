import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

/// Labeled input matching Figma `Mature / Field` (1:992) with 54px height,
/// 6px label gap, 18px radius, keyboard/autofill options, and announced errors.
class DarCareTextFormField extends StatelessWidget {
  const DarCareTextFormField({
    required this.label,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.hintText,
    this.errorText,
    this.validator,
    this.onSaved,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.obscureText = false,
    this.enabled = true,
    this.suffixIcon,
    this.onChanged,
    this.onSubmitted,
    super.key,
  }) : assert(
         controller == null || initialValue == null,
         'Set either controller or initialValue, not both.',
       );

  final String label;
  final TextEditingController? controller;
  final String? initialValue;
  final FocusNode? focusNode;
  final String? hintText;
  final String? errorText;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final AutovalidateMode autovalidateMode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final bool enabled;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(fontSize: 13.sp),
        ),
        SizedBox(height: DarCareSpacing.xs.h),
        Semantics(
          label: label,
          textField: true,
          child: TextFormField(
            controller: controller,
            initialValue: initialValue,
            focusNode: focusNode,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            textCapitalization: textCapitalization,
            autofillHints: autofillHints,
            obscureText: obscureText,
            enabled: enabled,
            validator: validator,
            forceErrorText: errorText,
            onSaved: onSaved,
            autovalidateMode: autovalidateMode,
            onChanged: onChanged,
            onFieldSubmitted: onSubmitted,
            textAlign: TextAlign.start,
            style: theme.textTheme.bodyLarge?.copyWith(fontSize: 16.sp),
            errorBuilder: (BuildContext context, String error) {
              return Semantics(
                liveRegion: true,
                label: error,
                child: ExcludeSemantics(
                  child: Text(
                    error,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.danger,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
              );
            },
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                color: colors.muted,
                fontSize: 16.sp,
              ),
              suffixIcon: suffixIcon,
              suffixIconConstraints: BoxConstraints(
                minWidth: math.max(48.0, 48.w),
                minHeight: math.max(48.0, 48.h),
              ),
              isDense: true,
              filled: true,
              fillColor: colors.paper,
              contentPadding: EdgeInsets.symmetric(
                horizontal: DarCareSpacing.lg.w,
                vertical: 15.h,
              ),
              constraints: BoxConstraints(minHeight: math.max(54.0, 54.h)),
              border: _border(colors.inputBorder, 1.5),
              enabledBorder: _border(colors.inputBorder, 1.5),
              focusedBorder: _border(colors.brand, 2),
              errorBorder: _border(colors.danger, 2),
              focusedErrorBorder: _border(colors.danger, 2),
              disabledBorder: _border(colors.inputBorder, 1.5),
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(DarCareRadii.field.r),
      borderSide: BorderSide(color: color, width: width.w),
    );
  }
}
