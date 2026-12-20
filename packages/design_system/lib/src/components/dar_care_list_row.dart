import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/custom_colors_context.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';

/// One accessible action row matching the Figma `Mature / List row` component.
class DarCareListRow extends StatelessWidget {
  const DarCareListRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.chevron,
    required this.onTap,
    this.semanticLabel,
    super.key,
  });

  final String title;
  final String subtitle;

  /// Pass the exact feature icon asset as a widget.
  final Widget icon;

  /// Pass the exact directional Figma chevron asset as a widget.
  final Widget chevron;
  final VoidCallback onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.customColors;
    final textScaler = MediaQuery.textScalerOf(context);
    final isVerticallyStacked = textScaler.scale(16) >= 32;

    final iconDisc = DecoratedBox(
      decoration: BoxDecoration(
        color: colors.blue,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DarCareRadii.iconDiscTop.r),
          bottom: Radius.circular(DarCareRadii.iconDiscBottom.r),
        ),
      ),
      child: SizedBox(
        width: 44.w,
        height: 44.h,
        child: Center(child: icon),
      ),
    );
    final copy = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(fontSize: 16.sp),
          textAlign: TextAlign.start,
        ),
        SizedBox(height: 1.h),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(fontSize: 14.sp),
          textAlign: TextAlign.start,
        ),
      ],
    );
    final chevronBox = SizedBox(
      width: 18.w,
      height: 18.h,
      child: Center(child: chevron),
    );

    final content = isVerticallyStacked
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  ExcludeSemantics(child: iconDisc),
                  ExcludeSemantics(child: chevronBox),
                ],
              ),
              SizedBox(height: DarCareSpacing.md.h),
              copy,
            ],
          )
        : Row(
            children: <Widget>[
              ExcludeSemantics(child: iconDisc),
              SizedBox(width: DarCareSpacing.md.w),
              Expanded(child: copy),
              SizedBox(width: DarCareSpacing.md.w),
              ExcludeSemantics(child: chevronBox),
            ],
          );

    return Semantics(
      container: true,
      button: true,
      enabled: true,
      label: semanticLabel ?? '$title, $subtitle',
      onTap: onTap,
      child: ExcludeSemantics(
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            excludeFromSemantics: true,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: math.max(48.0, 72.h)),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 14.w,
                  end: 16.w,
                  top: DarCareSpacing.sm.h,
                  bottom: DarCareSpacing.sm.h,
                ),
                child: content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
