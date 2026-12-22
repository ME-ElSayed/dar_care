import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

Rect splashResponsiveRect(Rect rect) =>
    Rect.fromLTWH(rect.left.w, rect.top.h, rect.width.w, rect.height.h);

class SplashAnimatedSvg extends StatelessWidget {
  const SplashAnimatedSvg({
    super.key,
    required this.asset,
    required this.rect,
    required this.duration,
    required this.curve,
  });

  final String asset;
  final Rect rect;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final Rect scaledRect = splashResponsiveRect(rect);
    return AnimatedPositioned(
      duration: duration,
      curve: curve,
      left: scaledRect.left,
      top: scaledRect.top,
      width: scaledRect.width,
      height: scaledRect.height,
      child: SvgPicture.asset(asset, fit: BoxFit.fill),
    );
  }
}

class SplashAnimatedBox extends StatelessWidget {
  const SplashAnimatedBox({
    super.key,
    required this.rect,
    required this.color,
    required this.radius,
    required this.duration,
    required this.curve,
  });

  final Rect rect;
  final Color color;
  final double radius;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final Rect scaledRect = splashResponsiveRect(rect);
    return AnimatedPositioned(
      duration: duration,
      curve: curve,
      left: scaledRect.left,
      top: scaledRect.top,
      width: scaledRect.width,
      height: scaledRect.height,
      child: AnimatedContainer(
        duration: duration,
        curve: curve,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.vertical(top: Radius.circular(radius.r)),
        ),
      ),
    );
  }
}

class SplashAnimatedText extends StatelessWidget {
  const SplashAnimatedText({
    super.key,
    required this.text,
    required this.top,
    required this.fontSize,
    required this.height,
    required this.color,
    required this.visible,
    required this.duration,
    required this.curve,
    this.fontWeight = FontWeight.w400,
  });

  final String text;
  final double top;
  final double fontSize;
  final double height;
  final Color color;
  final bool visible;
  final Duration duration;
  final Curve curve;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: duration,
      curve: curve,
      left: 20.w,
      top: top.h,
      width: 350.w,
      height: (fontSize * height + 8).h,
      child: AnimatedOpacity(
        duration: duration,
        curve: curve,
        opacity: visible ? 1 : 0,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontFamily: DarCareTypography.fontFamily,
              fontSize: fontSize.sp,
              height: height,
              fontWeight: fontWeight,
              fontVariations: <FontVariation>[
                const FontVariation('HEXP', 0),
                FontVariation('wght', fontWeight.value.toDouble()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
