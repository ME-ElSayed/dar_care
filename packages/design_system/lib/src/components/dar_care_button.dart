import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

class DarCareButton extends StatelessWidget {
  const DarCareButton({
    required this.label,
    required this.onPressed,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final String? semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.customColors;
    final labelStyle = Theme.of(context).textTheme.labelLarge
        ?.copyWith(fontSize: 16.sp, height: 1.5);
    final button = SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: colors.brand,
          foregroundColor: colors.paper,
          disabledBackgroundColor: colors.brand.withValues(alpha: 0.5),
          disabledForegroundColor: colors.paper.withValues(alpha: 0.5),
          minimumSize: Size.fromHeight(math.max(48.0, 54.h)),
          padding: EdgeInsets.symmetric(
            horizontal: DarCareSpacing.lg.w,
            vertical: 15.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DarCareRadii.button.r),
          ),
          textStyle: labelStyle,
        ),
        child: Text(label, textAlign: TextAlign.center),
      ),
    );

    if (semanticLabel == null) {
      return button;
    }

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel,
      child: ExcludeSemantics(child: button),
    );
  }
}
