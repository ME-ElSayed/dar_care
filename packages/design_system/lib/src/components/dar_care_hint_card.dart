import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

/// The Figma informational hint used in empty and retry states.
class DarCareHintCard extends StatelessWidget {
  const DarCareHintCard({
    required this.title,
    required this.description,
    required this.icon,
    super.key,
  });

  final String title;
  final String description;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;

    return Semantics(
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.blue,
          borderRadius: BorderRadius.circular(DarCareRadii.panel.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DarCareSpacing.lg.w,
            vertical: DarCareSpacing.md.h,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ExcludeSemantics(
                child: SizedBox(width: 20.w, height: 20.h, child: icon),
              ),
              SizedBox(width: DarCareSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.ink,
                        fontSize: 14.sp,
                        height: 22 / 14,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: DarCareSpacing.xxs.h),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.ink,
                        fontSize: 14.sp,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
