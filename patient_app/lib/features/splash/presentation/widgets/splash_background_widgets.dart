import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:patient_app/core/constants/app_assets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_animation_widgets.dart';

class SplashHalos extends StatelessWidget {
  const SplashHalos({
    super.key,
    required this.stage,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final Duration duration;
  final Curve curve;

  int get _frame => stage.clamp(0, 5).toInt();

  @override
  Widget build(BuildContext context) {
    final List<Rect> halos = <List<Rect>>[
      <Rect>[
        Rect.fromLTWH(-119.06, 128.6, 628.12, 700),
        Rect.fromLTWH(-37.06, 210.6, 464.12, 700),
        Rect.fromLTWH(28.54, 276.2, 332.92, 700),
        Rect.fromLTWH(81.84, 329.5, 226.32, 700),
      ],
      <Rect>[
        Rect.fromLTWH(-119.06, 128.6, 628.12, 700),
        Rect.fromLTWH(-37.06, 210.6, 464.12, 700),
        Rect.fromLTWH(28.54, 276.2, 332.92, 700),
        Rect.fromLTWH(81.84, 329.5, 226.32, 700),
      ],
      <Rect>[
        Rect.fromLTWH(-139.74, 100.52, 669.484, 700),
        Rect.fromLTWH(-52.34, 187.92, 494.684, 700),
        Rect.fromLTWH(17.58, 257.84, 354.844, 700),
        Rect.fromLTWH(74.39, 314.65, 241.224, 700),
      ],
      <Rect>[
        Rect.fromLTWH(-188, 35, 766, 700),
        Rect.fromLTWH(-88, 135, 566, 700),
        Rect.fromLTWH(-8, 215, 406, 700),
        Rect.fromLTWH(57, 280, 276, 700),
      ],
      <Rect>[
        Rect.fromLTWH(-188, 35, 766, 700),
        Rect.fromLTWH(-88, 135, 566, 700),
        Rect.fromLTWH(-8, 215, 406, 700),
        Rect.fromLTWH(57, 280, 276, 700),
      ],
      <Rect>[
        Rect.fromLTWH(-532.7, -433, 1455.4, 700),
        Rect.fromLTWH(-342.7, -243, 1075.4, 700),
        Rect.fromLTWH(-190.7, -91, 771.4, 700),
        Rect.fromLTWH(-67.2, 32.5, 524.4, 700),
      ],
    ][_frame];
    final double opacity = switch (_frame) {
      0 || 1 => 0.1,
      2 => 0.13,
      _ => 0.19,
    };
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: <Widget>[
        for (var index = 0; index < 4; index++)
          _SplashHalo(
            index: index,
            rect: splashResponsiveRect(halos[index]),
            opacity: opacity,
            duration: duration,
            curve: curve,
          ),
      ],
    );
  }
}

class _SplashHalo extends StatelessWidget {
  const _SplashHalo({
    required this.index,
    required this.rect,
    required this.opacity,
    required this.duration,
    required this.curve,
  });

  final int index;
  final Rect rect;
  final double opacity;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      key: ValueKey<String>('halo-$index'),
      duration: duration,
      curve: curve,
      left: rect.left,
      top: rect.top,
      width: rect.width,
      height: rect.height,
      child: AnimatedContainer(
        duration: duration,
        curve: curve,
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 255, 255, opacity),
          borderRadius: BorderRadius.only(
            topLeft: Radius.elliptical(rect.width / 2, rect.height / 2),
            topRight: Radius.elliptical(rect.width / 2, rect.height / 2),
          ),
        ),
      ),
    );
  }
}

class SplashStars extends StatelessWidget {
  const SplashStars({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final String asset = isDark
        ? AppAssets.figmaSplashStarLargeDark
        : AppAssets.figmaSplashStarLargeLight;
    final String smallAsset = isDark
        ? AppAssets.figmaSplashStarSmallDark
        : AppAssets.figmaSplashStarSmallLight;
    const List<Rect> stars = <Rect>[
      Rect.fromLTWH(40, 96, 3, 3),
      Rect.fromLTWH(92, 180, 2, 2),
      Rect.fromLTWH(150, 120, 2, 2),
      Rect.fromLTWH(236, 84, 3, 3),
      Rect.fromLTWH(300, 150, 2, 2),
      Rect.fromLTWH(348, 104, 3, 3),
      Rect.fromLTWH(330, 240, 2, 2),
      Rect.fromLTWH(58, 262, 2, 2),
      Rect.fromLTWH(206, 200, 2, 2),
      Rect.fromLTWH(118, 330, 2, 2),
      Rect.fromLTWH(268, 290, 2, 2),
    ];
    return Stack(
      children: <Widget>[
        for (var index = 0; index < stars.length; index++)
          Positioned.fromRect(
            rect: splashResponsiveRect(stars[index]),
            child: SvgPicture.asset(
              index == 0 || index == 3 || index == 5 ? asset : smallAsset,
              fit: BoxFit.fill,
            ),
          ),
      ],
    );
  }
}
