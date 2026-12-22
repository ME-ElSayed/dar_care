import 'package:flutter/material.dart';
import 'package:patient_app/core/constants/app_assets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_animation_widgets.dart';

class SplashClouds extends StatelessWidget {
  const SplashClouds({
    super.key,
    required this.stage,
    required this.isDark,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final bool isDark;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    final String left = isDark
        ? AppAssets.figmaSplashCloudLeftDark
        : AppAssets.figmaSplashCloudLeftLight;
    final String right = isDark
        ? AppAssets.figmaSplashCloudRightDark
        : AppAssets.figmaSplashCloudRightLight;
    return Stack(
      children: <Widget>[
        SplashAnimatedSvg(
          key: const ValueKey<String>('cloud-left'),
          asset: left,
          rect: Rect.fromLTWH(
            const <double>[26, 35, 44, 53, 62, -49][frame],
            150,
            88,
            36,
          ),
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedSvg(
          key: const ValueKey<String>('cloud-right'),
          asset: right,
          rect: Rect.fromLTWH(
            const <double>[292, 282, 272, 262, 252, 372][frame],
            226,
            66,
            27,
          ),
          duration: duration,
          curve: curve,
        ),
      ],
    );
  }
}

class SplashHill extends StatelessWidget {
  const SplashHill({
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
    return SplashAnimatedSvg(
      asset: asset,
      rect: rect,
      duration: duration,
      curve: curve,
    );
  }
}

class SplashDoorway extends StatelessWidget {
  const SplashDoorway({
    super.key,
    required this.asset,
    required this.stage,
    required this.duration,
    required this.curve,
  });

  final String asset;
  final int stage;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    return SplashAnimatedSvg(
      key: const ValueKey<String>('doorway'),
      asset: asset,
      rect: frame == 5
          ? Rect.fromLTWH(-105.6, 61.8, 600.8, 779.5)
          : Rect.fromLTWH(111.5, 334.98, 166.562, 216.531),
      duration: duration,
      curve: curve,
    );
  }
}

class SplashPlants extends StatelessWidget {
  const SplashPlants({
    super.key,
    required this.stage,
    required this.lightAsset,
    required this.darkAsset,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final String lightAsset;
  final String darkAsset;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    final String asset = frame == 5 ? darkAsset : lightAsset;
    return Stack(
      children: <Widget>[
        SplashAnimatedSvg(
          key: const ValueKey<String>('plant-left'),
          asset: asset,
          rect: Rect.fromLTWH(
            frame == 5 ? -8 : 82,
            frame == 5 ? 708.75 : 518.75,
            frame == 5 ? 32 : 26,
            frame == 5 ? 32 : 34,
          ),
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedSvg(
          key: const ValueKey<String>('plant-right'),
          asset: asset,
          rect: Rect.fromLTWH(
            frame == 5 ? 376 : 286,
            frame == 5 ? 709.48 : 519.48,
            frame == 5 ? 32 : 26,
            frame == 5 ? 32 : 34,
          ),
          duration: duration,
          curve: curve,
        ),
      ],
    );
  }
}

class SplashPathSteps extends StatelessWidget {
  const SplashPathSteps({
    super.key,
    required this.stage,
    required this.isDark,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final bool isDark;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    final String early = isDark
        ? AppAssets.figmaSplashPathStepEarlyDark
        : AppAssets.figmaSplashPathStepEarlyLight;
    final String approach = isDark
        ? AppAssets.figmaSplashPathStepApproachDark
        : AppAssets.figmaSplashPathStepApproachLight;
    const List<Rect> positions = <Rect>[
      Rect.fromLTWH(372, 579.21, 6, 6),
      Rect.fromLTWH(350, 572.42, 6, 6),
      Rect.fromLTWH(328, 566.64, 6, 6),
      Rect.fromLTWH(306, 561.81, 6, 6),
      Rect.fromLTWH(284, 557.91, 6, 6),
      Rect.fromLTWH(262, 554.9, 6, 6),
    ];
    final int approachingSteps = switch (frame) {
      0 => 0,
      1 => 2,
      2 => 4,
      _ => 6,
    };
    return Stack(
      children: <Widget>[
        for (var index = 0; index < positions.length; index++)
          SplashAnimatedSvg(
            key: ValueKey<String>('path-step-$index'),
            asset: index < approachingSteps ? approach : early,
            rect: positions[index],
            duration: duration,
            curve: curve,
          ),
      ],
    );
  }
}

class SplashCareSphere extends StatelessWidget {
  const SplashCareSphere({
    super.key,
    required this.asset,
    required this.stage,
    required this.duration,
    required this.curve,
  });

  final String asset;
  final int stage;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    final Rect rect = <Rect>[
      Rect.fromLTWH(382, 533.57, 44, 44),
      Rect.fromLTWH(316, 517.14, 44, 44),
      Rect.fromLTWH(247, 501.9, 46, 46),
      Rect.fromLTWH(168, 489, 54, 54),
      Rect.fromLTWH(169, 476, 60, 60),
      Rect.fromLTWH(162, 867, 66, 66),
    ][frame];
    return SplashAnimatedSvg(
      key: const ValueKey<String>('care-sphere'),
      asset: asset,
      rect: rect,
      duration: duration,
      curve: curve,
    );
  }
}
