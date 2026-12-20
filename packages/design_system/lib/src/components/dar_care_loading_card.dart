import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

class DarCareLoadingCard extends StatelessWidget {
  const DarCareLoadingCard({required this.semanticLabel, super.key});

  /// A localized announcement such as “Loading care requests”.
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;

    return Semantics(
      container: true,
      liveRegion: true,
      label: semanticLabel,
      child: ExcludeSemantics(
        child: Container(
          constraints: BoxConstraints(minHeight: 105.h),
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(DarCareRadii.loadingCard.r),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Color(0x14142F4B),
                offset: Offset(0, 8.h),
                blurRadius: 24.r,
                spreadRadius: -4.r,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(DarCareSpacing.lg.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SkeletonBar(width: 165, color: colors.skeletonHighlight),
                SizedBox(height: DarCareSpacing.sm.h),
                _SkeletonBar(width: 273, color: colors.skeletonBase),
                SizedBox(height: DarCareSpacing.sm.h),
                _SkeletonBar(width: 206, color: colors.skeletonHighlight),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.width, required this.color});

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(7.r),
        ),
        child: SizedBox(width: width.w, height: 13.h),
      ),
    );
  }
}
