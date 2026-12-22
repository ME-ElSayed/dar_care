import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:patient_app/core/constants/app_assets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_animation_widgets.dart';

class SplashFarHouses extends StatelessWidget {
  const SplashFarHouses({
    super.key,
    required this.stage,
    required this.color,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final Color color;
  final Duration duration;
  final Curve curve;

  Rect _welcomeRect(Rect original, bool onLeft) {
    if (stage != 5) return original;
    return original.translate(onLeft ? -170 : 170, 190);
  }

  @override
  Widget build(BuildContext context) {
    const List<Rect> houses = <Rect>[
      Rect.fromLTWH(-14, 470, 40, 160),
      Rect.fromLTWH(54, 486, 34, 160),
      Rect.fromLTWH(300, 478, 40, 160),
      Rect.fromLTWH(372, 470, 40, 160),
    ];
    return Stack(
      children: <Widget>[
        for (var index = 0; index < houses.length; index++)
          SplashAnimatedBox(
            key: ValueKey<String>('far-house-$index'),
            rect: _welcomeRect(houses[index], index < 2),
            color: color,
            radius: const <double>[20, 17, 20, 20][index],
            duration: duration,
            curve: curve,
          ),
      ],
    );
  }
}

class SplashNearHouses extends StatelessWidget {
  const SplashNearHouses({
    super.key,
    required this.stage,
    required this.isDark,
    required this.color,
    required this.unlitDoor,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final bool isDark;
  final Color color;
  final Color unlitDoor;
  final Duration duration;
  final Curve curve;

  int get _frame => stage.clamp(0, 5).toInt();

  Rect _welcomeRect(Rect original, bool onLeft) {
    if (_frame != 5) return original;
    return original.translate(onLeft ? -170 : 170, 190);
  }

  bool _isLitWindow(int index) => switch (_frame) {
    0 => false,
    1 => index == 3,
    2 => index >= 2,
    _ => true,
  };

  bool _isLitDoor(int index) => switch (_frame) {
    0 => false,
    1 => index == 3,
    2 => index >= 2,
    _ => true,
  };

  String _windowAsset(int index) {
    final bool lit = _isLitWindow(index);
    if (isDark) {
      return switch (index) {
        0 => AppAssets.figmaSplashHouseWindow4EarlyDark,
        1 => AppAssets.figmaSplashHouseWindow5EarlyDark,
        2 => AppAssets.figmaSplashHouseWindow6EarlyDark,
        _ => AppAssets.figmaSplashHouseWindow7EarlyDark,
      };
    }
    return switch (index) {
      0 =>
        lit
            ? AppAssets.figmaSplashHouseWindow4LitLight
            : AppAssets.figmaSplashHouseWindow4EarlyLight,
      1 =>
        lit
            ? AppAssets.figmaSplashHouseWindow5LitLight
            : AppAssets.figmaSplashHouseWindow5EarlyLight,
      2 =>
        lit
            ? AppAssets.figmaSplashHouseWindow6ApproachLight
            : AppAssets.figmaSplashHouseWindow6EarlyLight,
      _ =>
        lit
            ? AppAssets.figmaSplashHouseWindow7ApproachLight
            : AppAssets.figmaSplashHouseWindow7EarlyLight,
    };
  }

  @override
  Widget build(BuildContext context) {
    const List<Rect> houses = <Rect>[
      Rect.fromLTWH(16, 452, 50, 160),
      Rect.fromLTWH(74, 496, 32, 160),
      Rect.fromLTWH(284, 490, 36, 160),
      Rect.fromLTWH(328, 446, 52, 160),
    ];
    const List<Rect> windows = <Rect>[
      Rect.fromLTWH(34.52, 473, 12.96, 12.96),
      Rect.fromLTWH(85.85, 509.44, 8.294, 8.294),
      Rect.fromLTWH(297.33, 505.12, 9.331, 9.331),
      Rect.fromLTWH(347.26, 467.84, 13.478, 13.478),
    ];
    const List<Rect> doors = <Rect>[
      Rect.fromLTWH(30.2, 536.83, 21.6, 36),
      Rect.fromLTWH(83.09, 534.11, 13.824, 23.04),
      Rect.fromLTWH(294.22, 532.54, 15.552, 25.92),
      Rect.fromLTWH(342.77, 537.3, 22.464, 37.44),
    ];
    return Stack(
      children: <Widget>[
        for (var index = 0; index < houses.length; index++) ...<Widget>[
          SplashAnimatedBox(
            key: ValueKey<String>('near-house-$index'),
            rect: _welcomeRect(houses[index], index < 2),
            color: color,
            radius: const <double>[25, 16, 18, 26][index],
            duration: duration,
            curve: curve,
          ),
          SplashAnimatedSvg(
            key: ValueKey<String>('window-$index'),
            asset: _windowAsset(index),
            rect: _welcomeRect(windows[index], index < 2),
            duration: duration,
            curve: curve,
          ),
          SplashAnimatedBox(
            key: ValueKey<String>('house-door-$index'),
            rect: _welcomeRect(doors[index], index < 2),
            color: _isLitDoor(index) ? const Color(0xFFFFF3DF) : unlitDoor,
            radius: const <double>[10.8, 6.912, 7.776, 11.232][index],
            duration: duration,
            curve: curve,
          ),
        ],
      ],
    );
  }
}

class SplashMainDoor extends StatelessWidget {
  const SplashMainDoor({
    super.key,
    required this.stage,
    required this.unlitDoor,
    required this.duration,
    required this.curve,
  });

  final int stage;
  final Color unlitDoor;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    final Rect rect = splashResponsiveRect(
      frame == 5
          ? const Rect.fromLTWH(47.4, 220.2, 295.2, 738.8)
          : const Rect.fromLTWH(154, 379, 82, 183),
    );
    final bool isLit = frame >= 3;
    return AnimatedPositioned(
      key: const ValueKey<String>('main-door'),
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
          color: isLit ? null : unlitDoor,
          gradient: isLit
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[Color(0xFFF3C98B), Color(0xFFFFF3DF)],
                )
              : null,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular((frame == 5 ? 147.6 : 41).r),
          ),
        ),
      ),
    );
  }
}
