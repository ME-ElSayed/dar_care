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
    required this.showAtDoorMessage,
    required this.isDark,
  });

  final int stage;
  final Duration duration;
  final Curve curve;
  final AppLocalizations strings;
  final CustomColors colors;
  final bool showAtDoorMessage;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final int frame = stage.clamp(0, 5).toInt();
    return Stack(
      children: <Widget>[
        if (frame == 3)
          SplashAnimatedText(
            key: const ValueKey<String>('at-door-message'),
            text: strings.splashAtDoorMessage,
            top: 652,
            fontSize: 16,
            height: 24 / 16,
            color: colors.muted,
            visible: showAtDoorMessage,
            duration: duration,
            curve: curve,
          ),
        if (frame == 4) ...<Widget>[
          SplashAnimatedText(
            key: const ValueKey<String>('brand-name'),
            text: strings.splashBrandName,
            top: 612,
            fontSize: 38,
            height: 1,
            color: colors.ink,
            fontWeight: FontWeight.w700,
            visible: true,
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
            visible: true,
            duration: duration,
            curve: curve,
          ),
        ],
        SplashAnimatedText(
          key: const ValueKey<String>('welcome-title'),
          text: strings.splashWelcomeTitle,
          top: 428,
          fontSize: 40,
          height: 1,
          color: isDark ? Colors.black : colors.ink,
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
          color: isDark ? Colors.black : colors.ink,
          fontWeight: FontWeight.w500,
          visible: frame == 5,
          duration: duration,
          curve: curve,
        ),
      ],
    );
  }
}
