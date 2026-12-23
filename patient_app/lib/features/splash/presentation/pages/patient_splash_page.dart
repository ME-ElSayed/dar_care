import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:patient_app/features/splash/presentation/widgets/patient_splash_scene.dart';
import 'package:patient_app/l10n/generated/app_localizations.dart';

class PatientSplashPage extends StatefulWidget {
  const PatientSplashPage({super.key});

  @override
  State<PatientSplashPage> createState() => _PatientSplashPageState();
}

class _PatientSplashPageState extends State<PatientSplashPage> {
  static const Duration _firstTransition = Duration(milliseconds: 700);
  static const Duration _secondTransition = Duration(milliseconds: 800);
  static const Duration _fourthTransition = Duration(milliseconds: 600);
  static const Duration _lastTransition = Duration(milliseconds: 500);

  final List<Timer> _timers = <Timer>[];
  int _stage = 0;
  Duration _transitionDuration = Duration.zero;
  Curve _transitionCurve = Curves.linear;
  bool _isExiting = false;
  bool _showAtDoorMessage = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _scheduleSequence();
  }

  @override
  void dispose() {
    for (final timer in _timers) {
      timer.cancel();
    }
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _scheduleSequence() {
    _scheduleStage(
      at: const Duration(milliseconds: 500),
      stage: 1,
      duration: _firstTransition,
      curve: Curves.easeOut,
    );
    _scheduleStage(
      at: const Duration(milliseconds: 1420),
      stage: 2,
      duration: _secondTransition,
      curve: Curves.linear,
    );
    _scheduleStage(
      at: const Duration(milliseconds: 2440),
      stage: 3,
      duration: _secondTransition,
      curve: Curves.easeOut,
    );
    _timers.add(
      Timer(const Duration(milliseconds: 3640), () {
        if (!mounted) return;
        setState(() {
          _showAtDoorMessage = false;
          _transitionDuration = _fourthTransition;
          _transitionCurve = Curves.easeOut;
        });
      }),
    );
    _scheduleStage(
      at: const Duration(milliseconds: 4240),
      stage: 4,
      duration: _fourthTransition,
      curve: Curves.easeOut,
    );
    _scheduleStage(
      at: const Duration(milliseconds: 5940),
      stage: 5,
      duration: _secondTransition,
      curve: Curves.easeIn,
    );
    _timers.add(
      Timer(const Duration(milliseconds: 7640), () {
        if (!mounted) return;
        setState(() {
          _isExiting = true;
          _transitionDuration = _lastTransition;
          _transitionCurve = Curves.easeInOut;
        });
      }),
    );
    _timers.add(
      Timer(const Duration(milliseconds: 8340), () {
        if (mounted) context.go('/');
      }),
    );
  }

  void _scheduleStage({
    required Duration at,
    required int stage,
    required Duration duration,
    required Curve curve,
  }) {
    _timers.add(
      Timer(at, () {
        if (!mounted) return;
        setState(() {
          _stage = stage;
          _transitionDuration = duration;
          _transitionCurve = curve;
        });
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final CustomColors colors =
        Theme.of(context).extension<CustomColors>() ?? CustomColors.light;
    return Scaffold(
      backgroundColor: colors.canvas,
      body: SizedBox.expand(
        child: Semantics(
          label: strings.appTitle,
          child: AnimatedOpacity(
            opacity: _isExiting ? 0 : 1,
            duration: _transitionDuration,
            curve: _transitionCurve,
            child: SizedBox(
              key: const ValueKey<String>('patient-splash-canvas'),
              width: 390.w,
              height: 844.h,
              child: PatientSplashScene(
                stage: _stage,
                duration: _transitionDuration,
                curve: _transitionCurve,
                isDark: isDark,
                colors: colors,
                showAtDoorMessage: _showAtDoorMessage,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
