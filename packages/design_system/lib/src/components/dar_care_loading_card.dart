import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

/// Loading placeholder matching Figma `Loading placeholder` (1:3009),
/// powered by `skeletonizer` with automatic reduced-motion fallback.
class DarCareLoadingCard extends StatelessWidget {
  const DarCareLoadingCard({
    required this.semanticLabel,
    this.animate = true,
    super.key,
  });

  /// A localized announcement such as “Loading care requests”.
  final String semanticLabel;

  /// Whether shimmer animation is allowed when system animations are enabled.
  ///
  /// Automatically falls back to static [SolidColorEffect] when
  /// [MediaQueryData.disableAnimations] is true.
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;
    final useStatic = !animate || MediaQuery.of(context).disableAnimations;
    final effect = useStatic
        ? SolidColorEffect(color: colors.blue)
        : ShimmerEffect(
            baseColor: colors.blue,
            highlightColor: colors.canvas,
            duration: const Duration(milliseconds: 1500),
          );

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
                color: const Color(0x14142F4B),
                offset: Offset(0, 8.h),
                blurRadius: 24.r,
                spreadRadius: -4.r,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(DarCareSpacing.lg.w),
            child: Skeletonizer.zone(
              effect: effect,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const _SkeletonBar(width: 165),
                  SizedBox(height: DarCareSpacing.sm.h),
                  const _SkeletonBar(width: 273),
                  SizedBox(height: DarCareSpacing.sm.h),
                  const _SkeletonBar(width: 206),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Bone(
        width: width.w,
        height: 13.h,
        borderRadius: BorderRadius.circular(7.r),
      ),
    );
  }
}
