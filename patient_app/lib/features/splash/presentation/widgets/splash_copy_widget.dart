import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:patient_app/features/splash/presentation/widgets/splash_animation_widgets.dart';
import 'package:patient_app/l10n/generated/app_localizations.dart';

class SplashCopy extends StatelessWidget {
  const SplashCopy({
    super.key,
    required this.stage,
    required this.duration,
    required this.curve,
    required this.strings,
    required this.colors,
  });

  final int stage;
  final Duration duration;
  final Curve curve;
  final AppLocalizations strings;
  final CustomColors colors;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    return Stack(
      children: <Widget>[
        SplashAnimatedText(
          key: const ValueKey<String>('travel-message'),
          text: frame == 3
              ? strings.splashAtDoorMessage
              : strings.splashTravelMessage,
          top: 652,
          fontSize: 16,
          height: 24 / 16,
          color: colors.muted,
          visible: frame >= 1 && frame <= 3,
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedText(
          key: const ValueKey<String>('brand-name'),
          text: strings.splashBrandName,
          top: 612,
          fontSize: 38,
          height: 1,
          color: colors.ink,
          fontWeight: FontWeight.w700,
          visible: frame == 4,
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedText(
          key: const ValueKey<String>('brand-subtitle'),
          text: strings.splashBrandTagline,
          top: 668,
          fontSize: 16,
          height: 24 / 16,
          color: colors.muted,
          visible: frame == 4,
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedText(
          key: const ValueKey<String>('welcome-title'),
          text: strings.splashWelcomeTitle,
          top: 428,
          fontSize: 40,
          height: 1,
          color: colors.ink,
          fontWeight: FontWeight.w700,
          visible: frame == 5,
          duration: duration,
          curve: curve,
        ),
        SplashAnimatedText(
          key: const ValueKey<String>('welcome-subtitle'),
          text: strings.splashWelcomeSubtitle,
          top: 486,
          fontSize: 18,
          height: 27 / 18,
          color: colors.ink,
          fontWeight: FontWeight.w500,
          visible: frame == 5,
          duration: duration,
          curve: curve,
        ),
      ],
    );
  }
}
