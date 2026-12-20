import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';
import '../tokens/dar_care_typography.dart';

/// Status variant for [DarCareStatusPanel] (Figma empty 1:3056, warning 1:3124).
enum DarCareStatusVariant { empty, warning }

/// Shared empty and warning/connection-error panel with live-region semantics.
class DarCareStatusPanel extends StatelessWidget {
  const DarCareStatusPanel({
    required this.illustration,
    required this.title,
    required this.description,
    required this.variant,
    super.key,
  });

  /// Supply the exact Figma illustration asset for the feature state.
  final Widget illustration;
  final String title;
  final String description;
  final DarCareStatusVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;
    final isWarning = variant == DarCareStatusVariant.warning;
    final textColor = isWarning ? colors.warningInk : colors.ink;

    return Semantics(
      container: true,
      liveRegion: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DarCareRadii.statusPanel.r),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            DarCareSpacing.lg.w,
            10.h,
            DarCareSpacing.lg.w,
            DarCareSpacing.md.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: SizedBox(
                  width: 211.2,
                  height: 176,
                  child: ExcludeSemantics(child: illustration),
                ),
              ),
              SizedBox(height: DarCareSpacing.sm.h),
              Text(
                title,
                style: DarCareTypography.statusTitle(
                  color: textColor,
                  warning: isWarning,
                ).copyWith(fontSize: (isWarning ? 27 : 23).sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: DarCareSpacing.sm.h),
              Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: textColor,
                  fontSize: 16.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
