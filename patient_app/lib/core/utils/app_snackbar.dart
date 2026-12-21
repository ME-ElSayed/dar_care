import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Semantic variants for [AppSnackBar].
enum AppSnackBarType { success, error, info }

/// Accessible, design-system-aligned top notification banner supporting RTL,
/// dark/light contrast, safe areas, text scaling, and reduced motion.
abstract final class AppSnackBar {
  static OverlayEntry? _activeEntry;
  static Timer? _dismissTimer;

  /// Shows a success notification using semantic green tokens.
  static void showSuccess(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _show(context, message, type: AppSnackBarType.success, duration: duration);
  }

  /// Shows an error notification using semantic danger tokens.
  static void showError(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 4),
  }) {
    _show(context, message, type: AppSnackBarType.error, duration: duration);
  }

  /// Shows an informational notification using semantic blue tokens.
  static void showInfo(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    _show(context, message, type: AppSnackBarType.info, duration: duration);
  }

  /// Dismisses any currently displayed snackbar overlay.
  static void dismiss() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _activeEntry?.remove();
    _activeEntry = null;
  }

  static void _show(
    BuildContext context,
    String message, {
    required AppSnackBarType type,
    required Duration duration,
  }) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) {
      return;
    }

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) {
      return;
    }

    dismiss();

    final colors = context.customColors;
    final (IconData icon, Color backgroundColor) = switch (type) {
      AppSnackBarType.success => (Icons.check_circle_outline, colors.green),
      AppSnackBarType.error => (Icons.error_outline, colors.danger),
      AppSnackBarType.info => (Icons.info_outline, colors.blue),
    };

    final isDarkBackground =
        ThemeData.estimateBrightnessForColor(backgroundColor) ==
        Brightness.dark;
    final foregroundColor = isDarkBackground
        ? CustomColors.dark.ink
        : CustomColors.light.ink;

    final entry = OverlayEntry(
      builder: (BuildContext overlayContext) {
        return _TopSnackBarOverlay(
          message: trimmed,
          icon: icon,
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          borderColor: colors.line,
          onDismiss: dismiss,
        );
      },
    );

    _activeEntry = entry;
    overlay.insert(entry);
    _dismissTimer = Timer(duration, dismiss);
  }
}

class _TopSnackBarOverlay extends StatefulWidget {
  const _TopSnackBarOverlay({
    required this.message,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
    required this.onDismiss,
  });

  final String message;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;
  final VoidCallback onDismiss;

  @override
  State<_TopSnackBarOverlay> createState() => _TopSnackBarOverlayState();
}

class _TopSnackBarOverlayState extends State<_TopSnackBarOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      _controller.value = 1;
    } else if (_controller.status == AnimationStatus.dismissed) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final closeLabel = MaterialLocalizations.of(context).closeButtonTooltip;

    final card = Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsetsDirectional.fromSTEB(
            DarCareSpacing.lg,
            DarCareSpacing.md,
            DarCareSpacing.xs,
            DarCareSpacing.md,
          ),
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(DarCareRadii.panel),
            border: Border.all(
              color: widget.borderColor.withValues(alpha: 0.4),
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x24000000),
                blurRadius: 14,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ExcludeSemantics(
                child: Icon(
                  widget.icon,
                  color: widget.foregroundColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: DarCareSpacing.md),
              Expanded(
                child: Text(
                  widget.message,
                  textAlign: TextAlign.start,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: widget.foregroundColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: widget.onDismiss,
                tooltip: closeLabel,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: Icon(
                  Icons.close,
                  color: widget.foregroundColor,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final animatedCard = disableAnimations
        ? card
        : FadeTransition(
            opacity: CurvedAnimation(
              parent: _controller,
              curve: Curves.easeOut,
            ),
            child: SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, -0.2),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: card,
            ),
          );

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: DarCareSpacing.lg,
            vertical: DarCareSpacing.sm,
          ),
          child: GestureDetector(onTap: widget.onDismiss, child: animatedCard),
        ),
      ),
    );
  }
}
