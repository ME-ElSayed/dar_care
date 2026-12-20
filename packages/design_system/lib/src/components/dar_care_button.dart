import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

/// Visual treatment for [DarCareButton] matching Figma `Mature / Button` (1:1012).
enum DarCareButtonVariant { primary, secondary }

/// Vertical height preset for [DarCareButton] (`regular`: 54px, `compact`: 48px).
enum DarCareButtonSize { regular, compact }

/// Shared Dar Care button supporting primary/outlined variants, compact sizing,
/// disabled tokens, and reduced-motion transitions.
class DarCareButton extends StatelessWidget {
  const DarCareButton({
    required this.label,
    required this.onPressed,
    this.semanticLabel,
    this.variant = DarCareButtonVariant.primary,
    this.size = DarCareButtonSize.regular,
    super.key,
  });

  final String label;
  final String? semanticLabel;
  final VoidCallback? onPressed;
  final DarCareButtonVariant variant;
  final DarCareButtonSize size;

  @override
  Widget build(BuildContext context) {
    final colors = context.customColors;
    final isCompact = size == DarCareButtonSize.compact;
    final isPrimary = variant == DarCareButtonVariant.primary;
    final height = isCompact ? 48.0 : 54.0;
    final labelStyle =
        (isCompact
                ? Theme.of(context).textTheme.titleSmall
                : Theme.of(context).textTheme.labelLarge)
            ?.copyWith(
              fontSize: (isCompact ? 14 : 16).sp,
              height: isCompact ? 21 / 14 : 1.5,
              fontWeight: FontWeight.w600,
            );
    final animationDuration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 250);
    final button = isPrimary
        ? FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: colors.brand,
              foregroundColor: colors.paper,
              disabledBackgroundColor: colors.blue,
              disabledForegroundColor: colors.muted,
              minimumSize: Size.fromHeight(math.max(height, height.h)),
              padding: EdgeInsets.symmetric(
                horizontal: DarCareSpacing.lg.w,
                vertical: isCompact ? DarCareSpacing.md.h : 15.h,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(DarCareRadii.button.r),
              ),
              textStyle: labelStyle,
              animationDuration: animationDuration,
            ),
            child: Text(label, textAlign: TextAlign.center),
          )
        : OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              backgroundColor: colors.paper,
              foregroundColor: colors.brand,
              disabledBackgroundColor: colors.paper,
              disabledForegroundColor: colors.muted,
              minimumSize: Size.fromHeight(math.max(height, height.h)),
              padding: EdgeInsets.symmetric(
                horizontal: DarCareSpacing.lg.w,
                vertical: isCompact ? DarCareSpacing.md.h : 15.h,
              ),
              side: BorderSide(color: colors.line),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(DarCareRadii.button.r),
              ),
              textStyle: labelStyle,
              animationDuration: animationDuration,
            ),
            child: Text(label, textAlign: TextAlign.center),
          );

    final expandedButton = SizedBox(width: double.infinity, child: button);

    if (semanticLabel == null) {
      return expandedButton;
    }

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel,
      onTap: onPressed,
      child: ExcludeSemantics(child: expandedButton),
    );
  }
}
