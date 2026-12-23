import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';
import 'package:patient_app/app/theme/theme_cubit.dart';
import 'package:patient_app/core/utils/cache_helper.dart';
import 'package:patient_app/features/splash/presentation/pages/patient_splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('configures Dio with the provided API environment', () {
    configureDependencies(apiEnvironment: ApiEnvironmentConfig.stagingDemo());

    expect(getIt<Dio>().options.baseUrl, 'https://project-kv53.onrender.com');
  });

  testWidgets('patient app renders in English', (WidgetTester tester) async {
    configureDependencies();
    await _pumpPatientApp(tester, locale: const Locale('en'));

    expect(find.byType(PatientSplashPage), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('Care is on its way to you…'), findsNothing);
    await tester.pump(const Duration(milliseconds: 2770));
    expect(find.text("We're at your door"), findsOneWidget);
    expect(find.text('Dar Care'), findsNothing);
    await tester.pump(const Duration(milliseconds: 170));
    expect(find.text('Dar Care'), findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text("We're at your door"), findsNothing);
    expect(find.text('Dar Care'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('path-step-0')), findsNothing);
    expect(find.byKey(const ValueKey<String>('support-ribbon')), findsNothing);
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pump();
    expect(find.text('Patient app foundation'), findsOneWidget);
  });

  testWidgets('splash fills viewport and omits placeholder status text', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(495, 998);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    configureDependencies();
    await _pumpPatientApp(tester, locale: const Locale('en'));

    final Rect splashBounds = tester.getRect(
      find.byKey(const ValueKey<String>('patient-splash-canvas')),
    );
    expect(splashBounds.left, 0);
    expect(splashBounds.width, 495);
    expect(splashBounds.height, 998);
    final Rect doorBounds = tester.getRect(
      find.byKey(const ValueKey<String>('main-door')),
    );
    expect(doorBounds.left, closeTo(154 * 495 / 390, 0.5));
    expect(doorBounds.top, closeTo(379 * 998 / 844, 0.5));
    expect(find.text('9:41'), findsNothing);
    expect(find.text('LTE  ·  93%'), findsNothing);
    expect(find.byType(ClipRRect), findsNothing);
  });

  testWidgets('welcome copy is black in dark mode', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await getIt<CacheHelper>().setData(
      'dar_care.themeMode',
      ThemeMode.dark.name,
    );
    await _pumpPatientApp(tester, locale: const Locale('en'));
    await tester.pump(const Duration(milliseconds: 5940));

    final Text welcomeTitle = tester.widget<Text>(find.text('Welcome'));
    final Text welcomeSubtitle = tester.widget<Text>(
      find.text('Make yourself at home'),
    );

    expect(welcomeTitle.style?.color, Colors.black);
    expect(welcomeSubtitle.style?.color, Colors.black);
  });

  testWidgets('patient app renders Arabic with RTL direction', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await _pumpPatientApp(tester, locale: const Locale('ar'));

    await tester.pump(const Duration(milliseconds: 700));
    final Finder travelMessage = find.text('الرعاية في الطريق ليك…');
    expect(travelMessage, findsNothing);
    await tester.pump(const Duration(milliseconds: 2770));
    expect(find.text('وصلنا لحدّ بابك'), findsOneWidget);
    expect(find.text('دار كير'), findsNothing);
    await tester.pump(const Duration(milliseconds: 170));
    expect(find.text('دار كير'), findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('وصلنا لحدّ بابك'), findsNothing);
    expect(find.text('دار كير'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));
    expect(find.text('أهلًا بيك'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pump();
    final Finder message = find.text('تطبيق المريض');
    expect(message, findsOneWidget);
    expect(Directionality.of(tester.element(message)), TextDirection.rtl);
  });
}

Future<void> _pumpPatientApp(
  WidgetTester tester, {
  required Locale locale,
}) async {
  final ThemeCubit themeCubit = getIt<ThemeCubit>();
  await themeCubit.loadTheme();
  addTearDown(themeCubit.close);
  await tester.pumpWidget(
    BlocProvider<ThemeCubit>.value(
      value: themeCubit,
      child: PatientApp(locale: locale),
    ),
  );
}
