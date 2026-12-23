import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:patient_app/core/constants/app_assets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_animation_widgets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_background_widgets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_copy_widget.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_landscape_widgets.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_village_widgets.dart';
import 'package:patient_app/l10n/generated/app_localizations.dart';

class PatientSplashScene extends StatelessWidget {
  const PatientSplashScene({
    super.key,
    required this.stage,
    required this.duration,
    required this.curve,
    required this.isDark,
    required this.colors,
    required this.showAtDoorMessage,
  });

  static const Color _skyTop = Color(0xFF5FA9DC);
  static const Color _skyBottom = Color(0xFFDCEEFA);
  static const Color _farHouseLight = Color(0xFFA9D3F0);
  static const Color _nearHouseLight = Color(0xFF7DBBE4);
  static const Color _unlitDoorLight = Color(0xFF4F94C6);

  final int stage;
  final Duration duration;
  final Curve curve;
  final bool isDark;
  final CustomColors colors;
  final bool showAtDoorMessage;

  int get _frame => stage.clamp(0, 5).toInt();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = AppLocalizations.of(context)!;
    final bool isWelcome = _frame == 5;
    final Color skyTop = isDark ? colors.skyTop : _skyTop;
    final Color skyBottom = isDark ? colors.skyBottom : _skyBottom;
    final Color farHouse = isDark ? colors.houseBack : _farHouseLight;
    final Color nearHouse = isDark ? colors.houseFront : _nearHouseLight;
    final Color unlitDoor = isDark ? const Color(0xFF163A5C) : _unlitDoorLight;
    final String hillBack = isDark
        ? AppAssets.figmaSplashHillBackgroundDark
        : AppAssets.figmaSplashHillBackgroundLight;
    final String hillFront = isDark
        ? AppAssets.figmaSplashHillForegroundDark
        : AppAssets.figmaSplashHillForegroundLight;
    final String doorway = isDark
        ? AppAssets.figmaSplashDoorwayWelcomeDark
        : AppAssets.figmaSplashDoorwayWelcomeLight;
    final String plant = isDark
        ? AppAssets.figmaSplashPlantDark
        : AppAssets.figmaSplashPlantLight;
    final String plantWelcome = isDark
        ? AppAssets.figmaSplashPlantWelcomeDark
        : AppAssets.figmaSplashPlantWelcomeLight;
    final String sphereAsset = switch (_frame) {
      0 || 1 =>
        isDark
            ? AppAssets.figmaSplashCareSphereDoorDark
            : AppAssets.figmaSplashCareSphereDoorLight,
      2 =>
        isDark
            ? AppAssets.figmaSplashCareSphereNearlyThereDark
            : AppAssets.figmaSplashCareSphereNearlyThereLight,
      3 =>
        isDark
            ? AppAssets.figmaSplashCareSphereAtTheDoorDark
            : AppAssets.figmaSplashCareSphereAtTheDoorLight,
      4 => AppAssets.figmaSplashCareSphereBrand,
      _ =>
        isDark
            ? AppAssets.figmaSplashCareSphereWelcomeDark
            : AppAssets.figmaSplashCareSphereWelcomeLight,
    };

    return Stack(
      clipBehavior: Clip.hardEdge,
      children: <Widget>[
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[skyTop, skyBottom],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: SplashHalos(stage: stage, duration: duration, curve: curve),
        ),
        Positioned.fill(child: SplashStars(isDark: isDark)),
        Positioned.fill(
          child: SplashClouds(
            stage: stage,
            isDark: isDark,
            duration: duration,
            curve: curve,
          ),
        ),
        Positioned.fill(
          child: SplashFarHouses(
            stage: stage,
            color: farHouse,
            duration: duration,
            curve: curve,
          ),
        ),
        SplashHill(
          key: const ValueKey<String>('hill-back'),
          asset: hillBack,
          rect: Rect.fromLTWH(-305, isWelcome ? 718 : 528, 1000, 500),
          duration: duration,
          curve: curve,
        ),
        Positioned.fill(
          child: SplashNearHouses(
            stage: stage,
            isDark: isDark,
            color: nearHouse,
            unlitDoor: unlitDoor,
            duration: duration,
            curve: curve,
          ),
        ),
        SplashMainDoor(
          stage: stage,
          unlitDoor: unlitDoor,
          duration: duration,
          curve: curve,
        ),
        SplashDoorway(
          stage: stage,
          asset: doorway,
          duration: duration,
          curve: curve,
        ),
        SplashHill(
          key: const ValueKey<String>('hill-front'),
          asset: hillFront,
          rect: Rect.fromLTWH(-255, isWelcome ? 755 : 540, 900, 700),
          duration: duration,
          curve: curve,
        ),
        if (_frame >= 3)
          SplashAnimatedSvg(
            key: const ValueKey<String>('ground-glow'),
            asset: AppAssets.figmaSplashGroundGlowAtDoor,
            rect: Rect.fromLTWH(111, isWelcome ? 761 : 541, 168, 88),
            duration: duration,
            curve: curve,
          ),
        Positioned.fill(
          child: SplashPlants(
            stage: stage,
            lightAsset: plant,
            darkAsset: plantWelcome,
            duration: duration,
            curve: curve,
          ),
        ),
        if (_frame != 5)
          Positioned.fill(
            child: SplashPathSteps(
              stage: stage,
              isDark: isDark,
              duration: duration,
              curve: curve,
            ),
          ),
        if (_frame == 4)
          SplashAnimatedSvg(
            key: const ValueKey<String>('support-ribbon'),
            asset: isDark
                ? AppAssets.figmaSplashSupportRibbonBrandDark
                : AppAssets.figmaSplashSupportRibbonBrandLight,
            rect: Rect.fromLTWH(
              86.7,
              isWelcome ? 700.4 : 487,
              195.684,
              119.432,
            ),
            duration: duration,
            curve: curve,
          ),
        SplashCareSphere(
          stage: stage,
          asset: sphereAsset,
          duration: duration,
          curve: curve,
        ),
        Positioned.fill(
          child: SplashCopy(
            stage: stage,
            duration: duration,
            curve: curve,
            strings: strings,
            colors: colors,
            showAtDoorMessage: showAtDoorMessage,
            isDark: isDark,
          ),
        ),
      ],
    );
  }
}
