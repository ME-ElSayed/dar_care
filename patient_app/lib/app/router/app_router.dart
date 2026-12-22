import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:patient_app/features/splash/presentation/pages/patient_splash_page.dart';
import 'package:patient_app/l10n/generated/app_localizations.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/splash',
    routes: <RouteBase>[
      GoRoute(
        path: '/splash',
        builder: (BuildContext context, GoRouterState state) =>
            const PatientSplashPage(),
      ),
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) =>
            const _FoundationPage(),
      ),
    ],
  );
}

class _FoundationPage extends StatelessWidget {
  const _FoundationPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.foundationMessage,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
